; These species use four colors besides black and white. Some tiles of their pics
; use another palette, which has the two extra colors; see GetExtraColorPic.
; On screens which don't support that, the tiles use the pic's own colors.

DEF EXTRACOLORPIC_FRONT EQU 0
DEF EXTRACOLORPIC_BACK EQU 7 + 2 colors

ExtraColorPics:
	; species, data, shiny data
MACRO extra_color_pic
	assert HIGH(\1) == 1
	db LOW(\1)
	dw \2ExtraColors, Shiny\2ExtraColors
ENDM
	extra_color_pic TURTONATOR, Turtonator
	extra_color_pic DRAMPA, Drampa
	extra_color_pic ZIGZAGOON, Zigzagoon
	extra_color_pic LINOONE, Linoone
	extra_color_pic OBSTAGOON, Obstagoon
	extra_color_pic EMOLGA, Emolga
	db 0 ; end

MACRO pic_color
; the pic's own color 1 or 2, which can depend on DVs
	dw $8000 | ((\1) - 1) * COLOR_SIZE
ENDM

; Each has a bit for each tile of the 7x7 frontpic, its extra colors, a bit for
; each tile of the 6x6 backpic, and its extra colors.

EmolgaExtraColors:
	db %00000000, %00000000, %00100000, %00000000, %11011000, %11011000, %11011000
	pic_color 1
	RGB 26, 18, 05
	db %00000000, %00000000, %00000000, %00000000, %00000000, %00001100
	pic_color 1
	RGB 26, 18, 05

ShinyEmolgaExtraColors:
	db %00000000, %00000000, %00100000, %00000000, %11011000, %11011000, %11011000
	pic_color 1
	RGB 25, 18, 09
	db %00000000, %00000000, %00000000, %00000000, %00000000, %00001100
	pic_color 1
	RGB 25, 18, 09

TurtonatorExtraColors:
	db %00011100, %00011000, %00110000, %00000000, %00000100, %00000100, %00000000
	RGB 29, 31, 10
	pic_color 2
	db %00011100, %00000000, %00000000, %00000000, %00010000, %00000000
	RGB 29, 31, 10
	pic_color 2

ShinyTurtonatorExtraColors:
	db %01011100, %01100000, %11110000, %11000000, %01000000, %01000000, %00000000
	RGB 29, 31, 12
	RGB 16, 05, 07
	db %00011100, %00000000, %00000000, %00000000, %00010000, %00000000
	RGB 29, 31, 12
	pic_color 2

DrampaExtraColors:
	db %00000000, %10000000, %00010000, %00110000, %11110010, %11111010, %11111110
	RGB 20, 21, 23
	RGB 30, 16, 23
	db %00010000, %00010000, %00011000, %00011000, %00011000, %00011000
	RGB 28, 31, 10
	pic_color 2

ShinyDrampaExtraColors:
	db %00000000, %10000000, %00000000, %00100000, %11100010, %01111010, %11111110
	RGB 20, 21, 23
	RGB 30, 16, 23
	db %00010000, %00010000, %00011000, %00011000, %00011000, %00011000
	RGB 29, 31, 12
	pic_color 2

ZigzagoonExtraColors:
	db %00000000, %00000000, %00000000, %00000000, %01100000, %01100000, %01100000
	RGB 28, 08, 08
	pic_color 2
	db %00000000, %00000000, %00000000, %00000100, %00000000, %00001000
	RGB 28, 08, 08
	pic_color 2

ShinyZigzagoonExtraColors:
	db %00000000, %00000000, %00000000, %00000000, %01100000, %01100000, %01100000
	RGB 29, 08, 05
	pic_color 2
	db %00000000, %00000000, %00000000, %00000100, %00000000, %00001000
	RGB 29, 08, 05
	pic_color 2

LinooneExtraColors:
	db %00000000, %00000000, %00100000, %00100000, %00100000, %00000000, %00000000
	pic_color 1
	RGB 28, 08, 08
	db %00000000, %00000000, %00000000, %00000000, %00000000, %00000000
	RGB 28, 08, 08
	pic_color 2

ShinyLinooneExtraColors:
	db %00000000, %00000000, %00100000, %00100000, %00100000, %00000000, %00000000
	pic_color 1
	RGB 29, 08, 05
	db %00000000, %00000000, %00000000, %00000000, %00000000, %00000000
	RGB 29, 08, 05
	pic_color 2

ObstagoonExtraColors:
	db %00000000, %00000000, %01000000, %00100000, %01100000, %00100000, %00000000
	RGB 28, 08, 08
	pic_color 2
	db %00000000, %00000100, %00001100, %00000100, %00000000, %00000000
	RGB 28, 08, 08
	pic_color 2

ShinyObstagoonExtraColors:
	db %00000000, %00000000, %01000000, %00100000, %01100000, %00100000, %00000000
	RGB 29, 08, 05
	pic_color 2
	db %00000000, %00000100, %00001100, %00000100, %00000000, %00000000
	RGB 29, 08, 05
	pic_color 2
