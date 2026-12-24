	bst 472,  70,  77,  60,  97,  60, 108
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, ELECTRIC ; type
	db 75 ; catch rate
	db 165 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for GALVANTULA, COMPOUND_EYES, UNNERVE, SWARM
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm SUCKER_PUNCH, X_SCISSOR, ENERGY_BALL, THUNDERBOLT, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, CUT, CHARM, RAIN_DANCE, CURSE, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, LIGHT_SCREEN, REFLECT, THUNDER, ZAP_CANNON_LIGHT_OF_RUIN, THUNDER_WAVE_GLARE_STUN_SPORE
	; end
