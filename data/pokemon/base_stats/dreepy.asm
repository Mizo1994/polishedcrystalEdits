	bst 270,  28,  60,  30,  40,  30,  82
	;   bst   hp  atk  def  sat  sdf  spe

	db DRAGON, GHOST ; type
	db 45 ; catch rate
	db 54 ; base exp
	db NO_ITEM, NO_ITEM ; held items
	dn GENDER_F50, HATCH_MEDIUM_SLOW ; gender ratio, step cycles to hatch

	abilities_for DREEPY, CLEAR_BODY, INFILTRATOR, CURSED_BODY
	db GROWTH_SLOW ; growth rate
	dn EGG_INDETERMINATE, EGG_DRAGON ; egg groups

	ev_yield 1 Spe

	; tm/hm learnset
	tmhm SUCKER_PUNCH, DOUBLE_TEAM, ENDURE, REST, ATTRACT, RETURN, TOXIC, HEADBUTT, PROTECT, SUBSTITUTE, THUNDER_WAVE_GLARE_STUN_SPORE
	; end
