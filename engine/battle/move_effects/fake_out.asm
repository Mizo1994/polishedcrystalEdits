BattleCommand_fakeout:
; Fake Out only works on the user's first turn since entering battle.
; TurnsTaken is reset to 0 on switch-in and goes up by 1 at the start of
; every turn, so it is 1 during that first turn.
	ldh a, [hBattleTurn]
	and a
	ld a, [wPlayerTurnsTaken]
	jr z, .got_turns
	ld a, [wEnemyTurnsTaken]
.got_turns
	cp 2
	ret c

	call AnimateFailedMove
	call TryPrintButItFailed
	jmp EndMoveEffect
