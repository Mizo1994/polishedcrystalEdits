	bst 280,  45,  35,  50,  70,  50,  30
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 190 ; catch rate
	db 56 ; base exp
	db NO_ITEM, MIRACLE_SEED ; held items
	dn GENDER_F100, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for PETILIL, CHLOROPHYLL, OWN_TEMPO, LEAF_GUARD
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, SAFEGUARD, SOLAR_BEAM, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, ENERGY_BALL, DRAGON_PULSE_POLLEN_PUFF, SMOKESCREEN_FLASH, CUT, CHARM, ENDURE, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
