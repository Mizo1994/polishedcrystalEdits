; Pokemon that use the Let's Go partner moves. Each one shares a slot with a move
; that nothing in these lists learns (see PartnerMoves in
; engine/battle/move_variants.asm). Eevee learns all eight of its moves, so every
; evolution is listed for all of them and keeps whichever ones it evolved with.

; Each cosplay Pikachu also has one of Eevee's moves as its signature move. The
; lists match the first entry found, so Freezy Frost, which shares Flash Cannon's
; slot with Splishy Splash, has to come before it in every table.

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
	dw 0
ENDM

BaddyBadUsers:
	dp PIKACHU, PIKACHU_ROCK_STAR_FORM
	eevee_partner_move_users

FreezyFrostUsers:
	dp PIKACHU, PIKACHU_BELLE_FORM
	eevee_partner_move_users

GlitzyGlowUsers:
	dp PIKACHU, PIKACHU_PHD_FORM
	eevee_partner_move_users

SparklySwirlUsers:
	dp PIKACHU, PIKACHU_POP_STAR_FORM
	; fallthrough

EeveePartnerMoveUsers:
	eevee_partner_move_users
