	bst 300,  55,  50,  40,  40,  40,  75
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, NORMAL ; type
	db 255 ; catch rate
	db 60 ; base exp
	db CHESTO_BERRY, CHESTO_BERRY ; held items
	dn GENDER_F75, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for MINCCINO, CUTE_CHARM, TECHNICIAN, SKILL_LINK
	db GROWTH_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm THUNDERBOLT, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, RAIN_DANCE, CHARM, DIG_PHANTOM_FORCE_DIVE, CURSE, SUNNY_DAY, SAFEGUARD, SUBSTITUTE, PROTECT, ZAP_CANNON_LIGHT_OF_RUIN, DAZZLINGLEAM, CALM_MIND, THUNDER_WAVE_GLARE_STUN_SPORE
	; end
