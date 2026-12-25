; Effects of a few moves, and the damage of Psywave and Crystal Bolt. Here rather than in "Effect
; Commands" or "Move Variants" because those banks are full.

GetPsywaveDamage::
; Psywave (Dragon Rage's slot for PsywaveUsers) does a random 100% to 150% of the
; user's level.
; input: b = PSYWAVE_POWER, hl = the user's level
; output: a = high byte and b = low byte of the damage (at least 1)
	ld a, [hl]
	ld c, a
	ld b, 0
	push bc
	ld a, 150 - 100 + 1
	call BattleRandomRange
	pop bc
	add 100
	ld hl, 0
	rst AddNTimes
	; hl = level * percentage; divide it by 100
	ld bc, -100
	ld de, -1
.divide
	inc de
	add hl, bc
	jr c, .divide
	ld a, d
	or e
	jr nz, .got_damage
	inc e
.got_damage
	ld b, e
	ld a, d
	ret

_BattleCommand_taunt:
; The target can only use damaging moves for 3 turns (4 if it already moved
; this turn, since the end of this turn ticks one off).
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyTauntCount
	jr z, .got_count
	ld hl, wPlayerTauntCount
.got_count
	ld a, [hl]
	and TAUNT_COUNT_MASK
	jr nz, .failed
	push hl
	call GetOpponentIgnorableAbility
	pop hl
	cp OBLIVIOUS
	jr z, .oblivious
	; a = 1 if the target already moved this turn
	ld a, [wEnemyGoesFirst]
	ld b, a
	ldh a, [hBattleTurn]
	xor b
	add 3
	or [hl] ; keep Throat Chop's count
	ld [hl], a
	farcall AnimateCurrentMove
	ld hl, TauntEffectText
	call StdBattleTextbox
	farjp CheckOpponentMentalHerb

.oblivious
	farcall BeginAndShowOpponentAbility
	ld hl, DoesntAffectText
	call StdBattleTextbox
	farjp EndAbility

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

_BattleCommand_throatchop:
; The target can't use sound moves for the rest of this turn and the next one.
; Doesn't start over if it's already in effect.
	ld a, [wEffectFailed]
	and a
	ret nz
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyTauntCount
	jr z, .got_count
	ld hl, wPlayerTauntCount
.got_count
	ld a, [hl]
	and THROAT_CHOP_COUNT_MASK
	ret nz
	ld a, [hl]
	or THROAT_CHOP_TURNS << 4
	ld [hl], a
	ret

_BattleCommand_spellbind:
; Gives the target a random status problem and takes 1/3 of its max HP. Fails if
; the target is behind a Substitute, already has a status problem or is immune
; to all of them.
	ld a, [wAttackMissed]
	and a
	jmp nz, .failed
	farcall CheckSubstituteOpp
	jmp nz, .failed
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	jmp nz, .failed

	; bypass ineffectiveness checks to avoid residual results from last attack
	ld a, EFFECTIVE
	ld [wTypeModifier], a
	xor a
	ld [wEffectFailed], a

	; Find which status problems the target can get: bit 0 = badly poisoned,
	; 1 = paralyzed, 2 = asleep, 3 = frozen, 4 = burned. Each has the same
	; chance; ones the target is immune to are left out of the roll.
	ld e, 0
	push de
	ld b, 1 ; ignore Substitute
	farcall CanPoisonTarget
	pop de
	jr nz, .no_poison
	set 0, e
.no_poison
	push de
	ld b, 1
	farcall CanParalyzeTarget
	pop de
	jr nz, .no_paralyze
	set 1, e
.no_paralyze
	push de
	ld b, 1
	farcall CanSleepTarget
	pop de
	jr nz, .no_sleep
	set 2, e
.no_sleep
	push de
	ld b, 1
	farcall CanFreezeTarget
	pop de
	jr nz, .no_freeze
	set 3, e
.no_freeze
	push de
	ld b, 1
	farcall CanBurnTarget
	pop de
	jr nz, .no_burn
	set 4, e
.no_burn
	ld a, e
	and a
	jmp z, .failed

	push de
	farcall AnimateCurrentMove
	pop de

.roll
	ld a, 5
	call BattleRandomRange
	ld c, a
	ld b, a
	inc b
	ld a, e
.shift
	rrca
	dec b
	jr nz, .shift
	jr nc, .roll ; not possible, roll again

	ld a, c
	and a
	jr z, .poison
	ld b, 1 << PAR
	dec a
	jr z, .got_status
	dec a
	jr z, .sleep
	ld b, 1 << FRZ
	dec a
	jr z, .got_status
	ld b, 1 << BRN
	jr .got_status

.sleep
	; sleep for 1-6 turns, as in BattleCommand_sleep
	ld a, 6
	call BattleRandomRange
	add 2
	ld b, a
	jr .got_status

.poison
	; fresh toxic counter (as in BattleCommand_toxic)
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyToxicCount
	jr z, .got_toxic_count
	ld hl, wPlayerToxicCount
.got_toxic_count
	ld [hl], 0
	ld b, 1 << PSN | 1 << TOX
.got_status
	farcall StatusTarget

	; Magic Guard only blocks the damage
	call SwitchTurn
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	jmp z, SwitchTurn
	call SwitchTurn
	xor a
	ld [wNumHits], a
	ld de, ANIM_SPELLBIND_HURT
	farcall PlayBattleAnimDE_OnlyIfVisible
	call SwitchTurn
	call GetThirdMaxHP
	farcall SubtractHPFromUser
	ld hl, HurtBySpellbindText
	call StdBattleTextbox
	jmp SwitchTurn

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

GetSpecialAttackStat::
; output: hl = the stat that a special move uses, on the player's side. That's
; Special Attack, or maybe Attack for Crystal Bolt. Preserves bc and de.
	call CheckCrystalBoltUsesAttack
	ld hl, wBattleMonSpAtk
	ret nc
	ld hl, wBattleMonAttack
	ret

GetSpecialAttackLevels::
; output: hl = the player's and de = the enemy's stat stages for a special move's
; attacking stat (see GetSpecialAttackStat). Preserves bc.
	call CheckCrystalBoltUsesAttack
	ld hl, wPlayerSAtkLevel
	ld de, wEnemySAtkLevel
	ret nc
	ld hl, wPlayerAtkLevel
	ld de, wEnemyAtkLevel
	ret

CheckCrystalBoltUsesAttack:
; Carry if the current move is Crystal Bolt and the user's Attack is higher than
; its Special Attack, stat stages included. Preserves bc, de and hl. Doesn't use
; Multiply because the damage being calculated is kept in its buffers.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	sub EFFECT_CRYSTAL_BOLT
	and a ; clears carry
	jr nz, .done

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerAtkLevel
	ld de, wPlayerSAtkLevel
	jr z, .got_levels
	ld hl, wEnemyAtkLevel
	ld de, wEnemySAtkLevel
.got_levels
	; To compare Attack * b/c with Special Attack * d/e, compare
	; Attack * (b * e) with Special Attack * (d * c)
	ld a, [hl]
	call .GetStageMultiplier
	push bc
	ld a, [de]
	call .GetStageMultiplier
	ld d, b
	ld e, c
	pop bc
	xor a
.multiply_b_e
	add e
	dec b
	jr nz, .multiply_b_e
	ld b, a
	xor a
.multiply_d_c
	add c
	dec d
	jr nz, .multiply_d_c
	push af
	ld a, b
	ld hl, wBattleMonAttack
	call .MultiplyStat
	ld d, h
	ld e, l
	pop af
	ld hl, wBattleMonSpAtk
	call .MultiplyStat
	; carry if hl (Special Attack) < de (Attack)
	ld a, l
	sub e
	ld a, h
	sbc d
.done
	pop bc
	pop de
	pop hl
	ret

.GetStageMultiplier:
; input: a = stat stage (7 = neutral)
; output: b/c = its multiplier, 2/8 to 8/2. Preserves de and hl.
	lb bc, 2, 2
	sub 7
	ret z
	jr c, .lowered
	add b
	ld b, a
	ret
.lowered
	cpl
	inc a
	add c
	ld c, a
	ret

.MultiplyStat:
; input: hl = stat on the player's side, a = factor (1-64)
; output: hl = the user's stat * a. Preserves de.
	push af
	call GetUserMonAttr
	pop af
	ld b, [hl]
	inc hl
	ld c, [hl]
	ld hl, 0
.add
	add hl, bc
	dec a
	jr nz, .add
	ret

_BattleCommand_triplekick:
; The first kick hit, so see how many of the others do: each has its own accuracy
; check, and a miss ends the move. This is decided in advance so that whatever
; happens on the last hit of a move happens on the last kick that lands.
	xor a
	ld [wBattleAnimParam], a
	ld a, [wAttackMissed]
	and a
	ret nz

	; Skill Link and Loaded Dice skip the checks
	call GetTrueUserIgnorableAbility
	cp SKILL_LINK
	jr z, .all_hit
	farcall GetUserItemAfterUnnerve
	ld a, b
	cp HELD_LOADED_DICE
	jr z, .all_hit

	ld b, 1
.next_kick
	push bc
	farcall BattleCommand_checkhit
	pop bc
	ld hl, wAttackMissed
	ld a, [hl]
	and a
	ld [hl], 0
	jr nz, .got_hits
	inc b
	ld a, b
	cp 3
	jr c, .next_kick
	jr .got_hits

.all_hit
	ld b, 3
.got_hits
	ld hl, wPlayerRolloutCount
	ldh a, [hBattleTurn]
	and a
	jr z, .got_counter
	ld hl, wEnemyRolloutCount
.got_counter
	ld [hl], b
	ret

_BattleCommand_kickcounter:
; Make the next kick stronger, and give it the next animation (0, 1 or 2). The
; power is reset when the move is used again.
	ld a, [wDamageTaken]
	swap a
	and $f ; hits so far
	ld [wBattleAnimParam], a
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld a, [hl]
	add TRIPLE_KICK_POWER_STEP
	ld [hl], a
	ret
