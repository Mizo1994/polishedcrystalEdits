BattleCommand_curse:
	call CheckIfUserIsGhostType
	jr z, .ghost

	ld b, SPEED
	call ForceLowerStat
	ld b, ATTACK
	call ForceRaiseStat
	ld b, DEFENSE
	jmp ForceRaiseStat

.ghost
	; Cut HP in half and put a curse on the opponent's side.
	call CheckHiddenOpponent
	call z, CheckSubstituteOpp
	jmp nz, AnimateAndPrintFailedMove
	farjp PutCurseOnOpponentSide
