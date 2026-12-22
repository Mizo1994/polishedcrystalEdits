; Pokemon that use the Let's Go partner moves. Each one shares a slot with a move
; that nothing in these lists learns (see PartnerMoves in
; engine/battle/move_variants.asm). Eevee learns all eight of its moves, so every
; evolution is listed for all of them and keeps whichever ones it evolved with.

PikachuPartnerMoveUsers:
	dp PIKACHU
	dp RAICHU
	dp RAICHU, ALOLAN_FORM
	dw 0

EeveePartnerMoveUsers:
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
