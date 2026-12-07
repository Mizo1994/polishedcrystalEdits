BattleCommand_metronome:
	; This move slot is shared: Ditto uses it as Transform, Smeargle as Sketch.
	; Everyone else gets plain Metronome. Check the user's current battle
	; species so a transformed Ditto follows whatever it turned into.
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	push bc
	ld hl, TransformUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .transform
	ld hl, SketchUsers
	call GetSpeciesAndFormIndexFromHL
	jr c, .sketch
	jr .metronome

.transform
	call BattleCommand_hastarget
	jmp BattleCommand_transform

.sketch
	call BattleCommand_hastarget
	jmp BattleCommand_sketch

.metronome
	call ClearLastMove
	call CheckUserIsCharging
	jr nz, .charging

	ld a, [wBattleAnimParam]
	push af
	call BattleCommand_lowersub
	pop af
	ld [wBattleAnimParam], a

.charging
	call LoadMoveAnim

.GetMove:
	call BattleRandom

; None of the moves in MetronomeExcepts.
	push af
	ld hl, MetronomeExcepts
	call IsInByteArray
	pop bc
	jr c, .GetMove

; No moves the user already has.
	ld a, b
	call CheckUserMove
	jr z, .GetMove

	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	ld [hl], b
	call UpdateMoveData
	jmp ResetTurn

INCLUDE "data/moves/metronome_exception_moves.asm"
