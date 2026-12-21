	bst 242,  40,  38,  35,  54,  35,  40
	;   bst   hp  atk  def  sat  sdf  spe

	db ELECTRIC, POISON ; type
	db 75 ; catch rate
	db 48 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_SLOW ; gender ratio, step cycles to hatch

	abilities_for TOXEL, RATTLED, STATIC, POISON_POINT
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	ev_yield 1 SAt

	; tm/hm learnset
	tmhm TOXIC, HIDDEN_POWER, PROTECT, RETURN, DOUBLE_TEAM, SUBSTITUTE, FACADE, REST, ATTRACT, CHARM, ENDURE, SLEEP_TALK, SWAGGER
	; end
