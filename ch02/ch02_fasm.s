%include "ModX86ASm3eNASM.inc"
section .text
global AddSubI32_a
AddSubI32_a:
  add edi,esi
  add edx,ecx
  sub edi,edx
  add edi,7

  mov eax,edi
  ret
