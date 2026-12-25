; Here rather than with the other move effects because the Effect Commands bank
; is full.

PartingShotEffect:
; Lower the target's Attack and Sp. Atk, then switch out. The user stays in if
; neither stat was lowered (including when the move missed).
; Fairy Dust gets here too, since the Effect Commands bank has no room for a
; command of its own.
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FAIRY_DUST
	jr z, FairyDustEffect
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

FairyDustEffect:
; Poison, paralyze, freeze or put the target to sleep at random, then switch out.
; Statuses the target can't get are skipped. The user stays in if the target didn't
; get one (including when the move missed).
	ld a, 4
	call BattleRandomRange
	ld c, a
	ld b, 4
.try
	push bc
	ld hl, .CanStatusFunctions
	call .CallFunction
	pop bc
	jr z, .got_status
	call .NextStatus
	dec b
	jr nz, .try
	; none of them work, so this prints why
	jr .Inflict

.got_status
	; the status' own command handles a miss, but doesn't always tell about it
	ld a, [wAttackMissed]
	and a
	jr nz, .Inflict
	ld a, [wTypeModifier]
	and a
	jr z, .Inflict
	call .Inflict
	farjp BattleCommand_switchout

.NextStatus:
	ld a, c
	inc a
	and 3
	ld c, a
	ret

.Inflict:
	ld hl, .StatusFunctions
	ld a, c
	cp 3
	jr nz, .CallFunction
	; no move only freezes, so there's no command for it
	ld a, 1 << FRZ
	ld hl, CanFreezeTarget
	farjp StatusTargetVerbose

.CallFunction:
; Call entry c of the Effect Commands functions in hl, with b = 0.
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, BANK("Effect Commands")
	jmp FarCall_hl

.CanStatusFunctions:
; These return z if the target can get the status.
	dw CanPoisonTarget
	dw CanParalyzeTarget
	dw CanSleepTarget
	dw CanFreezeTarget

.StatusFunctions:
	dw BattleCommand_poison
	dw BattleCommand_paralyze
	dw BattleCommand_sleep
