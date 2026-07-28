AS = as
CC = gcc
LD = ld

ASFLAGS = --32
CFLAGS = -m32 -ffreestanding -fno-pie -fno-stack-protector -nostdlib -nostartfiles -Wall -Wextra
LDFLAGS = -m elf_i386 -T linker.ld -nostdlib
all: FilzaOS.iso

boot.o: boot.s
	$(AS) $(ASFLAGS) boot.s -o boot.o

kernel.o: kernel.c vga.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o
	$(CC) $(CFLAGS) -c vga.c -o vga.o

kernel.bin: boot.o kernel.o vga.o
	$(LD) $(LDFLAGS) boot.o kernel.o vga.o -o kernel.bin

FilzaOS.iso: kernel.bin
	mkdir -p iso/boot/grub
	cp kernel.bin iso/boot/kernel.bin
	cp boot/grub/grub.cfg iso/boot/grub/grub.cfg
	grub-mkrescue -o FilzaOS.iso iso

run: FilzaOS.iso
	qemu-system-i386 -cdrom FilzaOS.iso

clean:
	rm -rf *.o kernel.bin FilzaOS.iso iso