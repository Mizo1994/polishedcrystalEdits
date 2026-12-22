BattleCommand_arenatrap:
	; Doesn't work on an absent opponent.
	call CheckHiddenOpponent
	jr nz, .failed

	; Don't trap if the opponent is already trapped.
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	bit SUBSTATUS_CANT_RUN, [hl]
	jr nz, .failed

	; Don't trap Ghost types
	call CheckIfTargetIsGhostType
	jr z, .immune

	; Otherwise trap the opponent.
	set SUBSTATUS_CANT_RUN, [hl]
	call AnimateCurrentMove
	ld hl, CantEscapeNowText
	jmp StdBattleTextbox

.immune
	call AnimateFailedMove
	ld hl, DoesntAffectText
	jmp StdBattleTextbox

.failed
	call AnimateFailedMove
	jmp PrintButItFailed

BattleCommand_arenatraphit:
; Added effect of Shackle Shot: trap the target like Mean Look does, but even
; if it's a Ghost type. Says nothing if it is already trapped.
	ld a, [wEffectFailed]
	and a
	ret nz
	ld a, BATTLE_VARS_SUBSTATUS1_OPP
	call GetBattleVarAddr
	set SUBSTATUS_SHACKLED, [hl]
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	bit SUBSTATUS_CANT_RUN, [hl]
	ret nz
	set SUBSTATUS_CANT_RUN, [hl]
	ld hl, CantEscapeNowText
	jmp StdBattleTextbox
