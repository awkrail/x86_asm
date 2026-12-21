%include "ModX86ASm3eNASM.inc"

section .text
global CompareArrays_a
CompareArrays_a:
  cmp rdx, 0      ; n <= 0?
  jle .BadArg
  xor rax, rax    ; i = 0

.Loop:
  cmp rax, rdx   ; i < n?
  jg .Done
  mov r8d, dword [rdi + rax*4] ; r8d = x[i]
  mov r9d, dword [rsi + rax*4] ; r9d = y[i]
  cmp r8d, r9d   ; r8d != r9d?
  jne .Done
  add rax, 1     ; i++
  jmp .Loop

.Done:
  ret

.BadArg:
  xor rax, rax
  mov rax, -1
  ret
