	bst 474,  85, 110,  76,  65,  82,  56
	;   bst   hp  atk  def  sat  sdf  spe

	db GHOST, GRASS ; type
	db 60 ; catch rate
	db 166 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for TREVENANT, NATURAL_CURE, FRISK, HARVEST
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_INDETERMINATE ; egg groups

	ev_yield 2 Atk

	; tm/hm learnset
	tmhm SUCKER_PUNCH, DARK_PULSE, X_SCISSOR, ENERGY_BALL, PSYCHIC, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, STRENGTH, ROCK_SMASH, CUT, DIG, CURSE, SUNNY_DAY, BULLDOZE, WILL_O_WISP, SAFEGUARD, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, GIGA_DRAIN, SHADOW_BALL, EARTHQUAKE, CALM_MIND
	; end
