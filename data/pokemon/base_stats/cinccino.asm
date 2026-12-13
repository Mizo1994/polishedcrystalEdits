	bst 470,  75,  95,  60,  65,  60, 115
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, NORMAL ; type
	db 60 ; catch rate
	db 165 ; base exp
	db CHESTO_BERRY, CHESTO_BERRY ; held items
	dn GENDER_F75, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for CINCCINO, CUTE_CHARM, TECHNICIAN, SKILL_LINK
	db GROWTH_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	ev_yield 2 Spe

	; tm/hm learnset
	tmhm THUNDERBOLT, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, RAIN_DANCE, CHARM, DIG_PHANTOM_FORCE_DIVE, CURSE, SUNNY_DAY, SAFEGUARD, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, LIGHT_SCREEN, REFLECT, THUNDER, ZAP_CANNON, DAZZLINGLEAM, CALM_MIND, SHOCKWAVE
	; end
