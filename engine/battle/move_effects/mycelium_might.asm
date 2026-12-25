; Here rather than with the other abilities because the Effect Commands bank, which
; uses these, is full.

SetAbilityIgnorance::
; Make the user's move ignore the target's ability if the user has Mold Breaker, or
; if it has Mycelium Might and this is a status move.
	ld c, MOVESTATE_IGNOREABIL
	ldh a, [hBattleTurn]
	and a
	jr z, .got_side
	swap c
.got_side
	ld hl, wMoveState
	call GetTrueUserIgnorableAbility
	cp MOLD_BREAKER
	jr z, .ignore
	cp MYCELIUM_MIGHT
	ret nz
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVar
	cp STATUS
	jr z, .ignore
	; a status move like Sleep Talk may have called this one
	ld a, c
	cpl
	and [hl]
	ld [hl], a
	ret

.ignore
	ld a, c
	or [hl]
	ld [hl], a
	ret

CheckMyceliumMightPowder::
; Carry if the user has Mycelium Might and its current move is a powder move, which
; then ignores type immunities (including the Grass type's immunity to powder).
; Preserves bc, de and hl.
	call GetTrueUserIgnorableAbility
	cp MYCELIUM_MIGHT
	jr nz, .no
	farjp CheckUserMoveIsPowder
.no
	and a
	ret
