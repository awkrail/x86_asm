%include "ModX86ASm3eNASM.inc"

section .text
global CalcMat2dSquares_a
CalcMat2dSquares_a:
  xor r8, r8  ; i = 0
  test rdx, rdx ; m == 0?
  jz .Done
  test rcx, rcx ; n == 0?
  jz .Done
  
.Loop1:
  xor r9, r9  ; j = 0

.Loop2:
  ; r10 = n * i + j
  mov r10,rcx      ; r10 = n
  imul r10,r8      ; r10 = i*n
  add r10,r9       ; r10 = i*n + j

  ; rax = j * m + i
  mov rax,rdx      ; rax = m
  imul rax,r9      ; rax = j*m
  add rax,r8       ; rax = j*m + i

  ; square x[kx] * x[kx]
  mov r11d, dword [rsi + rax*4] ; r11d = x[j][i]
  imul r11d,r11d                ; r11d * r11d
  mov [rdi+r10*4],r11d          ; y[i][j] = x[j][i] * x[j][i]

  ; increment index - j
  add r9,1         ; j++
  cmp r9,rcx       ; j == n?
  jb .Loop2

  ; increment index - i
  add r8,1         ; i++
  cmp r8,rdx       ; i == m?
  jb .Loop1

.Done:
  ret
