; This is here rather than in curse.asm because the Effect Commands bank is full.

PutCurseOnOpponentSide:
; Curse used by a Ghost-type: cuts the user's HP, then hurts whichever Pokemon
; is out on the opponent's side at the end of each of CURSE_TURNS turns (see
; HandleCurse). Fails if that side is already cursed.
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemySideStatus
	jr z, .got_side
	ld hl, wPlayerSideStatus
.got_side
	ld a, [hl]
	and SIDE_CURSE
	jr nz, .failed
	ld a, [hl]
	or CURSE_TURNS
	ld [hl], a

	ld a, 1
	ld [wBattleAnimParam], a
	farcall AnimateCurrentMove
	call GetHalfMaxHP
	farcall SubtractHPFromUser_NotDamage
	call UpdateUserInParty

	; the text names the opponent's side
	call SwitchTurn
	farcall GetTurnAndPlacePrefix
	call SwitchTurn
	ld hl, PutACurseText
	jmp StdBattleTextbox

.failed
	farjp AnimateAndPrintFailedMove
