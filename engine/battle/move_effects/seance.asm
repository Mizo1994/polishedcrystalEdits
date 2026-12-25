SeanceEffect:
; Dazzle's slot used as Séance: ghosts drain HP from whichever Pokemon is out on the
; opponent's side at the end of each of SEANCE_TURNS turns (see HandleSeance). It
; fails against a substitute, or if that side is already haunted.
	ld a, [wAttackMissed]
	and a
	jr nz, .evaded
	farcall CheckHiddenOpponent
	jr nz, .evaded
	farcall CheckSubstituteOpp
	jr nz, .failed
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemySeanceCount
	jr z, .got_side
	ld hl, wPlayerSeanceCount
.got_side
	ld a, [hl]
	and SIDE_SEANCE
	jr nz, .failed
	ld a, [hl]
	or SEANCE_TURNS
	ld [hl], a
	farcall AnimateCurrentMove

	; the text names the opponent's side
	call SwitchTurn
	farcall GetTurnAndPlacePrefix
	call SwitchTurn
	ld hl, StartedSeanceText
	jmp StdBattleTextbox

.evaded
	farcall AnimateFailedMove
	ld hl, EvadedText
	jmp StdBattleTextbox

.failed
	farjp AnimateAndPrintFailedMove
