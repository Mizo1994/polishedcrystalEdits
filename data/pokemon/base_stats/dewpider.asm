	bst 269,  38,  40,  52,  40,  72,  27
	;   bst   hp  atk  def  sat  sdf  spe

	db WATER, BUG ; type
	db 200 ; catch rate
	db 54 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FAST ; gender ratio, step cycles to hatch

	abilities_for DEWPIDER, WATER_BUBBLE, WATER_BUBBLE, WATER_ABSORB
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_1, EGG_BUG ; egg groups

	ev_yield 1 SDf

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, ICE_BEAM, BLIZZARD, PROTECT, RAIN_DANCE, GIGA_DRAIN, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, LEECH_LIFE_HORN_LEECH_BITTER_BLADE, SCALD, X_SCISSOR, WATER_PULSE, POISON_JAB, SURF, WHIRLPOOL, WATERFALL, AQUA_TAIL, ENDURE, HEADBUTT, ICY_WIND, SLEEP_TALK, SWAGGER
	; end
