	bst 278,  45,  50,  43,  40,  38,  62
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, FLYING ; type
	db 255 ; catch rate
	db 56 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for FLETCHLING, BIG_PECKS, BIG_PECKS, GALE_WINGS
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, FLAME_CHARGE_ESPER_WING, REST, ATTRACT, THIEF, STEEL_WING_PSYSHIELD_BASH, ROOST, ACROBATICS, U_TURN, FLY, ENDURE, SLEEP_TALK, SWAGGER, HEADBUTT, DOUBLE_EDGE, CHARM
	; end
