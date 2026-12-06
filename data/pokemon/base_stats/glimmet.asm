	bst 350,  48,  35,  42, 105,  60,  60
	;   bst   hp  atk  def  sat  sdf  spe

	db ROCK, POISON ; type
	db 70 ; catch rate
	db 85 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for GLIMMET, STURDY, STURDY, CORROSION
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	ev_yield 1 SAtk

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RAIN_DANCE, RETURN, DOUBLE_TEAM, REFLECT, LIGHT_SCREEN, SAFEGUARD, SANDSTORM, ROCK_SLIDE, SLUDGE_BOMB, FACADE, REST, ATTRACT, ENDURE, SLEEP_TALK, SWAGGER, SUBSTITUTE, CURSE, EARTHQUAKE, ROCK_SMASH, SWIFT, STONE_EDGE, GIGA_IMPACT, HYPER_BEAM, DAZZLINGLEAM
	; end
