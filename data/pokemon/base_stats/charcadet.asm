	bst 255,  40,  50,  40,  50,  40,  35
	;   bst   hp  atk  def  sat  sdf  spe

	db FIRE, FIRE ; type
	db 90 ; catch rate
	db 51 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_SLOW ; gender ratio, step cycles to hatch

	abilities_for CHARCADET, FLASH_FIRE, FLASH_FIRE, FLAME_BODY
	db GROWTH_SLOW ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, SUBSTITUTE, FACADE, FLAME_CHARGE_ESPER_WING, REST, ATTRACT, WILL_O_WISP, ENDURE, FIRE_PUNCH_FIRE_FANG, HEADBUTT, SEISMIC_TOSS_NIGHT_SHADE, SLEEP_TALK, SWAGGER
	; end
