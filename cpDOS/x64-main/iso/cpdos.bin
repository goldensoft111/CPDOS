#include "drivers/vga.hpp"
#include "drivers/keyboard.hpp"
#include "drivers/timer.hpp"

extern "C" void kernel_main() {
    vga::init();
    keyboard::init();
    timer::init();

    char* vga = (char*)0xB8000;
    const char* msg = "Hello from CPPDOS!";
    int i = 0;

    while (msg[i]) {
        vga[i * 2] = msg[i];
        vga[i * 2 + 1] = 0x0F;
        i++;
    }

    while (1) { }
}
