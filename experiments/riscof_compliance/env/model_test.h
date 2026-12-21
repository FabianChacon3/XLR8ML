#ifndef _COMPLIANCE_MODEL_H
#define _COMPLIANCE_MODEL_H

#if XLEN == 64
  #define ALIGNMENT 3
#else
  #define ALIGNMENT 2
#endif

#define RVMODEL_DATA_SECTION

#define RVMODEL_HALT \
        li t0, 0x90000000; \
        la t1, begin_signature; \
        la t2, end_signature; \
        sw t1, 0(t0); \
        sw t2, 4(t0); \
        li t3, 1; \
        sw t3, 8(t0); \
self_loop: \
        j self_loop;

#define RVMODEL_BOOT
#define RVMODEL_DATA_BEGIN \
        .pushsection .tohost,"aw",@progbits; \
        .align 8; .global tohost; tohost: .dword 0; \
        .align 8; .global fromhost; fromhost: .dword 0; \
        .popsection; \
        .align 8; .global begin_regstate; begin_regstate: \
        .word 128; \
        .align 8; .global end_regstate; end_regstate: \
        .word 4; \
        .align 4; .global begin_signature; begin_signature:
#define RVMODEL_DATA_END \
        .align 4; .global end_signature; end_signature:
#define RVMODEL_IO_INIT
#define RVMODEL_IO_WRITE_STR(_R, _STR)
#define RVMODEL_IO_CHECK()
#define RVMODEL_IO_ASSERT_GPR_EQ(_SP, _R, _I)
#define RVMODEL_IO_ASSERT_SFPR_EQ(_F, _R, _I)
#define RVMODEL_IO_ASSERT_DFPR_EQ(_D, _R, _I)
#define RVMODEL_SET_MSW_INT
#define RVMODEL_CLEAR_MSW_INT
#define RVMODEL_CLEAR_MTIMER_INT
#define RVMODEL_CLEAR_MEXT_INT

#endif
