GrudgeEffect:
; Shell Smash's slot used as Grudge: cuts a third of the user's max HP, then takes
; PP from the last move of whichever Pokemon is out on the opponent's side at the
; end of each of GRUDGE_TURNS turns (see HandleGrudge). Like a Ghost-type's Curse,
; it fails against a hidden target or a substitute, or if it's already in effect.
	farcall CheckHiddenOpponent
	jr nz, .failed
	farcall CheckSubstituteOpp
	jr nz, .failed
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyWishCount
	jr z, .got_side
	ld hl, wPlayerWishCount
.got_side
	ld a, [hl]
	and WISH_GRUDGE
	jr nz, .failed
	ld a, [hl]
	or GRUDGE_TURNS * WISH_GRUDGE_TURN
	ld [hl], a

	farcall AnimateCurrentMove
	call GetThirdMaxHP
	farcall SubtractHPFromUser_NotDamage
	call UpdateUserInParty

	; the text names the opponent's side
	call SwitchTurn
	farcall GetTurnAndPlacePrefix
	call SwitchTurn
	ld hl, PutAGrudgeText
	jmp StdBattleTextbox

.failed
	farjp AnimateAndPrintFailedMove

HandleGrudge:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
; Like Curse, it's on the side: it ticks down no matter which Pokemon is out.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerWishCount
	jr z, .got_side
	ld hl, wEnemyWishCount
.got_side
	ld a, [hl]
	and WISH_GRUDGE
	ret z
	ld a, [hl]
	sub WISH_GRUDGE_TURN
	ld [hl], a
	and WISH_GRUDGE
	push af
	call HasUserFainted
	call nz, .take_pp
	pop af
	ret nz
	farcall GetTurnAndPlacePrefix
	ld hl, BattleText_GrudgeEnded
	jmp StdBattleTextbox

.take_pp
; Takes 2 or 3 PP from the last move of the Pokemon whose turn it is.
	call SwitchTurn
	call .get_last_move
	call FindTargetMovePP
	call SwitchTurn
	ret nc

	xor a
	ld [wNumHits], a
	ld de, ANIM_UNDER_GRUDGE
	farcall PlayBattleAnimDE_OnlyIfVisible

	call BattleRandom
	and 1
	add GRUDGE_MIN_PP_DROP
	ld e, a
	call SwitchTurn
	call .get_last_move
	call TakeTargetMovePP
	jmp SwitchTurn

.get_last_move
; Unlike the last counter move, this isn't lost when the other side switches.
	ld a, BATTLE_VARS_LAST_MOVE_OPP
	jmp GetBattleVar
