MyceliumTrapEffect:
; Sticky Web's slot used as Mycelium Trap: sets mushrooms that absorb
; MYCELIUM_TRAP_HP from the target right away, and then from whichever Pokemon is out on
; its side at the end of each of MYCELIUM_TRAP_TURNS turns (see HandleMyceliumTrap). This is
; independent of Leech Seed. As with other hazards, a Substitute doesn't stop the
; mushrooms from being set, only the first absorption. If they're already there, the
; move only absorbs. It fails if it can do neither.
	ld a, [wAttackMissed]
	and a
	jr nz, .missed

	; b = whether it can absorb, c = whether the mushrooms are already there
	ld b, FALSE
	farcall CheckSubstituteOpp
	jr nz, .got_absorb
	call SwitchTurn
	call GetTrueUserIgnorableAbility
	call SwitchTurn
	ld b, FALSE
	cp MAGIC_GUARD
	jr z, .got_absorb
	inc b
.got_absorb
	call .GetOpponentSide
	ld a, [hl]
	and SIDE_MYCELIUM_TRAP
	ld c, a
	jr z, .works
	ld a, b
	and a
	jr z, .failed
.works
	push bc
	farcall AnimateCurrentMove
	pop bc
	ld a, c
	and a
	jr nz, .absorb

	call .GetOpponentSide
	ld a, [hl]
	or MYCELIUM_TRAP_TURNS * SIDE_MYCELIUM_TRAP_TURN
	ld [hl], a

	; the text names the opponent's side
	push bc
	call SwitchTurn
	farcall GetTurnAndPlacePrefix
	call SwitchTurn
	ld hl, StartedMyceliumTrapText
	call StdBattleTextbox
	pop bc

.absorb
	ld a, b
	and a
	ret z
	call SwitchTurn
	call MushroomsAbsorbHP
	jmp SwitchTurn

.missed
	farcall AnimateFailedMove
	farjp GetFailureResultText

.failed
	farjp AnimateAndPrintFailedMove

.GetOpponentSide:
; Preserves bc and de.
	call StackCallOpponentTurn
GetUserMyceliumTrap:
; Returns the address of the count of the mushrooms on the user's side in hl.
; Preserves bc and de.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSeanceCount
	ret z
	ld hl, wEnemySeanceCount
	ret

HandleMyceliumTrap:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
; Like Curse, it's on the side: it ticks down no matter which Pokemon is out.
	call GetUserMyceliumTrap
	ld a, [hl]
	and SIDE_MYCELIUM_TRAP
	ret z
	ld a, [hl]
	sub SIDE_MYCELIUM_TRAP_TURN
	ld [hl], a
	and SIDE_MYCELIUM_TRAP
	push af
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	call nz, HasUserFainted
	call nz, HasOpponentFainted
	call nz, .absorb
	pop af
	ret nz
	farcall GetTurnAndPlacePrefix
	ld hl, BattleText_MyceliumTrapEnded
	jmp StdBattleTextbox

.absorb
	call SwitchTurn
	xor a
	ld [wNumHits], a
	ld a, BATTLE_VARS_SUBSTATUS3_OPP
	call GetBattleVar
	and 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND
	ld de, ANIM_MYCELIUM_TRAP_ABSORB
	jr nz, .no_anim
	farcall PlayBattleAnimDE_OnlyIfVisible
.no_anim
	call SwitchTurn
	; fallthrough

MushroomsAbsorbHP:
; Takes MYCELIUM_TRAP_HP from the user, or what it has left, and heals the opponent by
; all of it, unlike other absorbing moves (which heal half).
	ld hl, wBattleMonHP
	call GetUserMonAttr
	ld bc, MYCELIUM_TRAP_HP
	ld a, [hli]
	and a
	jr nz, .got_hp
	ld a, [hl]
	cp c
	jr nc, .got_hp
	ld c, a
.got_hp
	push bc
	farcall SubtractHPFromUser
	ld hl, MushroomsDrainText
	call StdBattleTextbox
	pop bc
	call SwitchTurn
	farcall HandleBigRoot
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call GetOpponentIgnorableAbility
	cp LIQUID_OOZE
	jr z, .hurt
	farcall RestoreHP
	jmp SwitchTurn

.hurt
	farcall BeginAndShowOpponentAbility
	farcall SubtractHPFromUser
	ld hl, SuckedUpOozeText
	call StdBattleTextbox
	farcall EndAbility
	jmp SwitchTurn

ClearMyceliumTrap:
; Removes the mushrooms from the user's side.
	call GetUserMyceliumTrap
	ld a, [hl]
	and SIDE_MYCELIUM_TRAP
	ret z
	xor [hl] ; leaves the ghosts of Séance
	ld [hl], a
	ld hl, BlewMyceliumTrapText
	jmp StdBattleTextbox
