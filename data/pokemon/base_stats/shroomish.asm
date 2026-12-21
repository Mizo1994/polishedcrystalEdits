	bst 295,  60,  40,  60,  40,  60,  35
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, GRASS ; type
	db 255 ; catch rate
	db 65 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SHROOMISH, EFFECT_SPORE, POISON_HEAL, QUICK_FEET
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FAIRY, EGG_PLANT ; egg groups

	ev_yield 1 HP

	; tm/hm learnset
	tmhm SLUDGE_BOMB, ENERGY_BALL, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, CUT, CURSE, SUNNY_DAY, SAFEGUARD, SUBSTITUTE, PROTECT, SOLAR_BEAM, VENOSHOCK, GIGA_DRAIN_PARABOLIC_CHARGE, SEED_BOMB
	; end
