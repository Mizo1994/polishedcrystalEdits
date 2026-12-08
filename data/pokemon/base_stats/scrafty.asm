	bst 488,  65,  90, 115,  45, 115,  58
	;   bst   hp  atk  def  sat  sdf  spe

	db DARK, FIGHTING ; type
	db 90 ; catch rate
	db 171 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SCRAFTY, SHED_SKIN, MOXIE, INTIMIDATE
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_DRAGON ; egg groups

	ev_yield 1 Def, 1 SDf

	; tm/hm learnset
	tmhm DARK_PULSE, STONE_EDGE, SLUDGE_BOMB, DRAGON_PULSE, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, ROCK_SMASH, ICE_PUNCH, FIRE_PUNCH, THUNDERPUNCH, RAIN_DANCE, DIG, CURSE, SUNNY_DAY, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, BULK_UP, DRAGON_CLAW
	; end
