; R0 is between -999 and +999.
; Put sign character in ASCIIBUF, followed by three
; ASCII digit characters.

	       .ORIG 0x4000

BinaryToASCII  ST  R5, SAVEREG
	       LEA R5, SAVEREG
	       STR R1, R5, #1
	       STR R2, R5, #2
               STR R3, R5, #3
  	       LEA R1, ASCIIBUF  ; pt to result string
               ADD R0, R0, #0    ; test sign of value
               BRn NegSign
               LD  R2, ASCIIplus ; store '+'
               STR R2, R1, #0
               BRnzp  Begin100
NegSign        LD  R2, ASCIIneg  ; store '-'
               STR R2, R1, #0
               NOT R0, R0        ; convert value to pos
               ADD R0, R0, #1

Begin100       LD  R2, ASCIIoffset	;R2 = x30 
               LD  R3, Neg100		;R3 = -100
Loop100        ADD R0, R0, R3
               BRn End100
               ADD R2, R2, #1  ; add one to digit
               BRnzp  Loop100
End100         STR R2, R1, #1  ; store ASCII 100's digit
               LD  R3, Pos100
               ADD R0, R0, R3  ; restore last subtract
;
               LD  R2, ASCIIoffset
               LD  R3, Neg10
Loop10         ADD R0, R0, R3
               BRn End10
               ADD R2, R2, #1  ; add one to digit
               BRnzp  Loop10
End10          STR R2, R1, #2  ; store ASCII 10's digit
               ADD R0, R0, #10 ; restore last subtract
;
               LD  R2, ASCIIoffset
               ADD R2, R2, R0  ; convert one's digit
               STR R2, R1, #3  ; store one's digit
	       
	       LEA R5, SAVEREG
	       LDR R1, R5, #1
	       LDR R2, R5, #2
               LDR R3, R5, #3
	       LDR R5, R5, #0

               RET
;
ASCIIBUF    .BLKW 4
ASCIIplus   .FILL x2B   ; plus sign
ASCIIneg    .FILL x2D   ; neg sign
ASCIIoffset .FILL x30   ; zero
Neg100      .FILL xFF9C ; -100
Pos100      .FILL #100
Neg10       .FILL xFFF6 ; -10
SAVEREG	    .BLKW 4


	    .END


