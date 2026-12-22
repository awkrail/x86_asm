CXX      := g++
CXXFLAGS := -std=c++20 -O0 -g
NASM     := nasm
NASMFLAGS:= -f elf64 -g -F dwarf

all: ch04_01 ch04_02 ch04_03 ch04_04 ch04_05 ch04_06 ch04_07

ch04_01: ch04_01.o ch04_01_fasm.o
	$(CXX) $^ -o $@

ch04_02: ch04_02.o ch04_02_fasm.o
	$(CXX) $^ -o $@

ch04_03: ch04_03.o ch04_03_fasm.o
	$(CXX) $^ -o $@

ch04_04: ch04_04.o ch04_04_fasm.o
	$(CXX) $^ -o $@

ch04_05: ch04_05.o ch04_05_fasm.o
	$(CXX) $^ -o $@

ch04_06: ch04_06.o ch04_06_fasm.o
	$(CXX) $^ -o $@

ch04_07: ch04_07.o ch04_07_fasm.o
	$(CXX) $^ -o $@

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

%.o: %.s ModX86ASm3eNASM.inc
	$(NASM) $(NASMFLAGS) $< -o $@

.PHONY: all clean
clean:
	rm -f *.o ch04_01 ch04_02 ch04_03 ch04_04 ch04_05 ch04_06 ch04_07
