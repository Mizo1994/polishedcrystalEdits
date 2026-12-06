	bst 320,  68,  55,  55,  50,  50,  42
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, FLYING ; type
	db 45 ; catch rate
	db 64 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for ROWLET, OVERGROW, OVERGROW, ADAPTABILITY
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 HP

	; tm/hm learnset
	tmhm SOLAR_BEAM, LIGHT_SCREEN, SAFEGUARD, REST, PROTECT, GIGA_DRAIN, STEEL_WING, ATTRACT, SUNNY_DAY, FACADE, SWIFT, SHADOW_CLAW, FALSE_SWIPE, SWORDS_DANCE, SUBSTITUTE, ENDURE, SLEEP_TALK, BATON_PASS, SEED_BOMB, ENERGY_BALL, ZEN_HEADBUTT
	; end
