	bst 260,  40,  40,  80,  40,  40,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, DRAGON ; type
	db 255 ; catch rate
	db 52 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for APPLIN, GLUTTONY, GLUTTONY, BULLETPROOF
	db GROWTH_FAST ; growth rate
	dn EGG_PLANT, EGG_DRAGON ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, REST, PROTECT, GIGA_DRAIN, ATTRACT, SUNNY_DAY, FACADE, SUBSTITUTE, ENDURE, SLEEP_TALK, DRAGON_PULSE, ENERGY_BALL, SEED_BOMB
	; end
