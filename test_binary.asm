;
; Test Binary to ascii 

		.ORIG 0x3000
		LD  R0, data
		LD  R3, BinaryAscii
		JSRR  R3
		HALT

BinaryAscii	.FILL  0x4000
data		.FILL  0x0100
		.END

