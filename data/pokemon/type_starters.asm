; The starters offered by the three Poke Balls on the big table in Elm's Lab,
; NUM_TYPE_STARTER_CHOICES per ball, in the order of the STARTERS_* constants.
; utils/gen_extra_starters.py leaves these out of the extra ball's pool.
; This must directly follow ExtraStarterMons, since both share one index.

TypeStarterMons:
	; STARTERS_FIRE
	dp CHARMANDER, PLAIN_FORM
	dp CYNDAQUIL, PLAIN_FORM
	dp TORCHIC, PLAIN_FORM
	dp FENNEKIN, PLAIN_FORM
	dp LITTEN, PLAIN_FORM
	dp FUECOCO, PLAIN_FORM
	; STARTERS_WATER
	dp SQUIRTLE, PLAIN_FORM
	dp TOTODILE, PLAIN_FORM
	dp MUDKIP, PLAIN_FORM
	dp OSHAWOTT, PLAIN_FORM
	dp FROAKIE, PLAIN_FORM
	dp POPPLIO, PLAIN_FORM
	; STARTERS_GRASS
	dp BULBASAUR, PLAIN_FORM
	dp CHIKORITA, PLAIN_FORM
	dp TREECKO, PLAIN_FORM
	dp ROWLET, PLAIN_FORM
	dp GROOKEY, PLAIN_FORM
	dp SPRIGATITO, PLAIN_FORM
.End:
	assert TypeStarterMons == ExtraStarterMons.End
	assert TypeStarterMons.End - TypeStarterMons == 2 * NUM_TYPE_STARTER_CHOICES * NUM_STARTER_TYPES

; Also offered by the fire ball, but never used by the rival or Lyra.
BonusFireStarterMon:
	dp FENNEKIN, PALDEAN_FORM
.End:
	; menu items are index + 1, and -1 ends the list
	assert (BonusFireStarterMon.End - ExtraStarterMons) / 2 < 255
