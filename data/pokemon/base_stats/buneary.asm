	bst 350,  55,  66,  44,  44,  56,  85
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, NORMAL ; type
	db 190 ; catch rate
	db 84 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for BUNEARY, RUN_AWAY, RATTLED, LIMBER
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_HUMANSHAPE ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm THUNDERBOLT, ICE_BEAM, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, ROCK_SMASH, CUT, ICE_PUNCH_ICE_FANG, FIRE_PUNCH_FIRE_FANG, THUNDERPUNCH_THUNDER_FANG, RAIN_DANCE, CHARM, DIG_PHANTOM_FORCE_DIVE, CURSE, SUNNY_DAY, SUBSTITUTE, PROTECT, SOLAR_BEAM, ZAP_CANNON, SHADOW_BALL
	; end
