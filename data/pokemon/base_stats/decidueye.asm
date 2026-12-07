	bst 530,  78, 107,  75, 100, 100,  70
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GHOST ; type
	db 45 ; catch rate
	db 255 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for DECIDUEYE, OVERGROW, OVERGROW, ADAPTABILITY
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 3 Atk

	; tm/hm learnset
	tmhm SOLAR_BEAM, LIGHT_SCREEN, SAFEGUARD, REST, PROTECT, GIGA_DRAIN, STEEL_WING, ATTRACT, SUNNY_DAY, FACADE, SWIFT, SHADOW_CLAW, SWORDS_DANCE, SUBSTITUTE, ENDURE, SLEEP_TALK, BATON_PASS, SEED_BOMB, ENERGY_BALL, HYPER_BEAM, GIGA_IMPACT, U_TURN, ACROBATICS, SHADOW_BALL, ZEN_HEADBUTT
	; end
