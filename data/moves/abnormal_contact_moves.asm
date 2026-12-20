; Typically, a move makes contact if a move's category is Physical
; This lists all exceptions
AbnormalContactMoves:
	; Special moves that make contact
	db DRAINING_KISS
	db PETAL_DANCE
	; Physical moves that don't make contact
	db BONEMERANG_DRAGON_DARTS
	db BULLDOZE
	db EARTHQUAKE
	db EXPLOSION
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	db GUNK_SHOT
	db ICE_SHARD_BULLET_PUNCH
	db ICICLE_CRASH
	db ICICLE_SPEAR
	db MAGNITUDE
	db PAY_DAY
	db PIN_MISSILE
	db POISON_STING
	db PSYCHO_CUT
	db RAZOR_LEAF
	db ROCK_BLAST
	db ROCK_SLIDE
	db ROCK_THROW_VINE_WHIP
	db SACRED_FIRE
	db SEED_BOMB
	db STONE_EDGE
	db -1 ; Terminator only, Struggle makes contact. Checked for directly.
