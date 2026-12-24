	bst 476,  75,  70,  70,  98,  70,  93
	;   bst   hp  atk  def  sat  sdf  spe

	db ELECTRIC, FLYING ; type
	db 45 ; catch rate
	db 167 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F75, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for ORICORIO_POM_POM, OWN_TEMPO, TANGLED_FEET, SERENE_GRACE ; stand-ins for Dancer
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 2 SAt

	; tm/hm learnset
	tmhm CALM_MIND, TOXIC, HIDDEN_POWER, PROTECT, SAFEGUARD, RETURN, DOUBLE_TEAM, AERIAL_ACE, SUBSTITUTE, FACADE, REST, ATTRACT, STEEL_WING_PSYSHIELD_BASH, ROOST, ACROBATICS, U_TURN, SWORDS_DANCE, FLY, AGILITY_ROCK_POLISH, BATON_PASS, CHARM, ENDURE, ICY_WIND, SLEEP_TALK, SWAGGER
	; end
