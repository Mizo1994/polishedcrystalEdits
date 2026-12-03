; Ability-adjusted type shown in the Summary screen's move list.
; Input: a = base move type; wCurMove = move being displayed.
SummaryScreen_GetMoveDisplayType:
	push af
	ld hl, wTempMonPersonality
	ld a, [wTempMonSpecies]
	ld c, a
	call GetAbility
	ld d, b
	pop af
	ld b, a
	ld a, d
	cp PIXILATE
	jr z, .pixilate
	cp GALVANIZE
	jr z, .galvanize
	cp LIQUID_VOICE
	jr z, .liquid_voice
	ld a, b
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
	ld hl, SoundMoves
	ld a, [wCurMove]
	call IsInByteArray
	ld a, b
	ret nc
	ld a, WATER
	ret
