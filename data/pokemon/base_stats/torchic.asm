	bst 310,  45,  60,  40,  70,  50,  45
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 62 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F12_5, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for TORCHIC, BLAZE, BLAZE, SPEED_BOOST
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, DIG_PHANTOM_FORCE_DIVE, ROCK_SMASH, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, AERIAL_ACE, SUBSTITUTE, FACADE, FLAME_CHARGE_ESPER_WING, REST, ATTRACT, THIEF, WILL_O_WISP, SWORDS_DANCE, CUT, STRENGTH, COUNTER, DOUBLE_EDGE, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, CHARM
	; end
