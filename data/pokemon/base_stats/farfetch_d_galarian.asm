	bst 377,  52,  95,  55,  58,  62,  55
	;   bst   hp  atk  def  sat  sdf  spe

	db FIGHTING, FIGHTING ; type
	db 45 ; catch rate
	db 94 ; base exp
	db NO_ITEM, LEEK ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for FARFETCH_D_GALARIAN, STEADFAST, SHARPNESS, SCRAPPY
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_GROUND ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, SOLAR_BEAM, PROTECT, RETURN, ROCK_SMASH, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, STEEL_WING_PSYSHIELD_BASH, POISON_JAB, SWORDS_DANCE, CUT, BODY_SLAM, COUNTER, DOUBLE_EDGE, ENDURE, HEADBUTT, KNOCK_OFF, SLEEP_TALK, SWAGGER, CHARM
	; end
