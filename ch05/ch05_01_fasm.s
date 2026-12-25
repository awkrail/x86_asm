%include "ModX86ASm3eNASM.inc"

section .rdata
F32_ScaleFtoC dd 0.55555
F32_32p0      dd 32.0

section .text
global ConvertFtoC_avx
ConvertFtoC_avx:
  vmovss xmm1, [F32_32p0]  ; xmm1 = 32
  vsubss xmm2, xmm0, xmm1  ; xmm2 = f - 32

  vmovss xmm1, [F32_ScaleFtoC] ; xmm1 = 5 / 9
  vmulss xmm0, xmm2, xmm1
  ret
  
