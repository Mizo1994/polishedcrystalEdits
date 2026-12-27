LoadBattleFrame::
; Reload the top border of the textbox frame without its blank top rows,
; so that backpics stand on the battle textbox instead of floating above it.
DEF NUM_BATTLE_FRAME_SRC_TILES EQU 5 ; ┌─┐│┃
DEF NUM_BATTLE_FRAME_TILES     EQU 3 ; ┌─┐
	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a

	ld a, [wTextboxFrame]
	ld bc, TEXTBOX_FRAME_TILES * TILE_1BPP_SIZE
	ld hl, Frames
	rst AddNTimes
	ld de, wDecompressScratch
	ld bc, NUM_BATTLE_FRAME_SRC_TILES * TILE_1BPP_SIZE
	ld a, BANK(Frames)
	call FarCopyBytes

	; c = number of rows that are blank in all three top tiles
	ld hl, wDecompressScratch
	ld c, 0
.count_loop
	push hl
	ld de, TILE_1BPP_SIZE
	ld a, [hl]
	add hl, de
	or [hl]
	add hl, de
	or [hl]
	pop hl
	jr nz, .got_count
	inc hl
	inc c
	jr .count_loop
.got_count
	ld a, c
	and a
	jr z, .done

	ld hl, wDecompressScratch
	ld de, wDecompressScratch + NUM_BATTLE_FRAME_SRC_TILES * TILE_1BPP_SIZE
	ld b, 3 * TILE_1BPP_SIZE ; from ┌ to │
	call .RaiseTile
	ld b, 0 ; nothing is below ─
	call .RaiseTile
	ld b, 2 * TILE_1BPP_SIZE ; from ┐ to ┃
	call .RaiseTile

	ld hl, vTiles0 tile '┌'
	ld de, wDecompressScratch + NUM_BATTLE_FRAME_SRC_TILES * TILE_1BPP_SIZE
	lb bc, BANK(@), NUM_BATTLE_FRAME_TILES
	call Get1bpp
.done
	pop af
	ldh [rWBK], a
	ret

.RaiseTile:
; Copy the 1bpp tile at hl to de without its top c rows. Fill the bottom c rows
; from the bottom of the tile b bytes after it, or with blank rows if b is 0.
; Advances hl and de to the next tile.
	push bc
	push hl
	ld b, 0
	add hl, bc
	ld a, TILE_1BPP_SIZE
	sub c
	ld c, a
	rst CopyBytes
	pop hl
	pop bc
	push bc
	push hl
	ld a, b
	and a
	jr z, .blank
	add TILE_1BPP_SIZE
	sub c
	ld b, 0
	push bc
	ld c, a
	add hl, bc
	pop bc
	rst CopyBytes
	jr .next
.blank
	ld [de], a
	inc de
	dec c
	jr nz, .blank
.next
	pop hl
	ld bc, TILE_1BPP_SIZE
	add hl, bc
	pop bc
	ret
