CXX      := g++
CXXFLAGS := -std=c++20 -O0 -g
NASM     := nasm
NASMFLAGS:= -f elf64 -g -F dwarf

all: ch02_01 ch02_02 ch02_03 ch02_04 ch02_05

ch02_01: ch02_01.o ch02_fasm.o
	$(CXX) $^ -o $@

ch02_02: ch02_02.o ch02_02_fcpp.o ch02_02_misc.o ch02_02_fasm.o
	$(CXX) $^ -o $@

ch02_03: ch02_03.o ch02_03_misc.o ch02_03_fasm.o
	$(CXX) $^ -o $@

ch02_04: ch02_04.o ch02_04_misc.o ch02_04_fasm.o
	$(CXX) $^ -o $@

ch02_05: ch02_05.o ch02_05_fasm.o
	$(CXX) $^ -o $@

%.o: %.cpp ch02_01.h ch02_02.h ch02_03.h ch02_04.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

%.o: %.s ModX86ASm3eNASM.inc
	$(NASM) $(NASMFLAGS) $< -o $@

.PHONY: all clean
clean:
	rm -f *.o ch02_01 ch02_02 ch02_03 ch02_04
