; Ability-adjusted type shown in the Summary screen's move list.
; Input: a = base move type; wTempMonSpecies and wTempMonPersonality identify the mon.
; Only abilities implemented by this project are handled here.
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
