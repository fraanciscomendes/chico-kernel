CROSS=aarch64-linux-gnu
CFLAGS=-ffreestanding -nostdlib -O2

all: kernel.elf

boot.o:
	$(CROSS)-as src/boot.S -o $@

kernel.o:
	$(CROSS)-gcc $(CFLAGS) -c src/kernel.c -o $@

kernel.elf: boot.o kernel.o linker.ld
	$(CROSS)-ld -T linker.ld -o $@ boot.o kernel.o

run: kernel.elf
	qemu-system-aarch64 -machine virt -cpu cortex-a57 -nographic -kernel $<

clean:
	rm -f src/*.o src/kernel.elf

