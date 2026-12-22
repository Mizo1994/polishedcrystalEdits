; Here rather than with the other move effects because the Effect Commands bank
; is full.

PartingShotEffect:
; Lower the target's Attack and Sp. Atk, then switch out. The user stays in if
; neither stat was lowered (including when the move missed).
	ld b, ATTACK
	call .LowerStat
	push af
	ld b, SP_ATTACK
	call .LowerStat
	pop bc
	jr z, .switch
	ld a, b
	and a
	ret nz
.switch
	farjp BattleCommand_switchout

.LowerStat:
; Lower the target's stat b by 1 stage. Returns a = 0 and z if it worked.
	ld a, STAT_TARGET | STAT_LOWER | STAT_CANMISS
	farcall FarChangeStat
	ld a, [wFailedMessage]
	and a
	ret
