; Pokemon that use the Let's Go partner moves. Each one shares a slot with a move
; that nothing in these lists learns (see PartnerMoves in
; engine/battle/move_variants.asm). Eevee learns all nine of its moves, so every
; evolution is listed for all of them and keeps whichever ones it evolved with.

; Most Pikachu variants also learn one of Eevee's moves. Pikachu Belle's Freezy
; Frost uses Power Gem's slot, since Flash Cannon's slot, which Eevee uses for it,
; is Splishy Splash for every Pikachu. Flying and Surfing Pikachu can evolve, so
; Raichu keeps their moves.

PikachuPartnerMoveUsers:
	dp PIKACHU
	dp RAICHU
	dp RAICHU, ALOLAN_FORM
	dw 0

MACRO eevee_partner_move_users
	dp EEVEE
	dp VAPOREON
	dp JOLTEON
	dp FLAREON
	dp ESPEON
	dp UMBREON
	dp LEAFEON
	dp GLACEON
	dp SYLVEON
	dp DRACONEON
	dw 0
ENDM

BouncyBubbleUsers:
	dp PIKACHU, PIKACHU_SURF_FORM
	dp RAICHU
	dp RAICHU, ALOLAN_FORM
	eevee_partner_move_users

BuzzyBuzzUsers:
	dp PIKACHU, PIKACHU_FLY_FORM
	dp RAICHU
	dp RAICHU, ALOLAN_FORM
	eevee_partner_move_users

BaddyBadUsers:
	dp PIKACHU, PIKACHU_ROCK_STAR_FORM
	eevee_partner_move_users

BelleFreezyFrostUsers:
	dp PIKACHU, PIKACHU_BELLE_FORM
	dw 0

GlitzyGlowUsers:
	dp PIKACHU, PIKACHU_PHD_FORM
	eevee_partner_move_users

SparklySwirlUsers:
	dp PIKACHU, PIKACHU_POP_STAR_FORM
	; fallthrough

EeveePartnerMoveUsers:
	eevee_partner_move_users
