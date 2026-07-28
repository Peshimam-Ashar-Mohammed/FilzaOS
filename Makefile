CC = gcc
CFLAGS = -m32 -ffreestanding -c
LDFLAGS = -m elf_i386 -T linker.ld

all: kernel.bin

kernel.o:
	$(CC) $(CFLAGS) kernel/kernel.c -o kernel.o

kernel.bin: kernel.o
	ld $(LDFLAGS) kernel.o -o kernel.bin