%include "ModX86ASm3eNASM.inc"
section .text
global SumValsI32_a
SumValsI32_a:
  add edi,esi
  add edi,edx
  add edi,ecx

  add edi,r8d
  add edi,r9d
  add edi,[rsp+8]
  add edi,[rsp+16]

  mov eax,edi
  ret

global MulValsU64_a
MulValsU64_a:
  mov r10,rdx
  mov rax,rdi
  mul rsi
  mul r10
  mul rcx
  mul r8
  mul r9
  mul qword [rsp+8]
  mul qword [rsp+16]
  ret
