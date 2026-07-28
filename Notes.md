Memory Allocation:

    Memory Address
    0xB8000 -> Character
    0xB8001 -> Color
    0xB8002 -> Character
    0xB8003 -> Color

video_memory[0] = 'H';      //B8001
video_memory[1] = 0x07;     //B8002

0x07 is storing clrs and shit

Linker seperates code into sections:

1 MB
│
├── .text      (CPU instructions)
├── .rodata    (constant strings)
├── .data      (initialized variables)
└── .bss       (zero-initialized variables)


