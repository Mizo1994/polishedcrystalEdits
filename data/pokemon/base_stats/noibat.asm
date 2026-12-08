	bst 245,  40,  30,  35,  45,  40,  55
	;   bst   hp  atk  def  sat  sdf  spe

	db FLYING, DRAGON ; type
	db 190 ; catch rate
	db 49 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for NOIBAT, FRISK, INFILTRATOR, INFILTRATOR
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_DRAGON ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm DARK_PULSE, X_SCISSOR, DRAGON_PULSE, PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, CUT, ROOST, FLY, CURSE, SUNNY_DAY, STEEL_WING, SUBSTITUTE, PROTECT, SOLAR_BEAM, ZAP_CANNON, ACROBATICS, SHADOW_BALL, DRAGON_CLAW
	; end
