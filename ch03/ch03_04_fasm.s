%include "ModX86ASm3eNASM.inc"

section .text
global SignedMin1_a
SignedMin1_a:
  cmp esi,edi
  mov eax,edi
  cmovl eax,esi
  cmp edx,eax
  cmovl eax,edx
  ret

global SignedMax1_a
SignedMax1_a:
  cmp edi,esi
  mov eax,edi
  cmovl eax,esi
  cmp eax,edx
  cmovl eax,edx
  ret
