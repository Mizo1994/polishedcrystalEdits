BattleCommand_clearhazards:
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVarAddr
	bit SUBSTATUS_LEECH_SEED, [hl]
	jr z, .not_leeched
	res SUBSTATUS_LEECH_SEED, [hl]
	ld hl, ShedLeechSeedText
	call StdBattleTextbox
.not_leeched
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerHazards
	ld de, wPlayerWrapCount
	jr z, .got_screens_wrap
	ld hl, wEnemyHazards
	ld de, wEnemyWrapCount
.got_screens_wrap
	push de
	push hl
	farcall ClearStealthRock
	farcall ClearMyceliumTrap
	pop hl
	ld a, [hl]
	and HAZARDS_SPIKES
	jr z, .no_spikes
	cpl
	and [hl]
	ld [hl], a
	push hl
	ld hl, BlewSpikesText
	call StdBattleTextbox
	pop hl
.no_spikes
	ld a, [hl]
	and HAZARDS_TOXIC_SPIKES
	jr z, .no_toxic_spikes
	cpl
	and [hl]
	ld [hl], a
	push hl
	ld hl, BlewToxicSpikesText
	call StdBattleTextbox
	pop hl
.no_toxic_spikes
	ld a, [hl]
	and HAZARDS_STICKY_WEB
	jr z, .no_sticky_web
	xor [hl] ; leaves Dragon Cheer up
	ld [hl], a
	ld hl, BlewStickyWebText
	call StdBattleTextbox
.no_sticky_web
	pop de
	ld a, [de]
	and a
	ret z
	xor a
	ld [de], a
	; breaking out of Shackle Shot's chains also ends their hold
	dec de
	dec de
	assert wPlayerWrapCount - 2 == wPlayerTrappingMove
	assert wEnemyWrapCount - 2 == wEnemyTrappingMove
	ld a, [de]
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .released
	ld a, BATTLE_VARS_SUBSTATUS2_OPP
	call GetBattleVarAddr
	res SUBSTATUS_CANT_RUN, [hl]
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_SHACKLED, [hl]
.released
	ld hl, ReleasedByText
	jmp StdBattleTextbox
