	bst 310,  40,  61,  54,  45,  45,  65
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 45 ; catch rate
	db 62 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SPRIGATITO, OVERGROW, OVERGROW, PROTEAN
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_PLANT ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, HONE_CLAWS, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, SOLAR_BEAM, IRON_TAIL, RETURN, DOUBLE_TEAM, SWIFT, SUBSTITUTE, FACADE, REST, ATTRACT, ENERGY_BALL, ACROBATICS, SHADOW_CLAW, U_TURN, CUT, AGILITY_ROCK_POLISH, BODY_SLAM, CHARM, ENDURE, HEADBUTT, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
