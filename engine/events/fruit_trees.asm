DEF MIN_TREE_FRUIT EQU 2
DEF MAX_TREE_FRUIT EQU 6

FruitTreeScript::
	opentext
	farwritetext _FruitBearingTreeText
	promptbutton
	readmem wCurFruit
	callasm CheckFruitTree
	iffalsefwd PickBerryScript
	farwritetext _NothingHereText
	promptbutton
	checkitem MULCH
	iffalse_endtext
	farwritetext _WantToUseMulchText
	yesorno
	iffalse_endtext
	takeitem MULCH
	readmem wCurFruit
	callasm FertilizedFruitTree
	jumpthisopenedtext

	text_farend _UsedMulchText
PickBerryScript:
	readmem wCurFruit
	ifless NUM_APRICORNS+1, PickApricornScript
	getitemname USE_SCRIPT_VAR, STRING_BUFFER_3
	farwritetext _HeyItsFruitText
	callasm GiveTreeBerries
	iffalsefwd .packisfull
	pluralize wStringBuffer3
	promptbutton
	readmem wItemQuantityChangeBuffer
	ifequalfwd 1, .one_berry
	farwritetext _ObtainedSeveralFruitText
	sjumpfwd .continue
.one_berry
	farwritetext _ObtainedOneFruitText
.continue
	callasm .ShowBerryIcon
	callasm PickedFruitTree
	specialsound
	itemnotify
	closetext
	end

.packisfull
	promptbutton
	jumpthisopenedtext

	text_farend _FruitPackIsFullText
.ShowBerryIcon:
	ld a, [wCurFruit]
	push af
	call LoadItemIconForOverworld
	pop af
	farcall LoadItemIconPaletteFromA
	jmp PrintOverworldItemIcon

PickApricornScript:
	checkkeyitem APRICORN_BOX
	iffalse_jumpopenedtext NoApricornBoxText
	readmem wCurFruit
	callasm .GetApricornName
	farwritetext _HeyItsFruitText
	callasm GiveTreeApricorns
	iffalsefwd .packisfull
	pluralize wStringBuffer3
	promptbutton
	readmem wItemQuantityChangeBuffer
	ifequalfwd 1, .one_apricorn
	farwritetext _ObtainedSeveralFruitText
	sjumpfwd .continue
.one_apricorn
	farwritetext _ObtainedOneFruitText
.continue
	callasm .ShowApricornIcon
	callasm PickedFruitTree
	specialsound
	jumpthisopenedtext

	text_farend _PutAwayTheApricornText
.packisfull
	promptbutton
	jumpthisopenedtext

	text_farend _ApricornBoxIsFullText
.GetApricornName:
	ldh a, [hScriptVar]
	ld [wNamedObjectIndex], a
	call GetApricornName
	ld de, wStringBuffer1
	ld hl, wStringBuffer3
	jmp CopyName2

.ShowApricornIcon:
	ld a, [wCurFruit]
	push af
	call LoadApricornIconForOverworld
	pop af
	ld bc, ApricornIconPalettes - COLOR_SIZE * 2
	farcall LoadIconPalette
	jmp PrintOverworldItemIcon

CheckFruitTree:
	ld b, CHECK_FLAG
	call GetFruitTreeFlag
	ld a, c
	ldh [hScriptVar], a
	ret

PickedFruitTree:
	ld b, SET_FLAG
	jr GetFruitTreeFlag

FertilizedFruitTree:
	ld b, RESET_FLAG
GetFruitTreeFlag:
	push hl
	push de
	ld a, [wCurFruitTree]
	dec a
	ld e, a
	ld d, 0
	ld hl, wFruitTreeFlags
	call FlagAction
	pop de
	pop hl
	ret

GiveTreeBerries:
; Give 2 to 6 of wCurFruit, or as many as fit in the Bag.
; Returns the amount in wItemQuantityChangeBuffer, and success in hScriptVar.
	ld a, [wCurFruit]
	ld [wCurItem], a
	call RollTreeFruitCount
.loop
	ld hl, wNumItems
	call ReceiveItem
	ld a, TRUE
	jr c, .done
	ld hl, wItemQuantityChangeBuffer
	dec [hl]
	jr nz, .loop
	xor a ; FALSE
.done
	ldh [hScriptVar], a
	ret

GiveTreeApricorns:
; Give 2 to 6 of wCurFruit, or as many as fit in the Apricorn Box.
; Returns the amount in wItemQuantityChangeBuffer, and success in hScriptVar.
	call RollTreeFruitCount
	ld a, [wCurFruit]
	dec a
	ld c, a
	ld b, 0
	ld hl, wApricorns
	add hl, bc
	ld a, 99
	sub [hl]
	jr z, .done ; FALSE
	ld b, a ; free space
	ld a, [wItemQuantityChangeBuffer]
	cp b
	jr c, .got_count
	ld a, b
	ld [wItemQuantityChangeBuffer], a
.got_count
	add [hl]
	ld [hl], a
	ld a, TRUE
.done
	ldh [hScriptVar], a
	ret

RollTreeFruitCount:
	ld a, MAX_TREE_FRUIT - MIN_TREE_FRUIT + 1
	call RandomRange
	add MIN_TREE_FRUIT
	ld [wItemQuantityChangeBuffer], a
	ret

NoApricornBoxText:
	text_farend _NoApricornBoxText
