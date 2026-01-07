#include "vga.hpp"

namespace vga {
    static char* vga_mem = (char*)0xB8000;

    void init() {
        // Clear screen to spaces
        for (int i = 0; i < 80 * 25; i++) {
            vga_mem[i * 2] = ' ';
            vga_mem[i * 2 + 1] = 0x0F;
        }
    }

    void putc(char c, int pos) {
        vga_mem[pos * 2] = c;
        vga_mem[pos * 2 + 1] = 0x0F;
    }
}
