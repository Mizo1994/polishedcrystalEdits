	bst 481,  95,  60,  60, 101,  60, 105
	;   bst   hp  atk  def  sat  sdf  spe

	db PSYCHIC, PSYCHIC ; type
	db 60 ; catch rate
	db 168 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for ESPATHRA, OPPORTUNIST, FRISK, SPEED_BOOST
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm FLASH_CANNON, DARK_PULSE, ENERGY_BALL, PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, SUNNY_DAY, LIGHT_SCREEN, PROTECT, RAIN_DANCE, REFLECT, SUBSTITUTE, DAZZLINGLEAM, ROOST, HYPER_BEAM, GIGA_IMPACT, ZAP_CANNON, ROCK_SMASH, FLY, SANDSTORM, CALM_MIND
	; end
