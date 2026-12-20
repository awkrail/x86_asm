%include "ModX86ASm3eNASM.inc"

section .text
global CalcArrayVals_a
CalcArrayVals_a:
  xor r10,r10   ; i = 0
  test rcx,rcx  ; n == 0?
  mov r8,rdx    ; r8 = rdx
  jz .Done

.Loop:
  mov rax, qword [rsi + r10*8] ; rax = (int64_t)a[i]
  mov r11, qword [r8 + r10*8] ; r11 = (int64_t)b[i]
  
  imul rax,rax, 25 ; a[i] * 25 lea is better, really?
  add r11, 10      ; b[i] + 10
  cqo
  idiv r11         ; (a[i] * 25) / (b[i] + 10)

  mov [rdi+r10*8],rax ; c[i] = rax
  add r10,1           ; i++
  cmp r10,rcx         ; i == n?
  jb .Loop

.Done:
  ret
