# Opção 1: Usando NASM
AS = nasm
ASFLAGS = -f elf64
LD = ld

all: hello_world.out

hello_world.out: hello_world.o
	$(LD) -o $@ $^

hello_world.o: hello_world.asm
	$(AS) $(ASFLAGS) -o $@ $<

clean:
	rm -f *.out *.o

# Opção 2: Usando GAS (GNU Assembler) - descomente se preferir
# AS = as
# ASFLAGS = --64
# LD = ld
#
# all: hello_world.out
#
# hello_world.out: hello_world.o
# 	$(LD) -o $@ $^
#
# hello_world.o: hello_world.s
# 	$(AS) $(ASFLAGS) -o $@ $<
#
# clean:
# 	rm -f *.out *.o
