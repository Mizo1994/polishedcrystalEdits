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
	db   5, SACRED_ASH
	db  15, ITEM_FROM_MEM
	db -1 ; end

HiddenGrottoHiddenItems:
	db 160 ; total probability
	db  30, MULCH
	db  20, DREAM_BALL
	db  25, BIG_MUSHROOM
	db  20, BALMMUSHROOM
	db  10, RARE_CANDY
	db  10, PEARL_STRING
	db  10, PP_UP
	db   5, PP_MAX
	db  10, ABILITY_CAP
	db   5, ABILITYPATCH
	db  15, ITEM_FROM_MEM
	db -1 ; end
