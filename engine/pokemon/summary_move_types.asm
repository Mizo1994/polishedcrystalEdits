; Ability-adjusted type shown in the Summary screen's move list.
; Input: a = base move type; wTempMonMoves current index is preserved by caller.
; Uses wTempMonPersonality to determine the stored ability slot.
SummaryScreen_GetMoveDisplayType:
	; Save base type while retrieving the Pokémon's ability.
	push af
	ld hl, wTempMonPersonality
	ld a, [wTempMonSpecies]
	ld c, a
	call GetAbility
	ld d, b
	pop af
	; Only these abilities modify displayed move type.
	ld b, a
	ld a, d
	cp PIXILATE
	jr z, .pixilate
	cp GALVANIZE
	jr z, .galvanize
	cp LIQUID_VOICE
	jr z, .liquid_voice
	ret
.pixilate
	ld a, b
	cp NORMAL
	ret nz
	ld a, FAIRY
	ret
.galvanize
	ld a, b
	cp NORMAL
	ret nz
	ld a, ELECTRIC
	ret
.liquid_voice
	; Liquid Voice converts sound moves of any original type to Water.
	ld a, [wCurMove]
	ld hl, SoundMoves
	call IsInByteArray
	ld a, b
	ret nc
	ld a, WATER
	ret
