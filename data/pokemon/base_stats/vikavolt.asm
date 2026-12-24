	bst 550,  97, 90,  90, 145,  75,  53
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, ELECTRIC ; type
	db 45 ; catch rate
	db 245 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for VIKAVOLT, LEVITATE, LEVITATE, UNNERVE
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 3 SAt

	; tm/hm learnset
	tmhm DIG_PHANTOM_FORCE_DIVE, LIGHT_SCREEN, REST, PROTECT, ATTRACT, RAIN_DANCE, FACADE, ACROBATICS, VOLT_SWITCH, SUBSTITUTE, ENDURE, SLEEP_TALK, POISON_JAB, X_SCISSOR, THUNDERBOLT, WILD_CHARGE, FLY, HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, THUNDER, AGILITY_ROCK_POLISH, ENERGY_BALL, FLASH_CANNON
	; end
