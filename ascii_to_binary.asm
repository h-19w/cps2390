; Three-digit buffer at ASCIIBUF.
; R1 tells how many digits to convert.
; Put resulting decimal number in R0.

		.ORIG 0x4500

ASCIItoBinary  AND  R0, R0, #0  ; clear result
               ADD  R1, R1, #0  ; test # digits
               BRz  DoneAtoB    ; done if no digits
;
               LD   R3, NegZero ; R3 = -x30
               LEA  R2, ASCIIBUF
               ADD  R2, R2, R1
               ADD  R2, R2, #-1 ; points to ones digit
;
               LDR  R4, R2, #0  ; load digit to R4
               ADD  R4, R4, R3  ; convert to number
               ADD  R0, R0, R4  ; add ones contrib
               ADD  R1, R1, #-1  ; one less digit
               BRz  DoneAtoB     ; done if zero
               ADD  R2, R2, #-1  ; points to tens digit
;
               LDR  R4, R2, #0   ; load digit
               ADD  R4, R4, R3   ; convert to number
               LEA  R5, Lookup10 ; multiply by 10
               ADD  R5, R5, R4
               LDR  R4, R5, #0
               ADD  R0, R0, R4   ; adds tens contrib
;
               ADD  R1, R1, #-1  ; one less digit
               BRz  DoneAtoB     ; done if zero
               ADD  R2, R2, #-1  ; points to hundreds
                                 ; digit
               LDR  R4, R2, #0   ; load digit
               ADD  R4, R4, R3   ; convert to number
               LEA  R5, Lookup100 ; multiply by 100
               ADD  R5, R5, R4
               LDR  R4, R5, #0
               ADD  R0, R0, R4   ; adds 100's contrib
;
DoneAtoB       RET
NegZero        .FILL xFFD0  ; -x30
ASCIIBUF       .BLKW 4

Lookup10       	.FILL  #0
               	.FILL  #10
               	.FILL  #20
               	.FILL  #30
               	.FILL  #40
               	.FILL  #50
               	.FILL  #60
               	.FILL  #70
              	.FILL  #80
               	.FILL  #90
;
Lookup100     	.FILL  #0
               	.FILL  #100
              	.FILL  #200
               	.FILL  #300
               	.FILL  #400
               	.FILL  #500
               	.FILL  #600
               	.FILL  #700
               	.FILL  #800
               	.FILL  #900

		.END
