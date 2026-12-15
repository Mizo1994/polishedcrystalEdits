CheckUniqueWildMove:
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetWorldMapLocation
	ld c, a
	ld hl, UniqueWildMoves
.loop
	ld a, [hli] ; landmark
	cp -1
	ret z
	cp c
	jr nz, .inc3andloop
	ld a, [hli] ; species
	ld b, a
	ld a, [wCurPartySpecies]
	cp b
	jr nz, .inc2andloop

	; If form isn't specified in the unique wildmove list, any form will do.
	ld a, [hli] ; form
	ld b, a
	and FORM_MASK
	ld a, [wCurForm]
	jr nz, .specific_form
	and EXTSPECIES_MASK
	jr .compare_form
.specific_form
	and SPECIESFORM_MASK
.compare_form
	cp b
	jr nz, .inc1andloop
	ld a, [hli] ; move
	ld b, a

	; Ignore placeholders (move 0)
	and a
	ret z

	; always teach moves for certain Pokémon
	ld a, c
	cp MAHOGANY_TOWN
	jr z, .TeachMove ; assume this is for Explosion in TeamRocketBaseB1F
	cp UNION_CAVE
	jr z, .TeachMove ; assume this is a Lapras in UnionCaveB2F
	ld a, b
	cp SURF
	jr z, .TeachMove ; assume only Pikachu can learn Surf

	call Random
	add a
	ret nc
.TeachMove
	ld hl, wOTPartyMon1Moves + 1 ; second move
	ld a, [hl]
	and a
	jr z, .ok
	inc hl ; third move
	ld a, [hl]
	and a
	jr z, .ok
	inc hl ; fourth move
	ld a, [hl]
	and a
	jr z, .ok
	ld hl, wOTPartyMon1Moves ; first move
.ok
	ld a, b
	ld [hl], a

	; assume only Pikachu can learn Fly
	cp FLY
	jr z, .UseFlyingPikachu
	ret

.inc3andloop
	inc hl
.inc2andloop
	inc hl
.inc1andloop
	inc hl
	jr .loop

.UseFlyingPikachu
	ld a, [wOTPartyMon1Form]
	and ~FORM_MASK
	or PIKACHU_FLY_FORM
	ld [wCurForm], a
	ld [wOTPartyMon1Form], a
	ld [wEnemyMonForm], a
	ret

GiveWildEggMoves:
; Wild Pokémon have a 10% chance to know two of their egg moves,
; and a 15% chance to know exactly one (75% chance of none).
; Evolved species use their base form's egg moves (see EggSpeciesMovesPointers).
; Egg moves fill empty move slots first; if all four are taken, the oldest
; move is shifted out, like moves inherited through breeding.
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	ret z

	ld a, 20
	call BattleRandomRange
	cp 5
	ret nc ; 75%: no egg moves
	cp 2
	ld d, 1 ; 15%: one egg move
	jr nc, .got_count
	inc d ; 10%: two egg moves
.got_count

	; hl = egg move list (after its species/form header)
	push de
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	call GetSpeciesAndFormIndex
	ld hl, EggSpeciesMovesPointers
	add hl, bc
	add hl, bc
	ld a, BANK(EggSpeciesMovesPointers)
	call GetFarWord
	inc hl
	inc hl
	pop de

	; e = number of egg moves
	push hl
	ld e, 0
.count_loop
	ld a, BANK(EggSpeciesMoves)
	call GetFarByte
	inc a
	jr z, .counted
	inc e
	inc hl
	jr .count_loop
.counted
	pop hl
	ld a, e
	and a
	ret z ; no egg moves

.give_loop
	; pick a random starting index, then take the first egg move from there
	; (wrapping around) that the Pokémon doesn't already know
	push hl
	push de
	ld a, e
	call BattleRandomRange
	pop de
	ld c, a ; c = current index
	ld b, e ; b = egg moves left to check
.find_loop
	pop hl
	push hl
	push bc
	ld b, 0
	add hl, bc
	ld a, BANK(EggSpeciesMoves)
	call GetFarByte
	pop bc
	push af
	call .KnowsMove
	jr nz, .new_move
	pop af
	inc c
	ld a, c
	cp e
	jr c, .no_wrap
	ld c, 0
.no_wrap
	dec b
	jr nz, .find_loop
	; it already knows every egg move
	pop hl
	ret

.new_move
	pop af
	call .AddMove
	pop hl
	dec d
	jr nz, .give_loop
	ret

.KnowsMove:
; Return z if the wild Pokémon already knows move a
	push hl
	push bc
	ld c, a
	ld hl, wOTPartyMon1Moves
	ld b, NUM_MOVES
.knows_loop
	ld a, [hli]
	cp c
	jr z, .knows_done
	dec b
	jr nz, .knows_loop
	inc b ; nz
.knows_done
	pop bc
	pop hl
	ret

.AddMove:
; Put move a in the first empty slot, or shift out the oldest move
	push de
	push af
	ld hl, wOTPartyMon1Moves
	ld b, NUM_MOVES
.slot_loop
	ld a, [hli]
	and a
	jr z, .got_slot
	dec b
	jr nz, .slot_loop
	ld bc, NUM_MOVES - 1
	ld hl, wOTPartyMon1Moves + 1
	ld de, wOTPartyMon1Moves
	rst CopyBytes ; hl = wOTPartyMon1Moves + NUM_MOVES
.got_slot
	dec hl
	pop af
	ld [hl], a
	pop de
	ret

INCLUDE "data/pokemon/unique_wild_moves.asm"
