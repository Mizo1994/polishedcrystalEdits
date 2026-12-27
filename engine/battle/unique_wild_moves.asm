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

EnsureWildSignatureMove:
; Egg moves and unique wild moves may have replaced a signature move.
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	ld de, wOTPartyMon1Moves
	; fallthrough

EnsureSignatureMove:
; Make sure that a Pikachu variant (species c, form b) knows its signature move,
; in the moves at de. It goes in the first empty slot, or else in the second one,
; since CheckUniqueWildMove uses the first. Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, c
	cp LOW(PIKACHU)
	jr nz, .done
	assert !HIGH(PIKACHU)
	ld a, b
	and EXTSPECIES_MASK
	jr nz, .done
	ld a, b
	and FORM_MASK
	ld b, a
	ld hl, PikachuSignatureMoves
.find_form
	ld a, [hli]
	and a
	jr z, .done
	cp b
	ld a, [hli]
	jr nz, .find_form
	ld b, a ; b = signature move

	ld h, d
	ld l, e
	ld c, NUM_MOVES
.check_known
	ld a, [hli]
	cp b
	jr z, .done
	dec c
	jr nz, .check_known

	ld h, d
	ld l, e
	ld c, NUM_MOVES
.find_empty
	ld a, [hl]
	and a
	jr z, .got_slot
	inc hl
	dec c
	jr nz, .find_empty
	ld h, d
	ld l, e
	inc hl
.got_slot
	ld [hl], b
.done
	jmp PopBCDEHL

PikachuSignatureMoves:
	db PIKACHU_FLY_FORM,       DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall
	db PIKACHU_SURF_FORM,      FLASH_CANNON  ; Splishy Splash
	db PIKACHU_ROCK_STAR_FORM, AIR_SLASH     ; Baddy Bad
	db PIKACHU_BELLE_FORM,     POWER_GEM     ; Freezy Frost
	db PIKACHU_PHD_FORM,       EXTRASENSORY  ; Glitzy Glow
	db PIKACHU_LIBRE_FORM,     CLOSE_COMBAT
	db PIKACHU_POP_STAR_FORM,  STRANGE_STEAM ; Sparkly Swirl
	db 0

GiveWildEggMoves:
; Wild Pokémon have a chance to know one of their egg moves.
; Egg moves fill empty move slots first; if all four are taken, the oldest
; move is shifted out, like moves inherited through breeding.
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	ret z
	call PickRandomEggMove
	ret z

; Put move a in the first empty slot, or shift out the oldest move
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
	ret

PickStarterEggMove:
; The Johto and Kanto starters have the same chance as wild Pokémon to know one
; of their egg moves. Set wCurPlayerMove to it for GivePoke, or to NO_MOVE.
; Uses wOTPartyMon1Moves as scratch space, since GivePoke overwrites it anyway.
	xor a
	ld [wEvolutionOldSpecies], a
	ld hl, wOTPartyMon1Moves
	ld d, h
	ld e, l
rept NUM_MOVES - 1
	ld [hli], a
endr
	ld [hl], a
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	farcall FillMoves
	call EnsureSignatureMove
	call PickRandomEggMove
	ld [wCurPlayerMove], a
	ret

PickRandomEggMove:
; Return a = a random egg move with a 15% chance, or NO_MOVE (and z) otherwise.
; It is never a move that is already in wOTPartyMon1Moves.
; Evolved species use their base form's egg moves (see EggSpeciesMovesPointers).
	ld a, 20
	call BattleRandomRange
	cp 3
	jr nc, .none ; 17/20 = 85%: no egg move

	; hl = egg move list (after its species/form header)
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

	; pick a random starting index, then take the first egg move from there
	; (wrapping around) that the Pokémon doesn't already know
	push hl
	push de
	call BattleRandomRange
	pop de
	pop hl
	ld c, a ; c = current index
	ld b, e ; b = egg moves left to check
.find_loop
	push hl
	push bc
	ld b, 0
	add hl, bc
	ld a, BANK(EggSpeciesMoves)
	call GetFarByte
	pop bc
	pop hl
	call .KnowsMove
	jr nz, .new_move
	inc c
	ld a, c
	cp e
	jr c, .no_wrap
	ld c, 0
.no_wrap
	dec b
	jr nz, .find_loop
	; it already knows every egg move
.none
	xor a
	ret

.new_move
	and a ; nz
	ret

.KnowsMove:
; Return z if wOTPartyMon1Moves already has move a. Preserves a.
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
	ld a, c
	pop bc
	pop hl
	ret

INCLUDE "data/pokemon/unique_wild_moves.asm"
