%include "ModX86ASm3eNASM.inc"

section .text
global CountChars_a
CountChars_a:
  xor rcx, rcx          ; i = 0
  xor rax, rax          ; res = 0
  mov r8b, sil          ; r8b = c

.Loop:
  mov r9b, byte [rdi + rcx] ; r9b = s[i]
  cmp r9b, 0                ; s[i] == '\0'?
  je  .Done
  add rcx, 1                ; i++
  cmp r9b, r8b              ; r8b == r9b?
  jne .Loop
  add rax, 1                ; res++
  jmp .Loop

.Done:
  ret
