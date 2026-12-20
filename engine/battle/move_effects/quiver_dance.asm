BattleCommand_quiverdance:
; Quiver Dance raises Sp.Atk, Sp.Def and Speed. Its slot is Victory Dance for
; VictoryDanceUsers, which raises Attack, Defense and Speed instead.
	farcall CheckUserIsVictoryDanceUser
	lb bc, SP_ATTACK, SP_DEFENSE
	jr nc, .got_stats_to_raise
	lb bc, ATTACK, DEFENSE
.got_stats_to_raise
	push bc
	call ForceRaiseStat
	pop bc
	ld b, c
	call ForceRaiseStat
	ld b, SPEED
	jmp ForceRaiseStat
