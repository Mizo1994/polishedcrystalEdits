; Syntactic sugar MACROs

MACRO? lb ; r, hi, lo
	ld \1, LOW(\2) << 8 | LOW(\3)
ENDM

MACRO? ln ; r, hi, lo[, hi, lo]
	if _NARG == 3
		ld \1, ((\2) & $f) << 4 | ((\3) & $f)
	else
		lb \1, ((\2) & $f) << 4 | ((\3) & $f), ((\4) & $f) << 4 | ((\5) & $f)
	endc
ENDM

MACRO? lp ; r, species[, form]
	if _NARG == 2
		lb \1, HIGH(\2) << MON_EXTSPECIES_F, LOW(\2)
	else
		lb \1, HIGH(\2) << MON_EXTSPECIES_F | \3, LOW(\2)
	endc
ENDM

MACRO? maskbits
; masks just enough bits to cover the first argument
; the second argument is an optional shift amount
; e.g. "maskbits 26" becomes "and %00011111" (since 26 - 1 = %00011001)
; and "maskbits 3, 2" becomes "and %00001100" (since "maskbits 3" becomes %00000011)
; example usage in rejection sampling:
; .loop
; 	call Random
; 	maskbits 26
; 	cp 26
; 	jr nc, .loop
	def x = (1 << BITWIDTH((\1) - 1)) - 1
	if _NARG == 2
		def x <<= \2
	endc
	and x
ENDM

MACRO ldpixel
	if _NARG >= 5
		lb \1, \2 * 8 + \4, \3 * 8 + \5
	else
		lb \1, \2 * 8, \3 * 8
	endc
ENDM

DEF depixel EQUS "ldpixel de,"
DEF bcpixel EQUS "ldpixel bc,"


; Design patterns

DEF eventflagset   EQUS "flagset wEventFlags,"
DEF eventflagreset EQUS "flagreset wEventFlags,"
DEF eventflagcheck EQUS "flagcheck wEventFlags,"

MACRO flagset
	ld hl, \1 + (\2 >> 3)
	set (\2 & $7), [hl]
ENDM

MACRO flagreset
	ld hl, \1 + (\2 >> 3)
	res (\2 & $7), [hl]
ENDM

MACRO flagcheck
	ld hl, \1 + (\2 >> 3)
	bit (\2 & $7), [hl]
ENDM

MACRO changebridgeblock
	; lb de, \1 + 4, \2 + 4
	; call GetBlockLocation
	ld hl, wOverworldMapBlocks + (\2 / 2 + 3) * (\4_WIDTH + 6) + \1 / 2 + 3
	; hard-coding the above calculation for efficiency
	ld [hl], \3
ENDM

MACRO player_gender_to_trainer_class
; a = a player gender (PLAYER_* constant) -> a = that character's trainer class
	assert PLAYER_MALE + 1 == CAL
	assert PLAYER_FEMALE + 1 == CARRIE
	assert PLAYER_ENBY + 1 == JACKY
	assert PLAYER_BETA + 1 == EUNA
	assert PLAYER_DAWN == NUM_PLAYER_GENDERS - 1
	inc a
	cp PLAYER_DAWN + 1
	jr nz, .not_dawn\@
	ld a, HIKARI
.not_dawn\@
ENDM

MACRO player_gender_to_ow_pal
; a = a player gender (PLAYER_* constant) -> a = that character's PAL_OW_* palette
; (also the index of that color in gfx/icons/icons.pal)
	assert PLAYER_MALE == PAL_OW_RED
	assert PLAYER_FEMALE == PAL_OW_BLUE
	assert PLAYER_ENBY == PAL_OW_GREEN
	assert PLAYER_BETA == PAL_OW_PURPLE
	assert PLAYER_DAWN == NUM_PLAYER_GENDERS - 1
	cp PLAYER_DAWN
	jr nz, .not_dawn\@
	ld a, PAL_OW_PINK
.not_dawn\@
ENDM
