; Effects of a few moves, and the damage of Psywave, Crystal Bolt and Shell Side Arm.
; Here rather than in "Effect Commands" or "Move Variants" because those banks are full.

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
	jr z, .ability_immune
	cp OWN_TEMPO
	jr z, .ability_immune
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

.ability_immune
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

CheckExposedTarget::
; Carry if the target takes double damage from the current move: it used Glaive Rush
; and hasn't moved since, or it's an underwater Dive user hit by Surf or Whirlpool.
	call CheckGlaiveRushTarget
	ret c
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp SURF
	jr z, .water_move
	cp WHIRLPOOL
	jr nz, .no
.water_move
	ld a, BATTLE_VARS_SUBSTATUS3_OPP
	call GetBattleVar
	bit SUBSTATUS_UNDERGROUND, a
	jr z, .no
	farjp CheckOpponentIsDiveUser
.no
	and a
	ret

CheckGlaiveRushTarget::
; Carry if the target used Glaive Rush and hasn't moved since.
	ldh a, [hBattleTurn]
	and a
	ld a, [wEnemyTauntCount]
	jr z, .got_count
	ld a, [wPlayerTauntCount]
.got_count
	bit GLAIVE_RUSH_F, a
	ret z ; no carry
	scf
	ret

GetUserTauntCountAddr:
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerTauntCount
	ret z
	ld hl, wEnemyTauntCount
	ret

_BattleCommand_glaiverush:
; Until the user's next move, moves can't miss it and do double damage to it.
	call GetUserTauntCountAddr
	set GLAIVE_RUSH_F, [hl]
	ret

ResetGlaiveRush::
; The user is about to move, so it's no longer exposed by its last Glaive Rush.
	call GetUserTauntCountAddr
	res GLAIVE_RUSH_F, [hl]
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

SecondEffectChance::
; Rolls for the second added effect of Chilling Water (freeze) or Poison Tail
; (poison), separately from the stat drop that always happens. The command after
; this one does nothing if the roll failed.
	ld hl, wPlayerMoveStruct + MOVE_CHANCE
	ldh a, [hBattleTurn]
	and a
	jr z, .got_chance
	ld hl, wEnemyMoveStruct + MOVE_CHANCE
.got_chance
	ld a, [hl]
	push af
	push hl
	assert CHILLING_WATER_FREEZE_CHANCE == POISON_TAIL_POISON_CHANCE
	ld [hl], CHILLING_WATER_FREEZE_CHANCE
	farcall BattleCommand_effectchance
	pop hl
	pop af
	ld [hl], a
	ret

SuperEffectiveMoves:
; Moves that are super effective against a type whatever the type chart says.
; The type chart needs an entry for the matchup, even if it's EFFECTIVE.
; move, its type for the variant, defending type
	db MOONBLAST,    FIRE,     WATER  ; Boil
	db FLAMETHROWER, ICE,      WATER  ; Freeze-Dry
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE, WATER, FLYING ; Chilling Water
	db EXTRASENSORY, POISON,   STEEL  ; Steel Eater
	db DREAM_EATER,  ELECTRIC, GROUND ; Crystal Bolt
	db AURA_SPHERE,  DRAGON,   FAIRY  ; Regal Burst
	db DRAINING_KISS, FLYING,  WATER  ; Storm Front
	db WATER_PULSE,  GRASS,    FIRE   ; Terrain Pulse
	db 0 ; end

AdjustTypeMultiplier::
; Change a type chart entry that applies to the current move.
; input: a = multiplier, d = the move's type, e = defending type
; output: a = new multiplier. Preserves bc, de and hl.
	push hl
	push bc
	ld c, a
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld b, a
	ld hl, SuperEffectiveMoves
.loop
	ld a, [hli]
	and a
	jr z, .check_flying
	cp b
	ld a, [hli]
	jr nz, .next
	cp d
	jr nz, .next
	ld a, [hl]
	cp e
	jr z, .super_effective
.next
	inc hl
	jr .loop

.super_effective
	ld c, SUPER_EFFECTIVE
	jr .done

.check_flying
	ld a, c
	cp SUPER_EFFECTIVE
	jr nz, .done
	farcall CheckFlyingWeaknessRemoved
	jr z, .done
	ld c, EFFECTIVE
.done
	ld a, c
	pop bc
	pop hl
	ret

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

SetShellSideArmCategory::
; Make the current move, which is Shell Side Arm, physical or special.
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	call CheckShellSideArmIsPhysical
	ld [hl], SPECIAL
	ret nc
	ld [hl], PHYSICAL
	ret

CheckShellSideArmIsPhysical:
; Carry if Shell Side Arm does more damage as a physical move: that's if the user's
; Attack / the target's Defense is higher than the user's Special Attack / the
; target's Special Defense, stat stages included. Preserves bc, de and hl. Doesn't use
; Multiply so that a damage calculation in progress can't be overwritten.
	push hl
	push de
	push bc
	; Compare Attack * Special Defense with Special Attack * Defense
	ld hl, wBattleMonSpAtk
	ld de, wPlayerSAtkLevel - wPlayerStatLevels
	call .GetUserStat
	push bc
	ld hl, wBattleMonDefense
	ld de, wPlayerDefLevel - wPlayerStatLevels
	call .GetOpponentStat
	pop de
	call .Multiply
	push af
	push hl
	ld hl, wBattleMonAttack
	ld de, wPlayerAtkLevel - wPlayerStatLevels
	call .GetUserStat
	push bc
	ld hl, wBattleMonSpDef
	ld de, wPlayerSDefLevel - wPlayerStatLevels
	call .GetOpponentStat
	pop de
	call .Multiply
	ld c, a
	pop de
	pop af
	ld b, a
	; carry if b:de (special) < c:hl (physical)
	ld a, e
	sub l
	ld a, d
	sbc h
	ld a, b
	sbc c
	jmp PopBCDEHL

.GetOpponentStat:
	call StackCallOpponentTurn
.GetUserStat:
; input: hl = stat on the player's side, de = offset of its stage
; output: bc = the user's stat with its stage applied (at most 999 * 4)
	call GetUserMonAttr
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerStatLevels
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	add hl, de
	ld a, [hl]
	ld h, b
	ld l, c
	call CheckCrystalBoltUsesAttack.GetStageMultiplier
	ld d, h
	ld e, l
	; hl = stat * b
.multiply_stat
	dec b
	jr z, .divide_stat
	add hl, de
	jr .multiply_stat
.divide_stat
	; bc = hl / c
	ld e, c
	ld bc, -1
.divide_loop
	inc bc
	ld a, l
	sub e
	ld l, a
	jr nc, .divide_loop
	dec h
	bit 7, h
	jr z, .divide_loop
	ret

.Multiply:
; input: bc, de = factors below $1000
; output: a:hl = bc * de
	; skip the top 4 bits of de, which are 0
	ld a, 4
.align
	sla e
	rl d
	dec a
	jr nz, .align
	ld h, a
	ld l, a
	; go through the other 12 bits
	call .multiply_6_bits
.multiply_6_bits
	call .multiply_3_bits
.multiply_3_bits
	call .multiply_bit
	call .multiply_bit
.multiply_bit
	add hl, hl
	adc a
	sla e
	rl d
	ret nc
	add hl, bc
	adc 0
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
	ld b, [hl] ; no-optimize b|c|d|e = *hl++|*hl-- (a is the factor)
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

_BattleCommand_recoil:
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld b, a
	inc a ; cp STRUGGLE
	jr z, .StruggleRecoil

	; For all other moves, potentially disable
	; recoil based on ability
	call GetTrueUserIgnorableAbility
	cp ROCK_HEAD
	ret z
	cp MAGIC_GUARD
	ret z

	ld a, b
	cp DOUBLE_EDGE
	jr z, .OneThirdRecoil
	cp FLARE_BLITZ_WAVE_CRASH
	jr z, .OneThirdRecoil
	cp WILD_CHARGE
	jr z, .OneThirdRecoil
	cp HEAD_SMASH
	jr z, .HeadSmash
	cp ZAP_CANNON_LIGHT_OF_RUIN
	jr z, .HalfRecoil ; only Light of Ruin gets here (Zap Cannon has no recoil)
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld d, a
; get 1/4 damage or 1 HP, whichever is higher
	ld a, [wCurDamage]
	ld b, a
	ld a, [wCurDamage + 1]
	ld c, a
	call HalveBC
	call HalveBC
.recoil_floor
	call FloorBC
	farcall SubtractHPFromUser
.recoil_text
	ld hl, RecoilText
	jmp StdBattleTextbox

.StruggleRecoil
	call GetQuarterMaxHP
	jr .recoil_floor

.HalfRecoil
; get 1/2 damage or 1 HP, whichever is higher
	ld a, [wCurDamage]
	ld b, a
	ld a, [wCurDamage + 1]
	ld c, a
	call HalveBC
	jr .recoil_floor

.HeadSmash
; Chloroblast costs half of the max HP
	farcall CheckUserIsChloroblastUser
	jr nc, .OneThirdRecoil
	call GetHalfMaxHP
	jr .recoil_floor

.OneThirdRecoil
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld d, a
	ld a, [wCurDamage]
	ldh [hDividend], a
	ld a, [wCurDamage + 1]
	ldh [hDividend + 1], a
	ld a, 3
	ldh [hDivisor], a
	ld b, 2
	farcall Divide
	ldh a, [hQuotient + 2]
	ld c, a
	ldh a, [hQuotient + 1]
	ld b, a
	jr .recoil_floor

_BattleCommand_scaleshot:
; Scale Shot (Razor Leaf's slot for ScaleShotUsers) raises the user's Speed and lowers
; its Defense after the last hit, even if the target fainted. This is part of
; MultiHit, and no other move with that effect uses the slot.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp RAZOR_LEAF
	ret nz
	call HasUserFainted
	ret z
	ld a, STAT_CANMISS | STAT_SILENT
	ld b, SPEED
	farcall FarChangeStat
	ld a, STAT_LOWER | STAT_CANMISS | STAT_SILENT
	ld b, DEFENSE
	farjp FarChangeStat
