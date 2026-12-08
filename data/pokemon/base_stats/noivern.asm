	bst 535,  85,  70,  80,  97,  80, 123
	;   bst   hp  atk  def  sat  sdf  spe

	db FLYING, DRAGON ; type
	db 20 ; catch rate
	db 187 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for NOIVERN, FRISK, INFILTRATOR, INFILTRATOR
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_DRAGON ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm DARK_PULSE, X_SCISSOR, DRAGON_PULSE, FLAMETHROWER, PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, CUT, ROOST, FLY, CURSE, SUNNY_DAY, STEEL_WING, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, ZAP_CANNON, ACROBATICS, SHADOW_BALL, DRAGON_CLAW
	; end
