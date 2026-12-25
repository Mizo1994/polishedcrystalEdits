; These are here rather than with the other hazards because the Effect Commands
; bank is full.

LayCeaselessEdgeHazard:
; Ceaseless Edge: lay one layer of Spikes after the hit (no animation, since
; the move animation already played). Does nothing if the foe's side already
; has the maximum number of layers.
; Stone Axe and Gravel Storm (the only variant of Venoshock's slot with this effect)
; set Stealth Rock instead.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp VENOSHOCK
	jr z, SetStealthRock
	farcall CheckUserIsStoneAxeUser
	jr c, SetStealthRock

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

SetStealthRock:
; Does nothing (and plays no animation) if the foe's side already has it.
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemySideStatus
	jr z, .got_side
	ld hl, wPlayerSideStatus
.got_side
	bit SIDE_STEALTH_ROCK_F, [hl]
	ret nz
	set SIDE_STEALTH_ROCK_F, [hl]

	xor a
	ld [wNumHits], a
	ld [wBattleAnimParam], a
	ld de, ANIM_STEALTH_ROCK
	farcall PlayBattleAnimDE

	ld hl, StealthRockText
	jmp StdBattleTextbox

ClearStealthRock:
; Removes Stealth Rock from the user's side.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSideStatus
	jr z, .got_side
	ld hl, wEnemySideStatus
.got_side
	bit SIDE_STEALTH_ROCK_F, [hl]
	ret z
	res SIDE_STEALTH_ROCK_F, [hl]
	ld hl, BlewStealthRockText
	jmp StdBattleTextbox

StealthRockDamage:
; Hurts the user if Stealth Rock is set on its side. Deals 1/8 of its max HP,
; scaled by how effective Rock is against its types (1/32 to 1/2).
	ldh a, [hBattleTurn]
	and a
	ld a, [wPlayerSideStatus]
	jr z, .got_side
	ld a, [wEnemySideStatus]
.got_side
	and SIDE_STEALTH_ROCK
	ret z

	ld hl, wBattleMonType1
	call GetUserMonAttr
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld e, EFFECTIVE
	ld hl, InverseTypeMatchups
	ld a, [wBattleType]
	cp BATTLETYPE_INVERSE
	jr z, .loop
	ld hl, TypeMatchups
.loop
	call .GetByte
	inc hl
	cp $fe ; Rock has no immunities, so the rest of the table is irrelevant
	jr nc, .got_matchup
	cp ROCK
	jr nz, .next
	call .GetByte
	cp b
	jr z, .match
	cp c
	jr nz, .next
.match
	ld d, a ; the defending type that matched
	inc hl
	call .GetByte
	inc hl
	cp SUPER_EFFECTIVE
	jr z, .super_effective
	srl e
	jr .loop
.super_effective
	; Wyvern Cry takes away the Flying type's weaknesses on the user's side
	ld a, d
	cp FLYING
	jr nz, .weak
	ldh a, [hBattleTurn]
	and a
	ld a, [wPlayerTailwindCount]
	jr z, .got_wyvern_cry
	ld a, [wEnemyTailwindCount]
.got_wyvern_cry
	and SIDE_WYVERN_CRY
	jr nz, .loop
.weak
	sla e
	jr .loop
.next
	inc hl
	inc hl
	jr .loop

.got_matchup
	; Halve max HP once for 4x, and once more for each step below that.
	push de
	call GetMaxHP
	pop de
.halve
	srl b
	rr c
	sla e
	bit 7, e
	jr z, .halve
	ld a, b
	or c
	jr nz, .got_damage
	inc c
.got_damage
	farcall SubtractHPFromUser
	call UpdateUserInParty
	ld hl, BattleText_UserHurtByStealthRock
	jmp StdBattleTextbox

.GetByte:
	ld a, BANK(TypeMatchups)
	assert BANK(TypeMatchups) == BANK(InverseTypeMatchups)
	jmp GetFarByte
