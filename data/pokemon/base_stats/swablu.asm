	bst 310,  45,  40,  60,  40,  75,  50
	;   bst   hp  atk  def  sat  sdf  spe

	db NORMAL, FLYING ; type
	db 255 ; catch rate
	db 74 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SWABLU, NATURAL_CURE, NATURAL_CURE, CLOUD_NINE
	db GROWTH_FAST ; growth rate
	dn EGG_FLYING, EGG_DRAGON ; egg groups

	ev_yield 1 SDf

	; tm/hm learnset
	tmhm DRAGON_PULSE_POLLEN_PUFF, ICE_BEAM, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, ROCK_SMASH, RAIN_DANCE, ROOST, FLY, CHARM, CURSE, SUNNY_DAY, STEEL_WING_PSYSHIELD_BASH, SAFEGUARD, SUBSTITUTE, PROTECT, SOLAR_BEAM, ZAP_CANNON_LIGHT_OF_RUIN, DAZZLINGLEAM
	; end
