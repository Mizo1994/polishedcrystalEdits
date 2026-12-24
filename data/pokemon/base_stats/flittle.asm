	bst 255,  30,  35,  30,  55,  30,  75
	;   bst   hp  atk  def  sat  sdf  spe

	db PSYCHIC, PSYCHIC ; type
	db 120 ; catch rate
	db 51 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for FLITTLE, ANTICIPATION, FRISK, SPEED_BOOST
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, SUNNY_DAY, LIGHT_SCREEN, PROTECT, RAIN_DANCE, REFLECT, SUBSTITUTE, DAZZLINGLEAM, ROOST, ZAP_CANNON_LIGHT_OF_RUIN, ROCK_SMASH, SANDSTORM, CALM_MIND, CHARM
	; end
