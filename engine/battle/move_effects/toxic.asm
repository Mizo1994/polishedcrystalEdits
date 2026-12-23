BattleCommand_toxic:
	ld a, 1 << PSN | 1 << TOX
	call _BattleCommand_poison
	ret nz
	farjp ResetOpponentToxicCount
