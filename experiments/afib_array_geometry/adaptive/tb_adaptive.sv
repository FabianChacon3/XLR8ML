
`timescale 1ns/1ps
module tb_adaptive #(parameter LANES=32,CHANNELS=2);
  reg clk=0, reset=1, cfg_write=0, act_push=0, w_we=0, start=0;
  always #5 clk=~clk;
  reg [2:0] cin_l2, cout_l2, out_group;
  reg stride2;
  reg [3:0] kernel_m1;
  reg [11:0] len_in, out_pos;
  reg [31:0] act_wdata, w_wdata;
  reg [9:0] w_waddr;
  wire busy, done;
  wire [LANES*CHANNELS*32-1:0] results;
  conv1d_sliding_tile #(.LANES(LANES),.OUT_CH(CHANNELS),.RING_WORDS(512),.PIPE_DSP(1)) dut(
    .clk(clk),.reset(reset),.cfg_write(cfg_write),.cfg_cin_log2(cin_l2),
    .cfg_cout_log2(cout_l2),.cfg_stride2(stride2),.cfg_kernel_m1(kernel_m1),
    .cfg_len_in(len_in),.act_push(act_push),.act_wdata(act_wdata),
    .w_we(w_we),.w_waddr(w_waddr),.w_wdata(w_wdata),.start(start),
    .acc_clear(1'b1),.out_group(out_group),.out_pos(out_pos),
    .busy(busy),.done(done),.results(results));
  function integer activation(input integer t, c);
    activation=((t*37+c*19+128)%256)-128;
  endfunction
  function integer weight_value(input integer k,c,o);
    weight_value=((k*13+c*31+o*47+3)%256)-128;
  endfunction
  integer active_l,active_c;
  integer length_case,signal_length,ci,co,kernel,st,position,group,p,c,k,j,n,t,index,expected,checks=0,cases=0;
  initial begin
    for(length_case=0;length_case<5;length_case=length_case+1)
    for(ci=0;ci<=4;ci=ci+1)
    for(co=1;co<=4;co=co+1)
    for(kernel=1;kernel<=16;kernel=kernel+15)
    for(st=0;st<=1;st=st+1) begin
      case(length_case)
        0: signal_length=17; 1: signal_length=31; 2: signal_length=33;
        3: signal_length=63; 4: signal_length=255;
      endcase
      active_c=(co>=2)?4:2;active_l=(co>=2)?16:32;
      reset=1; repeat(3) @(negedge clk);
      reset=0; cin_l2=ci;cout_l2=co;stride2=st;kernel_m1=kernel-1;len_in=signal_length;
      cfg_write=1; @(negedge clk);cfg_write=0;
      for(index=0;index<(signal_length*(1<<ci)+3)/4;index=index+1) begin
        act_wdata=0;
        for(j=0;j<4;j=j+1) begin
          n=index*4+j; act_wdata[j*8+:8]=activation(n/(1<<ci),n%(1<<ci));
        end
        act_push=1;@(negedge clk);
      end
      act_push=0;
      for(index=0;index<(kernel*(1<<ci)*(1<<co)+3)/4;index=index+1) begin
        w_wdata=0;
        for(j=0;j<4;j=j+1) begin
          n=index*4+j;
          w_wdata[j*8+:8]=weight_value(n/((1<<ci)*(1<<co)),(n/(1<<co))%(1<<ci),n%(1<<co));
        end
        w_waddr=index;w_we=1;@(negedge clk);
      end
      w_we=0;
      for(position=0;position<9;position=position+1)
      for(group=0;group<((1<<co)+active_c-1)/active_c;group=group+1) begin
        case(position)
          0: out_pos=0; 1: out_pos=1; 2: out_pos=15; 3: out_pos=16;
          4: out_pos=31; 5: out_pos=32; 6: out_pos=62;
          7: out_pos=(signal_length+(1<<st)-1)/(1<<st)-2;
          8: out_pos=(signal_length+(1<<st)-1)/(1<<st)-1;
        endcase
        if (out_pos < (signal_length+(1<<st)-1)/(1<<st) &&
            (signal_length<=128 || position>=7)) begin
        out_group=group;@(negedge clk);start=1;@(negedge clk);start=0;
        wait(done);@(negedge clk);
        for(p=0;p<active_l;p=p+1)
        for(c=0;c<active_c;c=c+1) if(group*active_c+c<(1<<co)) begin
          expected=0;
          for(k=0;k<kernel;k=k+1)
          for(j=0;j<(1<<ci);j=j+1) begin
            t=(out_pos+p)*(1<<st)-(kernel-1)/2+k;
            if(t>=0 && t<signal_length) expected=expected+activation(t,j)*weight_value(k,j,group*active_c+c);
          end
          if($signed(results[(p*active_c+c)*32+:32])!==expected)
            $fatal(1,"Mismatch cin=%0d cout=%0d K=%0d stride=%0d pos=%0d group=%0d p=%0d c=%0d got=%0d expected=%0d",
              ci,co,kernel,st,out_pos,group,p,c,$signed(results[(p*active_c+c)*32+:32]),expected);
          checks=checks+1;
        end
        cases=cases+1; end
      end
    end
    $display("ADAPTIVE_UNIT_PASS,cases=%0d,accumulators=%0d",cases,checks);$finish;
  end
  initial begin #100000000; $fatal(1,"Timeout");end
endmodule
