CXX      := g++
CXXFLAGS := -std=c++20 -O0 -g
NASM     := nasm
NASMFLAGS:= -f elf64 -g -F dwarf

all: ch03_01 ch03_02 ch03_03 ch03_04 ch03_05

ch03_01: ch03_01.o ch03_01_fasm.o
	$(CXX) $^ -o $@

ch03_02: ch03_02.o ch03_02_fasm.o
	$(CXX) $^ -o $@

ch03_03: ch03_03.o ch03_03_fasm.o
	$(CXX) $^ -o $@

ch03_04: ch03_04.o ch03_04_fasm.o
	$(CXX) $^ -o $@

ch03_05: ch03_05.o ch03_05_fasm.o
	$(CXX) $^ -o $@

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

%.o: %.s ModX86ASm3eNASM.inc
	$(NASM) $(NASMFLAGS) $< -o $@

.PHONY: all clean
clean:
	rm -f *.o ch03_01 ch03_02 ch03_03 ch03_04 ch03_05
