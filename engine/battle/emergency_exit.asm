; Emergency Exit: the holder leaves the battle when damage takes its HP from over
; half to half or less. SubtractHP marks the crossing with
; SUBSTATUS_EMERGENCY_EXIT, and the switch happens at the next point where
; Pokémon can be switched safely: after a move, or between endturn effects.

PrepareEmergencyExit:
; Runs after the user's move, but before any switch that the move caused.
	; Moves boosted by Sheer Force don't trigger the target's Emergency Exit.
	farcall CheckSheerForceNegation
	jr nz, .not_negated
	ld a, BATTLE_VARS_SUBSTATUS1_OPP
	call GetBattleVarAddr
	res SUBSTATUS_EMERGENCY_EXIT, [hl]
	ret

.not_negated
	; If the target leaves due to U-turn or similar, the user stays in.
	ld a, [wDeferredSwitch]
	cp 1 << SWITCH_DEFERRED | 1 << SWITCH_PURSUIT
	ret nz
	call .CanTargetExit
	ret nz
	xor a
	ld [wDeferredSwitch], a
	ret

.CanTargetExit:
	call StackCallOpponentTurn
	; fallthrough
CanEmergencyExit:
; Returns z if the user should leave the battle due to Emergency Exit.
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVar
	bit SUBSTATUS_EMERGENCY_EXIT, a
	jr z, .no
	call HasUserFainted
	jr z, .no
	call GetTrueUserIgnorableAbility
	cp EMERGENCY_EXIT
	ret nz

	; A Berry might have healed us since.
	call GetHalfMaxHP
	call CompareHP
	jr z, .half_or_less
	jr nc, .no
.half_or_less
	ld a, [wBattleMode]
	dec a
	jr z, .wild
	farcall CheckAnyOtherAliveMons
	jr z, .no
	xor a
	ret

.wild
	; Can't end battles that can't be escaped from
	ld a, [wBattleType]
	cp BATTLETYPE_TRAP ; or BATTLETYPE_FORCEITEM, BATTLETYPE_NEVER_SHINY, BATTLETYPE_LEGENDARY
	jr nc, .no
	xor a
	ret

.no
	or 1
	ret

HandleEmergencyExits:
; Resolves pending Emergency Exits for both sides. Returns carry if the battle
; is over. Preserves whose turn it is.
	ldh a, [hBattleTurn]
	push af
.loop
	; Avoid a needless speed check, which might involve RNG.
	ld a, [wPlayerSubStatus1]
	ld hl, wEnemySubStatus1
	or [hl]
	bit SUBSTATUS_EMERGENCY_EXIT, a
	jr z, .done

	; Entry hazards can trigger the replacement's Emergency Exit, so start over
	; after each switch.
	call SetFastestTurn
	call .do_it
	jr z, .exited
	call SwitchTurn
	call .do_it
	jr nz, .done
.exited
	ld a, [wBattleEnded]
	and a
	jr z, .loop
.done
	pop af
	ldh [hBattleTurn], a
	ld a, [wBattleEnded]
	cp 1
	ccf
	ret

.do_it
; Returns z if the user left.
	call CanEmergencyExit
	push af
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_EMERGENCY_EXIT, [hl]
	pop af
	ret nz

	farcall BeginAndShowUserAbility
	; no text is shown along with the ability, so leave time to read it
	ld c, 40
	call DelayFrames
	farcall EndAbility

	ld a, [wBattleMode]
	dec a
	jr z, .wild

	; Switch as the target, because a lone SWITCH_DEFERRED means Teleport.
	ld a, 1 << SWITCH_DEFERRED | 1 << SWITCH_TARGET
	ld [wDeferredSwitch], a
	call SwitchTurn
	farcall ForceDeferredSwitch
	call SwitchTurn
	xor a
	ret

.wild
	ldh a, [hBattleTurn]
	and a
	jr z, .player_flees
	farcall WildFled_EnemyFled_LinkBattleCanceled
	xor a
	ret

.player_flees
	call UpdateBattleMonInParty
	farcall SetBattleDraw
	ld hl, FledFromBattleText
	call StdBattleTextbox
	farcall StopDangerSound
	ld de, SFX_RUN
	call PlaySFX
	ld a, 1
	ld [wBattleEnded], a
	xor a
	ret
