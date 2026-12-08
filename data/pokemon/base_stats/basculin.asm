	bst 460,  70,  92,  65,  80,  55,  98
	;   bst   hp  atk  def  sat  sdf  spe

	db WATER, WATER ; type
	db 25 ; catch rate
	db 161 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F0, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for BASCULIN, RECKLESS, ADAPTABILITY, MOLD_BREAKER
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_WATER_2, EGG_WATER_2 ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, ICE_BEAM, BLIZZARD, HYPER_BEAM, LIGHT_SCREEN, PROTECT, SAFEGUARD, RETURN, DOUBLE_TEAM, REFLECT, SUBSTITUTE, FACADE, REST, ATTRACT, WATER_PULSE, SURF, WHIRLPOOL, WATERFALL, AGILITY, AQUA_TAIL, DOUBLE_EDGE, ENDURE, HEADBUTT, IRON_HEAD, SLEEP_TALK, SWAGGER
	; end
