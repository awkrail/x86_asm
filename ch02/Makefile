CXX      := g++
CXXFLAGS := -std=c++20 -O0 -g
NASM     := nasm
NASMFLAGS:= -f elf64 -g -F dwarf

ch02_01: ch02_01.o ch02_fasm.o
	$(CXX) $^ -o $@

%.o: %.cpp ch02_01.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

%.o: %.s ModX86ASm3eNASM.inc
	$(NASM) $(NASMFLAGS) $< -o $@

clean:
	rm -f *.o ch02_01
