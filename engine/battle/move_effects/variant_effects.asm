; Effects of a few moves, and the damage of Psywave. Here rather than in "Effect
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
