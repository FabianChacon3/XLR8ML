.section .text.start,"ax",@progbits
.globl _start
_start:
    la sp, __stack_top
    csrci 0x320, 1
    call main
1:  j 1b

