	bst 400,  57,  82,  95,  55,  75,  36
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, ELECTRIC ; type
	db 120 ; catch rate
	db 140 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for CHARJABUG, STATIC, STATIC, STATIC
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 2 Def

	; tm/hm learnset
	tmhm THUNDER_WAVE, DIG, LIGHT_SCREEN, REST, PROTECT, ATTRACT, RAIN_DANCE, FACADE, ACROBATICS, VOLT_SWITCH, SUBSTITUTE, ENDURE, SLEEP_TALK, POISON_JAB, X_SCISSOR, THUNDERBOLT, WILD_CHARGE
	; end
