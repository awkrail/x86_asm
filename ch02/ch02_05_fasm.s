%include "ModX86ASm3eNASM.inc"
section .text
global MulI32_a
MulI32_a:
  mov eax,edx
  imul edx,ecx
  mov [rdi],edx

  movsxd rax,eax
  movsxd rcx,ecx
  imul rcx
  mov [rsi],rax

  ret

global DivI32_a
DivI32_a:
  or ecx,ecx
  jz InvalidDivisor

  mov eax,edx
  cdq
  idiv ecx

  mov [rdi],eax
  mov [rsi],edx

  mov eax,1
  ret

InvalidDivisor:
  xor eax,eax
  ret
