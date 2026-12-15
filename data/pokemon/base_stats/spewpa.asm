	bst 213,  45,  22,  60,  27,  30,  29
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 120 ; catch rate
	db 75 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SPEWPA, SHED_SKIN, SHED_SKIN, TINTED_LENS
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 2 Def

	; tm/hm learnset
	tmhm 
	; end
