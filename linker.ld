ENTRY(__start)

SECTIONS
{
    /* QEMU loads the kernel here by default */
    . = 0x40000000;

    /* Text/code section */
    .text : {
        KEEP(*(.text.boot))   /* Ensure boot code (like _start) stays */
        *(.text*)             /* All other code */
    }

    /* Read-only data */
    .rodata : {
        *(.rodata*)
    }

    /* Initialized data */
    .data : {
        *(.data*)
    }

    /* Uninitialized data (zeroed at runtime) */
    .bss : {
        __bss_start = .;
        *(.bss*)
        *(COMMON)
        __bss_end = .;
    }

    /* Stack (optional, you can set manually in assembly) */
    . = ALIGN(16);
    __stack_top = . + 0x10000; /* 64KB stack */
}

