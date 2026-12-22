	bst 260,  41,  35,  45,  58,  51,  30
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, NORMAL ; type
	db 255 ; catch rate
	db 52 ; base exp
	db NO_ITEM, MIRACLE_SEED ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for SMOLIV, EARLY_BIRD, HARVEST, SUSTAINABILITY
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, SAFEGUARD, SOLAR_BEAM, RETURN, DOUBLE_TEAM, SWIFT, SUBSTITUTE, FACADE, FLAME_CHARGE_ESPER_WING, REST, ATTRACT, ENERGY_BALL, CUT, CHARM, EARTH_POWER, ENDURE, SEED_BOMB, SLEEP_TALK, SWAGGER
	; end
