	bst 382,  62,  73,  55,  56,  52,  84
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FLYING ; type
	db 120 ; catch rate
	db 134 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for FLETCHINDER, FLAME_BODY, FLAME_BODY, KEEN_EYE
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_FLYING ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, DOUBLE_TEAM, SWIFT, AERIAL_ACE, SUBSTITUTE, FACADE, FLAME_CHARGE_ESPER_WING, REST, ATTRACT, THIEF, STEEL_WING_PSYSHIELD_BASH, ROOST, ACROBATICS, U_TURN, FLY, ENDURE, SLEEP_TALK, SWAGGER, HEADBUTT, DOUBLE_EDGE, FLAMETHROWER, FIRE_BLAST, WILL_O_WISP
	; end
