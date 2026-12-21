	bst 309,  43,  70,  48,  50,  60,  38
	;   bst   hp  atk  def  sat  sdf  spe

	db GHOST, GRASS ; type
	db 120 ; catch rate
	db 62 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for PHANTUMP, NATURAL_CURE, FRISK, HARVEST
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_INDETERMINATE ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm SUCKER_PUNCH, DARK_PULSE, ENERGY_BALL, PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, STRENGTH, ROCK_SMASH, CUT, DIG_PHANTOM_FORCE_DIVE, CURSE, SUNNY_DAY, BULLDOZE, WILL_O_WISP, SAFEGUARD, SUBSTITUTE, PROTECT, SOLAR_BEAM, GIGA_DRAIN_PARABOLIC_CHARGE, SHADOW_BALL
	; end
