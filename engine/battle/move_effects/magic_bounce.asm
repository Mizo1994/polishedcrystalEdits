BattleCommand_bounceback:
; Possibly bounce back an attack with Magic Bounce
	call GetOpponentIgnorableAbility
	cp MAGIC_BOUNCE
	ret nz

	; Someone behind Protect will not bounceback
	ld a, [wAttackMissed]
	cp ATKFAIL_PROTECT
	ret z

	; Someone who is semi-invulnerable will not bounceback (ask GF why).
	; Hazards were still affected in Gen V specifically, but not in VI+
	call CheckHiddenOpponent
	ret nz

	; Some moves bypass Substitute
	ld hl, SubstituteBypassMoves
	call IsInByteArray
	jr c, .sub_ok

	; Otherwise, Substitute blocks it
	call CheckSubstituteOpp
	ret nz

.sub_ok
	; No infinite bouncing
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVar
	bit SUBSTATUS_IN_ABILITY, a
	ret nz

	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld b, a
	push bc
	call SwitchTurn

	; Store old move and replace with the bounced move
	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	ld a, [hl]
	pop bc
	ld [hl], b
	push af

	push bc
	farcall BeginAndShowUserAbility
	pop bc
	ld a, b
	ld [wNamedObjectIndex], a
	call GetMoveName
	farcall AdjustBouncedMoveName
	ld hl, BouncedBackText
	call StdBattleTextbox
	farcall EndAbility

	; Flag the bouncing
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	set SUBSTATUS_IN_ABILITY, [hl]

	; Invert who went first
	call InvertMoveUser

	; Do the move
	call UpdateMoveData
	call BattleCommand_lowersub

	; This replaces the script being read, so remember where it was
	ld hl, wBattleScriptBufferLoc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	call ResetTurn
	call DoMove
	pop hl
	ld a, l
	ld [wBattleScriptBufferLoc], a
	ld a, h
	ld [wBattleScriptBufferLoc + 1], a

	; The bounce wasn't the move this Pokemon chose for this turn
	xor a
	call SetUserCharging

	; Restore old data
	call InvertMoveUser

	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	res SUBSTATUS_IN_ABILITY, [hl]

	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	pop af
	ld [hl], a
	call UpdateMoveData
	call SwitchTurn

	; The move was turned back, so it does nothing more to its target
	jmp EndMoveEffect

InvertMoveUser:
	ld a, [wEnemyGoesFirst]
	xor 1
	ld [wEnemyGoesFirst], a

	ld hl, wMoveState
	swap [hl]
	jmp InvertDeferredSwitch

INCLUDE "data/moves/substitute_bypass_moves.asm"
