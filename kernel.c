#include "vga.h"

void kernel_main(void)
{
    clearScreen();

    print("Welcome to FilzaOS!");

    while (1)
    {
        __asm__("hlt");
    }
}






// void kernel_main(void)
// {
//     volatile char* video = (volatile char*)0xB8000;

//     // Clear the screen
//     for (int i = 0; i < 80 * 25; i++)
//     {
//         video[i * 2] = ' ';
//         video[i * 2 + 1] = 0x07;
//     }

//     const char* message = "Welcome to FilzaOS!";

//     for (int i = 0; message[i] != '\0'; i++)
//     {
//         video[i * 2] = message[i];
//         video[i * 2 + 1] = 0x05;
//     }

//     while (1)
//     {
//         __asm__("hlt");
//     }
// }