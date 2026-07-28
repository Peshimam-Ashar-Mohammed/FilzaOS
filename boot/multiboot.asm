section .multiboot
align 8

dd 0xE85250D6
dd 0
dd header_end - $$
dd -(0xE85250D6 + 0 + (header_end - $$))

dw 0
dw 0
dd 8

header_end: