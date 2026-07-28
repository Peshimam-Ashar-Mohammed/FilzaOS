#include "vga.h"

volatile char* video = (volatile char*)0xB8000;
int cursor = 0;

void clearScreen()
{
    for (int i = 0; i < 80 * 25; i++)
    {
        video[i * 2] = ' ';
        video[i * 2 + 1] = 0x00;   // Black background
    }

    cursor = 0;
}

void print(const char* str)
{
    while (*str)
    {
        video[cursor++] = *str++;
        video[cursor++] = 0x0D;    // Bright purple
    }
}