	bst 280,  40,  50,  80,  50,  40,  20
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, DRAGON ; type
	db 255 ; catch rate
	db 62 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for APPLIN, RIPEN, SUSTAINABILITY, BULLETPROOF
	db GROWTH_FAST ; growth rate
	dn EGG_PLANT, EGG_DRAGON ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, REST, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, ATTRACT, SUNNY_DAY, FACADE, SUBSTITUTE, ENDURE, SLEEP_TALK, DRAGON_PULSE_POLLEN_PUFF, ENERGY_BALL, SEED_BOMB
	; end
