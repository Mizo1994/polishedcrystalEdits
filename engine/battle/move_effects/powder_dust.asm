; Here rather than with the other move effects because the Effect Commands bank
; is full.

_BattleCommand_powderdust:
; Cover the target in powder until the end of the turn. This works even through a
; Substitute or if the target already moved.
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	call GetUserPowderMask
	xor 1 << TURNFLAG_PLAYER_POWDERED_F | 1 << TURNFLAG_ENEMY_POWDERED_F ; the target's
	ld hl, wBattleTurnFlags
	or [hl]
	ld [hl], a
	farcall AnimateCurrentMove
	ld hl, CoveredInPowderText
	jmp StdBattleTextbox

.failed
	farcall AnimateFailedMove
	farjp GetFailureResultText

GetUserPowderMask:
; Returns the user's bit in wBattleTurnFlags in a.
	ldh a, [hBattleTurn]
	and a
	ld a, 1 << TURNFLAG_PLAYER_POWDERED_F
	ret z
	ld a, 1 << TURNFLAG_ENEMY_POWDERED_F
	ret

CheckPowderExplosion::
; If the user is covered in powder and is using a Fire move, the move fails and the
; user loses 1/4 of its max HP, unless it has Magic Guard.
	call GetUserPowderMask
	ld hl, wBattleTurnFlags
	and [hl]
	ret z

	; Hidden Power's type isn't set until later
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_HIDDEN_POWER
	jr nz, .type_ok
	farcall SetHiddenPowerType
.type_ok
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp FIRE
	ret nz

	; the powder is used up
	call GetUserPowderMask
	cpl
	ld hl, wBattleTurnFlags
	and [hl]
	ld [hl], a

	xor a
	ld [wNumHits], a
	ld de, ANIM_POWDER_EXPLOSION
	farcall PlayBattleAnimDE_OnlyIfVisible
	ld hl, PowderExplodedText
	call StdBattleTextbox
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	jr z, .end_move
	call GetQuarterMaxHP
	farcall SubtractHPFromUser
.end_move
	farjp EndMoveEffect
