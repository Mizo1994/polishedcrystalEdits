	bst 348,  50,  75,  70,  35,  70,  48
	;   bst   hp  atk  def  sat  sdf  spe

	db DARK, FIGHTING ; type
	db 180 ; catch rate
	db 70 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SCRAGGY, SHED_SKIN, MOXIE, INTIMIDATE
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_DRAGON ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm DARK_PULSE, STONE_EDGE, SLUDGE_BOMB, DRAGON_PULSE, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, ROCK_SMASH, ICE_PUNCH, FIRE_PUNCH, THUNDERPUNCH, RAIN_DANCE, DIG, CURSE, SUNNY_DAY, SUBSTITUTE, PROTECT, BULK_UP, DRAGON_CLAW
	; end
