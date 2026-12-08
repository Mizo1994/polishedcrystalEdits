BattleCommand_spikes:
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyHazards
	jr z, .got_hazards
	ld hl, wPlayerHazards
.got_hazards
	ld a, [hl]
	or ~HAZARDS_SPIKES
	inc a
	jmp z, FailSpikes
	ld a, HAZARDS_SPIKES / 3
	add [hl]
	ld [hl], a

	call AnimateCurrentMove

	ld hl, SpikesText
	jmp StdBattleTextbox

BattleCommand_ceaselessspikes:
; Ceaseless Edge / Stone Axe: lay one layer of Spikes after the hit (no
; animation, since the move animation already played). Does nothing if
; the foe's side already has the maximum number of layers.
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyHazards
	jr z, .got_hazards
	ld hl, wPlayerHazards
.got_hazards
	ld a, [hl]
	or ~HAZARDS_SPIKES
	inc a
	ret z
	ld a, HAZARDS_SPIKES / 3
	add [hl]
	ld [hl], a
	ld hl, SpikesText
	jmp StdBattleTextbox

BattleCommand_wish:
; Heals half of the user's max HP at the end of the next turn
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerWishCount
	ld de, wPlayerWishHP
	jr z, .got_wish
	ld hl, wEnemyWishCount
	ld de, wEnemyWishHP
.got_wish
	ld a, [hl]
	and a
	jr nz, .failed
	ld a, 2
	ld [hl], a
	push de
	call GetHalfMaxHP
	pop de
	ld a, c
	ld [de], a
	inc de
	ld a, b
	ld [de], a
	jmp AnimateCurrentMove

.failed
	call AnimateFailedMove
	jmp PrintButItFailed

BattleCommand_stickyweb:
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyHazards
	jr z, .got_hazards
	ld hl, wPlayerHazards
.got_hazards
	ld a, [hl]
	and HAZARDS_STICKY_WEB
	jmp nz, FailSpikes
	ld a, HAZARDS_STICKY_WEB
	or [hl]
	ld [hl], a

	call AnimateCurrentMove

	ld hl, StickyWebText
	jmp StdBattleTextbox

BattleCommand_toxicspikes:
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyHazards
	jr z, .got_screens
	ld hl, wPlayerHazards
.got_screens
	ld a, [hl]
	and HAZARDS_TOXIC_SPIKES
	cp (HAZARDS_TOXIC_SPIKES / 3) * 2
	jmp z, FailSpikes
	ld a, HAZARDS_TOXIC_SPIKES / 3
	add [hl]
	ld [hl], a

	call AnimateCurrentMove

	ld hl, ToxicSpikesText
	jmp StdBattleTextbox

.failed
	jmp FailSpikes
