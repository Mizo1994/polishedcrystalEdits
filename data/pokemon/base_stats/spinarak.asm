if DEF(FAITHFUL)
	bst 250,  40,  60,  40,  40,  40,  30
	;   bst   hp  atk  def  sat  sdf  spe
else
	bst 285,  40,  70,  40,  45,  40,  50
	;   bst   hp  atk  def  sat  sdf  spe
endc

	db BUG, POISON ; type
	db 255 ; catch rate
	db 54 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SPINARAK, SWARM, INSOMNIA, SNIPER
	db GROWTH_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm CURSE, TOXIC, VENOSHOCK, HIDDEN_POWER, SUNNY_DAY, HONE_CLAWS, PROTECT, GIGA_DRAIN_PARABOLIC_CHARGE, SOLAR_BEAM, RETURN, DIG_PHANTOM_FORCE_DIVE, PSYCHIC, DOUBLE_TEAM, SLUDGE_BOMB, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, LEECH_LIFE_HORN_LEECH_BITTER_BLADE, X_SCISSOR, DARK_PULSE, POISON_JAB, AGILITY_ROCK_POLISH, BATON_PASS, BODY_SLAM, DOUBLE_EDGE, ENDURE, SLEEP_TALK, SUCKER_PUNCH, SWAGGER
	; end
