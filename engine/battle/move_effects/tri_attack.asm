BattleCommand_tristatuschance:
	ld a, 3
	call BattleRandomRange
	call StackJumpTable

.Jumptable:
	dw BattleCommand_paralyzetarget ; paralyze
	dw BattleCommand_freezetarget ; freeze
	dw .burn_or_sleep ; burn (no defrosting), or sleep for Dire Claw

.burn_or_sleep
; Stomp's slot is Dire Claw for DireClawUsers: it puts to sleep instead of
; burning (paralysis, freeze or sleep, 10% each).
	farcall CheckDireClawSleep
	jmp c, SleepTarget
	jmp BurnTarget
