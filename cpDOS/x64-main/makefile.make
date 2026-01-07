all:
    gcc -m32 -c drivers/vga.cpp -o vga.o
    gcc -m32 -c drivers/keyboard.cpp -o keyboard.o
    gcc -m32 -c drivers/timer.cpp -o timer.o
    gcc -m32 -c boot.s -o boot.o
    gcc -m32 -c kernel.cpp -o kernel.o
    ld -m elf_i386 -T linker.ld boot.o kernel.o -o kernel.bin

run:
    qemu-system-i386 -kernel kernel.bin
