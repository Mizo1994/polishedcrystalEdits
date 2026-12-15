	bst 200,  38,  35,  40,  27,  25,  35
	;   bst   hp  atk  def  sat  sdf  spe

	db BUG, BUG ; type
	db 255 ; catch rate
	db 40 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_FASTEST ; gender ratio, step cycles to hatch

	abilities_for SCATTERBUG, SHIELD_DUST, COMPOUND_EYES, TINTED_LENS
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	ev_yield 1 Def

	; tm/hm learnset
	tmhm 
	; end
