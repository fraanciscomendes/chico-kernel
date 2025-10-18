.section .text
.global __start

.align 12
.space 4096
stack_top:

__start:
        // load stack address to general purpose register
        ldr x0, =stack_top
        // set stack pointer to the beginning of the stack
        mov sp, x0

        ldr x0, =__bss_start
        ldr x1, =__bss_end

zero_bss:      
        cmp x0, x1
        b.ge kstart
        str xzr, [x0], #8
        b zero_bss

kstart:
        bl kernel_main

hang:
        wfe
        b hang

           
