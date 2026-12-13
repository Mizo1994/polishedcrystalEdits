	bst 360,  55,  85,  55,  50,  55,  60
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, FIRE ; type
	db 45 ; catch rate
	db 53 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for LARVESTA, SWARM, FLAME_BODY, BLAZE
	db GROWTH_SLOW ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm CALM_MIND, TOXIC, HIDDEN_POWER, SUNNY_DAY, LIGHT_SCREEN, PROTECT, SAFEGUARD, SOLAR_BEAM, RETURN, LEECH_LIFE_HORN_LEECH_BITTER_BLADE, PSYCHIC, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, FACADE, FLAME_CHARGE_ESPER_WING, REST, WILL_O_WISP, ACROBATICS, SWAGGER, SLEEP_TALK, U_TURN, SUBSTITUTE, WILD_CHARGE, GIGA_DRAIN, ZEN_HEADBUTT
	; end
