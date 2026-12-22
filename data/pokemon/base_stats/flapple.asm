	bst 485,  70, 110,  80,  95,  60,  70
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, DRAGON ; type
	db 45 ; catch rate
	db 170 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for FLAPPLE, RIPEN, GLUTTONY, HUSTLE
	db GROWTH_FAST ; growth rate
	dn EGG_PLANT, EGG_DRAGON ; egg groups

	ev_yield 2 Atk

	; tm/hm learnset
	tmhm HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, REST, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, ATTRACT, SUNNY_DAY, FACADE, FLAME_CHARGE_ESPER_WING, SUBSTITUTE, ENDURE, SLEEP_TALK, DRAGON_PULSE_POLLEN_PUFF, ENERGY_BALL, SEED_BOMB, FLY, U_TURN, ACROBATICS
	; end
