	bst 319,  50,  47,  50,  57,  50,  65
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, ELECTRIC ; type
	db 190 ; catch rate
	db 64 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for JOLTIK, COMPOUND_EYES, UNNERVE, SWARM
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm SUCKER_PUNCH, X_SCISSOR, ENERGY_BALL, THUNDERBOLT, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, CUT, CHARM, RAIN_DANCE, CURSE, SUBSTITUTE, PROTECT, LIGHT_SCREEN, REFLECT, ZAP_CANNON_LIGHT_OF_RUIN, THUNDER_WAVE_GLARE_STUN_SPORE
	; end
