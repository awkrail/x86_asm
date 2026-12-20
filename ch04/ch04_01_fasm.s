%include "ModX86ASm3eNASM.inc"

section .text
global SumElementsI32_a
SumElementsI32_a:
  xor rax,rax  ; sum = 0
  xor r10,r10  ; i = 0
  test rsi,rsi ; n == 0?
  jz .Done
  

.Loop:
  movsxd r11, dword [rdi + r10*4] ; r11d = x[i]
  add rax,r11  ; sum += x[i]
  add r10,1    ; i++
  cmp r10,rsi  ; i == n?
  jb .Loop

.Done:
  ret
