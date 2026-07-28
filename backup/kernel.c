void kernel_main(void)
{
    volatile char* video = (volatile char*)0xB8000;

    const char* message = "Welcome to FilzaOS";

    int i = 0;

    while (message[i] != '\0')
    {
        video[i * 2] = message[i];
        video[i * 2 + 1] = 0x0F;
        i++;
    }

    while (1)
    {
        __asm__("hlt");
    }
}