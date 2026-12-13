	bst 290,  45, 100,  45,  45,  45,  10
	;   bst   hp  atk  def  sat  sdf  spe

	db GROUND, GROUND ; type
	db 255 ; catch rate
	db 58 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_FAST ; gender ratio, step cycles to hatch

	abilities_for TRAPINCH, HYPER_CUTTER, ARENA_TRAP, SHEER_FORCE
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_BUG, EGG_DRAGON ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, GIGA_DRAIN, BULLDOZE, SOLAR_BEAM, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SANDSTORM, SUBSTITUTE, FACADE, REST, ATTRACT, THIEF, ROCK_SLIDE, X_SCISSOR, STRENGTH, BODY_SLAM, DOUBLE_EDGE, EARTH_POWER, ENDURE, SLEEP_TALK, SWAGGER
	; end
