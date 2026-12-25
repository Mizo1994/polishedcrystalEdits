BattleCommand_defog:
	farjp _BattleCommand_defog

BattleCommand_clearhazards:
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVarAddr
	bit SUBSTATUS_LEECH_SEED, [hl]
	jr z, .not_leeched
	res SUBSTATUS_LEECH_SEED, [hl]
	ld hl, ShedLeechSeedText
	call StdBattleTextbox
.not_leeched
	farcall ClearUserHazards
	ldh a, [hBattleTurn]
	and a
	ld de, wPlayerWrapCount
	jr z, .got_wrap
	ld de, wEnemyWrapCount
.got_wrap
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
