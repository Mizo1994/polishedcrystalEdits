; Here rather than with the other move effects because the Effect Commands bank
; is full.

_BattleCommand_defog:
; Clear away the screens, Safeguard and Mist on the target's side and the entry hazards
; on both sides. Runs after the damage and the evasion drop, and nothing that blocks
; the drop (even a Substitute) stops it.
	farcall _BattleCommand_brickbreak
	call ClearOpponentGuards
	xor a
	call ClearSideHazards
	ld a, 1
	jr ClearSideHazards

ClearOpponentGuards:
; Removes Safeguard and Mist from the target's side.
	call SwitchTurn
	farcall GetTurnAndPlacePrefix ; the texts name the target's side
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerGuards
	jr z, .got_guards
	ld hl, wEnemyGuards
.got_guards
	ld b, [hl]
	ld [hl], 0
	ld a, b
	and GUARD_SAFEGUARD
	ld hl, BattleText_SafeguardFaded
	call nz, .Print
	ld a, b
	and GUARD_MIST
	ld hl, BattleText_MistFaded
	call nz, .Print
	jmp SwitchTurn

.Print:
	push bc
	call StdBattleTextbox
	pop bc
	ret

ClearUserHazards::
; Removes all entry hazards from the user's side.
	ldh a, [hBattleTurn]
	; fallthrough
ClearSideHazards:
; Removes all entry hazards from a side, telling that the user blew them away.
; input: a = 0 for the player's side, 1 for the enemy's
	and a
	push af
	ld hl, wPlayerSideStatus
	ld de, wPlayerHazards
	jr z, .got_side
	ld hl, wEnemySideStatus
	ld de, wEnemyHazards
.got_side
	bit SIDE_STEALTH_ROCK_F, [hl]
	jr z, .no_stealth_rock
	res SIDE_STEALTH_ROCK_F, [hl]
	ld hl, BlewStealthRockText
	push de
	call StdBattleTextbox
	pop de
.no_stealth_rock
	pop af
	push de
	ld de, wPlayerSeanceCount
	jr z, .got_mushrooms
	ld de, wEnemySeanceCount
.got_mushrooms
	ld b, SIDE_MYCELIUM_TRAP
	ld hl, BlewMyceliumTrapText
	call .Clear ; leaves the ghosts of Séance
	pop de
	ld b, HAZARDS_SPIKES
	ld hl, BlewSpikesText
	call .Clear
	ld b, HAZARDS_TOXIC_SPIKES
	ld hl, BlewToxicSpikesText
	call .Clear
	ld b, HAZARDS_STICKY_WEB
	ld hl, BlewStickyWebText
	; fallthrough

.Clear:
; Removes the hazard with mask b, if it's there, and prints hl. Preserves de.
	ld a, [de]
	and b
	ret z
	ld b, a
	ld a, [de]
	xor b ; leaves the other hazards and Dragon Cheer up
	ld [de], a
	push de
	call StdBattleTextbox
	pop de
	ret
