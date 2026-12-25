CXX      := g++
CXXFLAGS := -std=c++20 -O0 -g
NASM     := nasm
NASMFLAGS:= -f elf64 -g -F dwarf

all: ch05_01 ch05_02

ch05_01: ch05_01.o ch05_01_fasm.o
	$(CXX) $^ -o $@

ch05_02: ch05_02.o ch05_02_fasm.o
	$(CXX) $^ -o $@

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

%.o: %.s ModX86ASm3eNASM.inc
	$(NASM) $(NASMFLAGS) $< -o $@

.PHONY: all clean
clean:
	rm -f *.o ch05_01 ch05_02
