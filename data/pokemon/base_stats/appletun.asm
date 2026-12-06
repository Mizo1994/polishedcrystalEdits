	bst 485, 110,  85,  80, 100,  80,  30
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, DRAGON ; type
	db 45 ; catch rate
	db 170 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for APPLETUN, GLUTTONY, GLUTTONY, THICK_FAT
	db GROWTH_FAST ; growth rate
	dn EGG_PLANT, EGG_DRAGON ; egg groups

	ev_yield 2 HP

	; tm/hm learnset
	tmhm HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, REST, PROTECT, GIGA_DRAIN, ATTRACT, SUNNY_DAY, FACADE, SUBSTITUTE, ENDURE, SLEEP_TALK, DRAGON_PULSE, ENERGY_BALL, SEED_BOMB, LIGHT_SCREEN, REFLECT, SAFEGUARD, BULLDOZE, BODY_SLAM, EARTHQUAKE, GYRO_BALL
	; end
