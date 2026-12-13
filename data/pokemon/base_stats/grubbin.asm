	bst 300,  47,  62,  45,  55,  45,  46
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 255 ; catch rate
	db 60 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for GRUBBIN, SWARM, SWARM, RATTLED
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Atk

	; tm/hm learnset
	tmhm SHOCKWAVE, DIG_PHANTOM_FORCE_DIVE, LIGHT_SCREEN, REST, PROTECT, ATTRACT, RAIN_DANCE, FACADE, ACROBATICS, VOLT_SWITCH, SUBSTITUTE, ENDURE, SLEEP_TALK, POISON_JAB, X_SCISSOR, THUNDERBOLT, WILD_CHARGE
	; end
