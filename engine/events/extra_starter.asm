; The starter Poke Balls in Elm's Lab.
; The three on the big table each offer the starters of one type, from
; TypeStarterMons, and the fire one also offers BonusFireStarterMon.
; The extra one on the small table offers NUM_EXTRA_STARTER_CHOICES Pokemon picked from ExtraStarterMons.
; The picks are seeded by the player's trainer ID and secret ID, so they stay
; the same for a save file (closing the menu or resetting does not re-roll).

INCLUDE "data/pokemon/extra_starters.asm"
INCLUDE "data/pokemon/type_starters.asm"

ExtraStarterMenu:
; Show the choices of the ball given by hScriptVar (a STARTERS_* constant).
; Return hScriptVar = TRUE and hScriptVar+1 = table index if one was chosen,
; or hScriptVar = FALSE if cancelled.
	ldh a, [hScriptVar]
	and a
	assert STARTERS_EXTRA == 0
	push af
	call z, ExtraStarter_BuildList
	pop af
	call nz, TypeStarter_BuildList
	call LoadStandardMenuHeader
	xor a
	ld [wMenuScrollPosition], a
	ld hl, .MenuHeader
	call CopyMenuHeader
	ld a, 1
	ld [wMenuCursorBuffer], a
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call InitScrollingMenu
	call UpdateSprites
	call ScrollingMenu
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .cancel
	ld a, [wMenuSelection]
	cp -1
	jr z, .cancel
	dec a
	ldh [hScriptVar+1], a
	call ExitMenu
	ld a, TRUE
	ldh [hScriptVar], a
	ret

.cancel
	call ExitMenu
	xor a
	ldh [hScriptVar], a
	ret

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 5, 1, 18, 10
	dw .MenuData
	db 1 ; default option

	db 0

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS ; flags
	db 4, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wExtraStarterCount
	dba ExtraStarter_PlaceMenuName
	dba NULL
	dba NULL

ExtraStarter_PlaceMenuName:
; Print the species name, with its regional form on the line below.
	ld a, [wMenuSelection]
	cp -1
	jr z, .cancel
	push de
	dec a
	call ExtraStarter_GetMon
	push bc
	call ExtraStarter_GetName
	pop bc
	pop hl
	push hl
	push bc
	rst PlaceString
	pop bc
	pop hl
	ld a, b
	and FORM_MASK
	ld de, .Alolan
	cp ALOLAN_FORM
	jr z, .region
	ld de, .Galarian
	cp GALARIAN_FORM
	jr z, .region
	ld de, .Hisuian
	cp HISUIAN_FORM
	jr z, .region
	ld de, .Paldean
	cp PALDEAN_FORM
	ret nz
.region
	ld bc, SCREEN_WIDTH + 1
	add hl, bc
	rst PlaceString
	ret

.cancel
	ld h, d
	ld l, e
	ld de, .CancelString
	rst PlaceString
	ret

.CancelString: db "Cancel@"
.Alolan:       db "Alolan@"
.Galarian:     db "Galarian@"
.Hisuian:      db "Hisuian@"
.Paldean:      db "Paldean@"

ExtraStarterPokepic:
; Show the chosen Pokemon's picture, play its cry,
; and put its name in wStringBuffer3.
	ldh a, [hScriptVar+1]
	call ExtraStarter_GetMon
	push bc
	call ExtraStarter_GetName
	ld h, d
	ld l, e
	ld de, wStringBuffer3
	ld bc, MON_NAME_LENGTH
	rst CopyBytes
	pop bc
	ld a, c
	ld [wCurPartySpecies], a
	ld a, b
	ld [wCurForm], a
	push bc
	farcall Pokepic
	pop bc
	jmp PlayMonCry

GiveExtraStarter:
; Give the chosen Pokemon at level 5 holding an Oran Berry, like the
; other starters. Returns givepoke's result in hScriptVar.
	ldh a, [hScriptVar+1]
	call ExtraStarter_GetMon
	ld a, c
	ld [wCurPartySpecies], a
	ld a, b
	ld [wCurForm], a
	ld a, 5
	ld [wCurPartyLevel], a
	ld a, ORAN_BERRY
	ld [wCurItem], a
	ld a, POKE_BALL
	ld [wGiftMonBall], a
	xor a
	ld [wCurPlayerMove], a
	ld b, a
	farcall GivePoke
	ld a, b
	ldh [hScriptVar], a
	ret

ExtraStarter_GetMon:
; Return species c and form b for index a of ExtraStarterMons, which
; continues into TypeStarterMons and BonusFireStarterMon.
	ld hl, ExtraStarterMons
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld c, a
	ld b, [hl]
	ret

ExtraStarter_GetName:
; Return de = name of species c, form b.
	ld hl, wNamedObjectIndex
	ld a, c
	ld [hli], a
	ld [hl], b
	jmp GetPokemonName

TypeStarter_BuildList:
; Fill wExtraStarterCount/wExtraStarterItems with the indexes (+1) of the
; starters of type a (STARTERS_FIRE, STARTERS_WATER or STARTERS_GRASS).
	ld c, a
	push af
	ld a, NUM_EXTRA_STARTER_MONS + 1 - NUM_TYPE_STARTER_CHOICES
.type_loop
	add NUM_TYPE_STARTER_CHOICES
	dec c
	jr nz, .type_loop
	ld hl, wExtraStarterCount
	ld c, NUM_TYPE_STARTER_CHOICES
	ld [hl], c ; no-optimize *hl++|*hl-- = b|c|d|e (a is the first index)
	inc hl
.loop
	ld [hli], a
	inc a
	dec c
	jr nz, .loop
	pop af
	cp STARTERS_FIRE
	jr nz, .done
	ld a, (BonusFireStarterMon - ExtraStarterMons) / 2 + 1
	ld [hli], a
	ld a, NUM_TYPE_STARTER_CHOICES + 1
	ld [wExtraStarterCount], a
.done
	ld [hl], -1
	ret

ExtraStarter_BuildList:
; Fill wExtraStarterCount/wExtraStarterItems with NUM_EXTRA_STARTER_CHOICES
; different ExtraStarterMons indexes (+1, so none is 0 or -1).
	; seed = player ID ^ secret ID (never 0)
	ld hl, wPlayerID
	ld a, [hli]
	ld d, a
	ld e, [hl]
	ld hl, wSecretID
	ld a, [hli]
	xor d
	ld d, a
	ld a, [hl]
	xor e
	ld e, a
	or d
	jr nz, .seeded
	inc e
.seeded
	ld hl, wExtraStarterCount
	ld a, NUM_EXTRA_STARTER_CHOICES
	ld [hli], a
	ld c, 0 ; picks so far
.loop
	push hl
	call .Xorshift
	call .ModNumMons
	inc a
	ld b, a
	; reject a pick we already have
	ld hl, wExtraStarterItems
	ld a, c
	and a
	jr z, .unique
	push bc
.dup_check
	ld a, [hli]
	cp b
	jr z, .duplicate
	dec c
	jr nz, .dup_check
	pop bc
.unique
	pop hl
	ld a, b
	ld [hli], a
	inc c
	ld a, c
	cp NUM_EXTRA_STARTER_CHOICES
	jr c, .loop
	ld [hl], -1
	ret

.duplicate
	pop bc
	pop hl
	jr .loop

.Xorshift:
; de = xorshift16(de) (shifts 7, 9, 8). Clobbers a and b.
	; de ^= de << 7
	ld a, d
	rrca
	and $80
	ld b, a
	ld a, e
	srl a
	or b
	xor d
	ld d, a
	ld a, e
	rrca
	and $80
	xor e
	ld e, a
	; de ^= de >> 9
	ld a, d
	srl a
	xor e
	ld e, a
	; de ^= de << 8
	xor d
	ld d, a
	ret

.ModNumMons:
; a = de % NUM_EXTRA_STARTER_MONS
	push bc
	ld h, d
	ld l, e
	ld bc, -NUM_EXTRA_STARTER_MONS
.mod_loop
	add hl, bc
	jr c, .mod_loop
	ld bc, NUM_EXTRA_STARTER_MONS
	add hl, bc
	ld a, l
	pop bc
	ret
