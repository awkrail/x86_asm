%include "ModX86ASm3eNASM.inc"

section .text
global CopyArrays_a
CopyArrays_a:
  mov rcx,rdx
  rep movsd
  ret
