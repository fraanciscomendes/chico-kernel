// kernel.c
#include <stdint.h>

#define UART0_BASE 0x09000000  // QEMU virt machine UART (PL011)

static inline void mmio_write(uint64_t reg, uint64_t val) {
    *(volatile uint64_t *)reg = val;
}

static inline void uart_putc(char c) {
    // Wait until UART can accept a new character
    while (*(volatile uint64_t *)(UART0_BASE + 0x18) & (1 << 5)) ;
    mmio_write(UART0_BASE, c);
}

static void uart_puts(const char *s) {
    while (*s)
        uart_putc(*s++);
}

void kernel_main(void) {
    uart_puts("Hello from kernel!\r\n");
    while (1);
}

