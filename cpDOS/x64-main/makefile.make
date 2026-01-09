
all: kernel.bin iso

kernel.bin: boot.o kernel.o vga.o keyboard.o timer.o
    ld -m elf_i386 -T linker.ld -o kernel.bin boot.o kernel.o vga.o keyboard.o timer.o

boot.o:
    gcc -m32 -c boot.s -o boot.o

kernel.o:
    gcc -m32 -c kernel.cpp -o kernel.o

vga.o:
    gcc -m32 -c drivers/vga.cpp -o vga.o

keyboard.o:
    gcc -m32 -c drivers/keyboard.cpp -o keyboard.o

timer.o:
    gcc -m32 -c drivers/timer.cpp -o timer.o

iso:
    mkdir -p iso/boot/grub
    cp kernel.bin iso/boot/cpdos.bin
    echo 'set timeout=0' > iso/boot/grub/grub.cfg
    echo 'set default=0' >> iso/boot/grub/grub.cfg
    echo 'menuentry "CPDOS" {' >> iso/boot/grub/grub.cfg
    echo '  multiboot /boot/cpdos.bin' >> iso/boot/grub/grub.cfg
    echo '  boot' >> iso/boot/grub/grub.cfg
    echo '}' >> iso/boot/grub/grub.cfg
    grub-mkrescue -o cpdos.iso iso

run:
    qemu-system-i386 -cdrom cpdos.iso

clean:
    rm -f *.o kernel.bin
    rm -rf iso
