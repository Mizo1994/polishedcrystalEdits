	bst 460,  60, 130,  80,  60,  60,  70
	;   bst   hp  atk  def  sat  sdf  spe

	db GRASS, FIGHTING ; type
	db 90 ; catch rate
	db 165 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for BRELOOM, EFFECT_SPORE, POISON_HEAL, TECHNICIAN
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FAIRY, EGG_PLANT ; egg groups

	ev_yield 2 Atk

	; tm/hm learnset
	tmhm STONE_EDGE, SLUDGE_BOMB, ENERGY_BALL, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, STRENGTH, CUT, THUNDERPUNCH_THUNDER_FANG, CURSE, SUNNY_DAY, SAFEGUARD, SUBSTITUTE, PROTECT, HYPER_BEAM, GIGA_IMPACT, SOLAR_BEAM, BULK_UP, VENOSHOCK, GIGA_DRAIN, SEED_BOMB
	; end
