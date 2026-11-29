set scope /pulp_tb/dut/i_pulpissimo/soc_domain_i/i_0
foreach stop {2us 150us 150us} {
    run $stop
    puts "DEBUG_TIME=[current_time]"
    foreach name {s_soc_clk s_rstn_cluster_sync_soc s_fc_fetchen s_fc_bootaddr} {
        if {[catch {get_value -radix hex $scope/$name} value]} { puts $value } else { puts "$name=$value" }
    }
}
quit