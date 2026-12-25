; Type matchups and attacking stats of move variants, called from other banks.
; This doesn't fit in "Move Variants".

SuperEffectiveMoves:
; Moves that are super effective against a type whatever the type chart says.
; The type chart needs an entry for the matchup, even if it's EFFECTIVE.
; move, its type for the variant, defending type
	db MOONBLAST,    FIRE,     WATER  ; Boil
	db FLAMETHROWER, ICE,      WATER  ; Freeze-Dry
	db EXTRASENSORY, POISON,   STEEL  ; Steel Eater
	db DREAM_EATER,  ELECTRIC, GROUND ; Crystal Bolt
	db AURA_SPHERE,  DRAGON,   FAIRY  ; Regal Burst
	db DRAINING_KISS, FLYING,  WATER  ; Storm Front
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
