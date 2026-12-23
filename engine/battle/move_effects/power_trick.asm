; Here rather than with the other move effects because the Effect Commands bank
; is full.

PowerTrickEffect:
; Swap the user's Attack and Defense until it switches out. Stat changes stay
; where they are. Using it again swaps them back.
	call GetPowerTrickSide
	ld a, [hl]
	xor SIDE_POWER_TRICK
	ld [hl], a
	call SwapUserAttackDefense
	farcall AnimateCurrentMove
	ld hl, PowerTrickText
	jmp StdBattleTextbox

PowerTrickSwitchIn:
; A Pokemon was just sent out with its own stats. Power Trick only carries over
; to it through Baton Pass.
	call GetPowerTrickSide
	ld a, [wDeferredSwitch]
	bit SWITCH_BATON_PASS, a
	jr nz, .baton_pass
	res SIDE_POWER_TRICK_F, [hl]
	ret
.baton_pass
	bit SIDE_POWER_TRICK_F, [hl]
	ret z
	; fallthrough

SwapUserAttackDefense:
	ldh a, [hBattleTurn]
	and a
	ld hl, wBattleMonAttack
	jr z, SwapAttackDefense
	ld hl, wEnemyMonAttack
	; fallthrough

SwapAttackDefense:
; hl = the battle struct's Attack
	assert wBattleMonAttack + 2 == wBattleMonDefense
	assert wEnemyMonAttack + 2 == wEnemyMonDefense
	ld d, h
	ld e, l
	inc de
	inc de
	ld b, 2
.loop
	ld a, [de]
	ld c, [hl]
	ld [hli], a
	ld a, c
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	ret

ReapplyPlayerPowerTrick:
; The player's active Pokemon just had its stats reloaded from the party (it
; leveled up or evolved).
	ld a, [wPlayerSideStatus]
	and SIDE_POWER_TRICK
	ret z
	ld hl, wBattleMonAttack
	jr SwapAttackDefense

GetPowerTrickSide:
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSideStatus
	ret z
	ld hl, wEnemySideStatus
	ret
