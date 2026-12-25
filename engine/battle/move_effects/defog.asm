; Here rather than with the other move effects because the Effect Commands bank
; is full.

_BattleCommand_defog:
; Lower the target's evasion by 1 stage, then clear away the screens, Safeguard and
; Mist on its side and the entry hazards on both sides. Nothing that protects the
; target's evasion (even a Substitute) stops the rest.
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	call CheckDefogClearsAnything
	jr z, .lower_evasion ; plays the animation, or prints why it failed
	farcall AnimateCurrentMove
	; the move works, so don't tell about evasion that's protected
	farcall CheckAlreadyExecuted
	call .lower_evasion
	farcall _BattleCommand_brickbreak
	call ClearOpponentGuards
	xor a
	call ClearSideHazards
	ld a, 1
	jr ClearSideHazards

.lower_evasion
	ld b, EVASION
	ld a, STAT_TARGET | STAT_LOWER | STAT_CANMISS
	farjp FarChangeStat

.failed
	farcall AnimateFailedMove
	farjp GetFailureResultText

CheckDefogClearsAnything:
; Returns nz if there is something for Defog to clear.
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyScreens
	ld de, wEnemyWards
	jr z, .got_side
	ld hl, wPlayerScreens
	ld de, wPlayerWards
.got_side
	assert wPlayerScreens + 1 == wPlayerGuards
	assert wEnemyScreens + 1 == wEnemyGuards
	ld a, [hli]
	or [hl]
	ret nz
	ld a, [de]
	and WARDS_AURORA_VEIL
	ret nz
	ld hl, wPlayerSideStatus
	ld a, [wEnemySideStatus]
	or [hl]
	and SIDE_STEALTH_ROCK
	ret nz
	ld hl, wPlayerSeanceCount
	ld a, [wEnemySeanceCount]
	or [hl]
	and SIDE_MYCELIUM_TRAP
	ret nz
	ld hl, wPlayerHazards
	ld a, [wEnemyHazards]
	or [hl]
	and HAZARDS_SPIKES | HAZARDS_TOXIC_SPIKES | HAZARDS_STICKY_WEB
	ret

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
