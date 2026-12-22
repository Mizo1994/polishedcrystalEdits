	bst 280,  40,  27,  60,  37,  50,  66
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, FAIRY ; type
	db 190 ; catch rate
	db 56 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for COTTONEE, PRANKSTER, INFILTRATOR, CHLOROPHYLL
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FAIRY, EGG_PLANT ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, LIGHT_SCREEN, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, SAFEGUARD, SOLAR_BEAM, RETURN, DOUBLE_TEAM, REFLECT, SWIFT, SUBSTITUTE, FACADE, REST, ATTRACT, DAZZLINGLEAM, ENERGY_BALL, U_TURN, SMOKESCREEN_FLASH, CHARM, ENDURE, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
