HiddenGrottoPokemonIndexes:
	db  40 ; total probability
	db  10, $0
	db  10, $1
	db  10, $2
	db  10, $3
	db -1 ; end

HiddenGrottoItems:
	db 160 ; total probability
	db  40, ULTRA_BALL
	db  25, MAX_REPEL
	db  25, MAX_POTION
	db  20, FULL_RESTORE
	db  15, MAX_REVIVE
	db  15, BIG_NUGGET
	db  20, ITEM_FROM_MEM
	db -1 ; end

HiddenGrottoHiddenItems:
	db 160 ; total probability
	db  40, MULCH
	db  20, DREAM_BALL
	db  25, BIG_MUSHROOM
	db  20, BALMMUSHROOM
	db  10, RARE_CANDY
	db  10, PEARL_STRING
	db  10, PP_UP
	db   5, PP_MAX
	db  10, ABILITY_CAP
	db   5, ABILITYPATCH
	db   5, SACRED_ASH
	db -1 ; end

MACRO grotto_amount
; item, minimum, maximum
	db \1, \2, \3 - \2 + 1
ENDM

HiddenGrottoItemAmounts:
; items not listed here are found one at a time
	grotto_amount ULTRA_BALL,   3, 6
	grotto_amount MAX_REPEL,    3, 6
	grotto_amount MAX_POTION,   3, 6
	grotto_amount FULL_RESTORE, 3, 6
	grotto_amount MAX_REVIVE,   1, 2
	grotto_amount MULCH,        4, 6
	grotto_amount DREAM_BALL,   2, 4
	grotto_amount BIG_MUSHROOM, 2, 4
	grotto_amount BALMMUSHROOM, 1, 3
	grotto_amount RARE_CANDY,   1, 2
	grotto_amount PEARL_STRING, 1, 2
	grotto_amount PP_UP,        1, 3
	db -1 ; end
