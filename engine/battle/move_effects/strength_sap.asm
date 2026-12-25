; Here rather than with the other move effects because the Effect Commands bank
; is full.

StrengthSapEffect:
; Heal the user by the target's current Attack, then lower that Attack by 1 stage.
; It fails if the Attack can't go any lower, but works through abilities that only
; protect the stat.
	ld a, [wAttackMissed]
	and a
	jr nz, .lower_attack ; prints why it failed
	farcall CheckSubstituteOpp
	jr nz, .lower_attack ; same

	ldh a, [hBattleTurn]
	and a
	ld a, [wEnemyAtkLevel]
	jr z, .got_level
	ld a, [wPlayerAtkLevel]
.got_level
	cp 1 ; no-optimize a == 1 (preserve value)
	jr z, .lower_attack ; same

	; Get the target's Attack with its stat changes, before lowering it
	ld b, a
	xor a
	ldh [hMultiplicand + 0], a
	ld hl, wBattleMonAttack
	call GetOpponentMonAttr
	ld a, [hli]
	ldh [hMultiplicand + 1], a
	ld a, [hl]
	ldh [hMultiplicand + 2], a
	farcall FarDoStatChangeMod
	ld a, b
	call MultiplyAndDivide
	ldh a, [hQuotient + 1]
	ld b, a
	ldh a, [hQuotient + 2]
	ld c, a
	push bc
	call .lower_attack
	pop bc

	; draintarget heals half of the damage dealt, and handles Big Root and
	; Liquid Ooze
	sla c
	rl b
	ld hl, wCurDamage
	ld a, b
	ld [hli], a
	ld [hl], c
	farcall BattleCommand_draintarget
	xor a
	ld hl, wCurDamage
	ld [hli], a
	ld [hl], a
	ret

.lower_attack
	ld b, ATTACK
	ld a, STAT_TARGET | STAT_LOWER | STAT_CANMISS
	farjp FarChangeStat
