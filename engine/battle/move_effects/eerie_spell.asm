; Here rather than with the other move effects because the Effect Commands bank
; is full.

EerieSpellPPDrop:
; Takes up to 3 PP from the move the target used last. Does nothing if the target
; hasn't used one of its own moves yet, or if that move has no PP left.
	ld a, [wEffectFailed]
	and a
	ret nz
	ld a, BATTLE_VARS_LAST_COUNTER_MOVE_OPP
	call GetBattleVar
	ld e, EERIE_SPELL_PP_DROP
	; fallthrough

TakeTargetMovePP:
; Takes up to e PP from the target's move a, and says so.
	call FindTargetMovePP
	ret nc
	cp e
	jr nc, .got_amount
	ld e, a
.got_amount
	ld a, [hl]
	sub e ; can't borrow from the PP Up bits
	ld [hl], a
	ld b, a

	; The party has its own copy, except while transformed
	push de
	ld a, BATTLE_VARS_SUBSTATUS2_OPP
	call GetBattleVar
	bit SUBSTATUS_TRANSFORMED, a
	jr nz, .party_done
	push bc
	ldh a, [hBattleTurn]
	and a
	ld a, [wCurOTMon]
	ld hl, wOTPartyMon1PP
	jr z, .got_party_pp
	ld a, [wCurBattleMon]
	ld hl, wPartyMon1PP
.got_party_pp
	call GetPartyLocation
	pop bc
	ld a, b
	ld b, 0
	add hl, bc
	ld [hl], a
.party_done
	pop de

	push de
	ld a, d
	ld [wNamedObjectIndex], a
	call GetMoveName
	farcall AdjustBouncedMoveName ; the target's name for the move
	pop de
	; after getting the name, which overwrites this
	ld a, e
	ld [wTextDecimalByte], a
	ld hl, EerieSpellText
	jmp StdBattleTextbox

FindTargetMovePP:
; input: a = move
; output: carry if the target has the move with PP left, with d = move, c = its
; slot, hl = its PP in the battle struct and a = how much. Preserves e.
	and a
	ret z
	ld d, a

	; Moves called by another one, and Struggle, have no slot.
	ld hl, wBattleMonMoves
	call GetOpponentMonAttr
	ld bc, 0
.find_slot
	ld a, [hli]
	cp d
	jr z, .got_slot
	inc c
	ld a, c
	cp NUM_MOVES
	jr c, .find_slot
	and a
	ret

.got_slot
	ld hl, wBattleMonPP
	call GetOpponentMonAttr
	add hl, bc
	ld a, [hl]
	and PP_MASK
	ret z
	scf
	ret
