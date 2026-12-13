	bst 360,  40,  55,  99,  40,  79,  47
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, POISON ; type
	db 120 ; catch rate
	db 126 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for WHIRLIPEDE, POISON_POINT, SWARM, SPEED_BOOST
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 2 Def

	; tm/hm learnset
	tmhm TOXIC, VENOSHOCK, HIDDEN_POWER, SUNNY_DAY, PROTECT, RAIN_DANCE, RETURN, DIG, DOUBLE_TEAM, SLUDGE_BOMB, SUBSTITUTE, FACADE, REST, ATTRACT, ROCK_SLIDE, LEECH_LIFE, X_SCISSOR, POISON_JAB, GYRO_BALL, AGILITY, BATON_PASS, DEFENSE_CURL, DOUBLE_EDGE, ENDURE, ROLLOUT, SLEEP_TALK, SWAGGER
	; end
