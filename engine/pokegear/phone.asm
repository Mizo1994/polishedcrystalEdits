PokegearPhone_Init:
	ld hl, wJumptableIndex
	inc [hl]
	xor a
	ld [wPokegearPhoneScrollPosition], a
	ld [wPokegearPhoneCursorPosition], a
	ld [wPokegearPhoneSelectedPerson], a
	ld [wPokegearPhonePortraitPending], a

	ld hl, wPhoneList
	ld b, wPhoneListEnd - wPhoneList
	call CountSetBits
	dec a
	ld [wPokegearPhoneMaxContact], a

	call PokegearPhone_LoadPortraitGFX
	call InitPokegearTilemap
	; The phone's palettes replace some of the town map's, so load them
	; once the previous card is off the screen.
	call PokegearPhone_LoadPalettes
	jmp ExitPokegearRadio_HandleMusic

PokegearPhone_Joypad:
	; Wait until the player stops scrolling to load the portrait.
	ldh a, [hJoyDown]
	and PAD_CTRL_PAD
	call z, PokegearPhone_ShowPendingPortrait
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .b
	ld a, [hl]
	and PAD_A
	jr nz, .a
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	ld a, [hl]
	and PAD_RIGHT
	jr nz, .right
	jmp PokegearPhone_GetDPad

.left
	ld a, [wPokegearFlags]
	bit POKEGEAR_MAP_CARD_F, a
	jr z, .no_map
	lb bc, POKEGEARCARD_MAP, POKEGEARSTATE_MAPCHECKREGION
	jr .switch_page

.no_map
	lb bc, POKEGEARCARD_CLOCK, POKEGEARSTATE_CLOCKINIT
	jr .switch_page

.right
	ld a, [wPokegearFlags]
	bit POKEGEAR_RADIO_CARD_F, a
	ret z
	lb bc, POKEGEARCARD_RADIO, POKEGEARSTATE_RADIOINIT
.switch_page
	jmp Pokegear_SwitchPage

.b
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

.a
	call PokegearPhone_GetCellNumber
	ld a, c
	and a
	ret z
	ld [wPokegearPhoneSelectedPerson], a
	call PokegearPhone_ShowPendingPortrait
	call PokegearPhoneContactSubmenu
	jr c, .quit_submenu
	ld hl, wJumptableIndex
	inc [hl]
	ret

.quit_submenu
	ld a, POKEGEARSTATE_PHONEJOYPAD
	ld [wJumptableIndex], a
	ret

PokegearPhone_MakePhoneCall:
	call GetMapPhoneService
	and a
	jr nz, .no_service
	ld hl, wOptions1
	res NO_TEXT_SCROLL, [hl]
	xor a
	ldh [hInMenu], a
	ld de, SFX_CALL
	call PlaySFX
	ld hl, .dotdotdot
	call PrintText
	call WaitSFX
	ld de, SFX_CALL
	call PlaySFX
	ld hl, .dotdotdot
	call PrintText
	call WaitSFX
	ld a, [wPokegearPhoneSelectedPerson]
	ld b, a
	call MakePhoneCallFromPokegear
	ld c, 10
	call DelayFrames
	ld hl, wOptions1
	set NO_TEXT_SCROLL, [hl]
	ld a, $1
	ldh [hInMenu], a
	ld hl, wJumptableIndex
	inc [hl]
	ret

.no_service
	call Phone_NoSignal
	ld hl, .OutOfServiceArea
	call PrintText
	ld a, POKEGEARSTATE_PHONEJOYPAD
	ld [wJumptableIndex], a
	jmp PokegearPhone_Refresh

.dotdotdot
	;
	text_farend _GearEllipseText
.OutOfServiceArea:
	; You're out of the service area.
	text_farend _GearOutOfServiceText
PokegearPhone_FinishPhoneCall:
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B
	ret z
	call HangUp
	ld a, POKEGEARSTATE_PHONEJOYPAD
	ld [wJumptableIndex], a
	jmp PokegearPhone_Refresh

PokegearPhone_GetDPad:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .down
	ret

.up
	ld hl, wPokegearPhoneCursorPosition
	ld a, [hl]
	and a
	jr z, .scroll_page_up
	dec [hl]
	jr .done_joypad_same_page

.scroll_page_up
	ld hl, wPokegearPhoneScrollPosition
	ld a, [hl]
	and a
	ret z
	dec [hl]
	jr .done_joypad_update_page

.down
	ld hl, wPokegearPhoneCursorPosition
	ld a, [wPokegearPhoneMaxContact]
	ld b, a
	ld a, [wPokegearPhoneScrollPosition]
	add [hl]
	cp b
	ret nc
	ld a, [hl]
	cp PHONE_DISPLAY_HEIGHT - 1
	jr nc, .scroll_page_down
	inc [hl]
	jr .done_joypad_same_page

.scroll_page_down
	ld hl, wPokegearPhoneScrollPosition
	ld a, [wNumSetBits]
	sub PHONE_DISPLAY_HEIGHT
	ret c
	cp [hl]
	ret z
	inc [hl]
	jr .done_joypad_update_page

.done_joypad_same_page
	call PokegearPhone_SetPortraitPending
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call PokegearPhone_UpdateCursor
	call PokegearPhone_DrawPortrait
	call PokegearPhone_DrawContactInfo
	jr PokegearPhone_ApplyHighlightedPage

.done_joypad_update_page
	call PokegearPhone_SetPortraitPending
	; fallthrough
PokegearPhone_Refresh:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call PokegearPhone_DrawPage
	; fallthrough
PokegearPhone_ApplyHighlightedPage:
	call PokegearPhone_SetAttrs
	; fallthrough
PokegearPhone_ApplyPage:
; Copy the tiles, attributes, and any new palettes to the screen together.
	ld b, MAPS_COPY_USE_CUR_PAL_SETTING
	call SafeCopyTilemapAtOnce
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

PokegearPhone_DrawPage:
; Draw the contact list, the portrait, and the selected contact's info.
	call PokegearPhone_DrawList
	call PokegearPhone_DrawPortrait
	jmp PokegearPhone_DrawContactInfo

PokegearPhone_DrawList:
	hlcoord PHONE_LIST_X, PHONE_PANEL_Y
	lb bc, PHONE_PANEL_HEIGHT, PHONE_PORTRAIT_PANEL_X - PHONE_LIST_X
	call ClearBox
	ld a, [wPokegearPhoneScrollPosition]
	ld e, a
	xor a
	ld [wPokegearPhoneLoadNameBuffer], a
.loop
	push de
	call PokegearPhone_GetCellNumberFromE
	ld a, c
	and a
	jr z, .no_more_contacts
	push bc
	hlcoord PHONE_LIST_X + 2, PHONE_LIST_Y
	ld a, [wPokegearPhoneLoadNameBuffer]
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	pop bc
	push bc
	push hl
	call PokegearPhone_PlaceContactName
	pop hl
	pop bc
	dec hl
	ld a, c
	call PlacePhoneContactRematchMark
	pop de
	inc e
	ld hl, wPokegearPhoneLoadNameBuffer
	inc [hl]
	ld a, [hl]
	cp PHONE_DISPLAY_HEIGHT
	jr c, .loop
	jr PokegearPhone_UpdateCursor

.no_more_contacts
	pop de
	; fallthrough
PokegearPhone_UpdateCursor:
	hlcoord PHONE_LIST_X, PHONE_LIST_Y
	lb bc, PHONE_DISPLAY_HEIGHT, 1
	call ClearBox
	ld a, '▶'
	; fallthrough
PokegearPhone_PlaceCursorChar:
	push af
	hlcoord PHONE_LIST_X, PHONE_LIST_Y
	ld a, [wPokegearPhoneCursorPosition]
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	pop af
	ld [hl], a
	ret

PokegearPhone_PlaceContactName:
; Place the name of phone contact c at hl.
	ld a, c
	call GetCallerTrainerClass
	ld a, c
	and a
	push hl
	jr z, .not_trainer
	farcall GetTrainerName
	pop hl
	rst PlaceString
	ret

.not_trainer
	call PokegearPhone_GetNonTrainerInfo
	ld a, [hli]
	ld d, [hl]
	ld e, a
	pop hl
	rst PlaceString
	ret

PokegearPhone_GetNonTrainerInfo:
; Return hl = NonTrainerContactInfo entry for PHONECONTACT_* constant b.
	ld a, b
	ld hl, NonTrainerContactInfo
	ld bc, NONTRAINER_CONTACT_INFO_SIZE
	rst AddNTimes
	ret

INCLUDE "data/phone/non_trainer_info.asm"

PokegearPhone_DrawContactInfo:
; Fill the bottom box with the selected contact's status, class, and location.
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	call PokegearPhone_GetCellNumber
	ld a, c
	and a
	ret z

	push bc
	hlcoord 1, 13
	call PlacePhoneContactRematchMark
	pop bc
	push bc
	call .GetStatusString
	hlcoord 3, 13
	rst PlaceString
	pop bc

	push bc
	ld a, c
	call GetCallerTrainerClass
	ld a, c
	and a
	jr z, .not_trainer
	ld [wNamedObjectIndex], a
	call GetTrainerClassName
	jr .got_class

.not_trainer
	call PokegearPhone_GetNonTrainerInfo
	inc hl
	inc hl
	ld a, [hli]
	ld d, [hl]
	ld e, a
.got_class
	hlcoord 1, 15
	rst PlaceString
	pop bc

	ld a, c
	ld hl, PhoneContacts + PHONE_CONTACT_MAP_GROUP
	ld bc, PHONE_CONTACT_SIZE
	rst AddNTimes
	ld a, [hli]
	cp GROUP_N_A
	ret z
	ld b, a
	ld c, [hl]
	call GetWorldMapLocation
	ld e, a
	farcall GetLandmarkName
	ld de, wStringBuffer1
	hlcoord 1, 16
	rst PlaceString
	ret

.GetStatusString:
; Return de = the meaning of the mark placed for contact c.
	lda_coord 1, 13
	ld de, .GoodDayString
	cp '★'
	ret z
	ld de, .NoMarkString
	cp '!'
	ret nz
	ld de, .GiftString
	ld a, c
	cp PHONE_POKEFAN_BEVERLY
	ret z
	cp PHONE_POKEFANM_DEREK
	ret z
	ld de, .RematchString
	ret

.RematchString:
	db "Wants a rematch@"
.GiftString:
	db "Has a gift@"
.GoodDayString:
	db "Good day to call@"
.NoMarkString:
	db "Call for a chat@"

PokegearPhone_SetPortraitPending:
	ld a, TRUE
	ld [wPokegearPhonePortraitPending], a
	ret

PokegearPhone_ShowPendingPortrait:
	ld a, [wPokegearPhonePortraitPending]
	and a
	ret z
	call PokegearPhone_LoadPortraitGFX
	xor a
	ld [wPokegearPhonePortraitPending], a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call PokegearPhone_DrawPortrait
	call PokegearPhone_LoadPalettes
	jmp PokegearPhone_ApplyPage

PokegearPhone_DrawPortrait:
; Draw the selected contact's portrait, or an empty panel if it isn't loaded.
	hlcoord PHONE_PORTRAIT_PANEL_X, PHONE_PANEL_Y
	lb bc, PHONE_PANEL_HEIGHT, PHONE_PORTRAIT_PANEL_WIDTH
	call ClearBox
	ld a, [wPokegearPhonePortraitPending]
	and a
	ret nz
	call PokegearPhone_GetPortraitClass
	and a
	ret z
	xor a
	ldh [hGraphicStartTile], a
	ld [wBoxAlignment], a
	hlcoord PHONE_PORTRAIT_PANEL_X + 1, PHONE_PANEL_Y + PHONE_PANEL_HEIGHT - 7
	lb bc, 7, 7
	farjp PlaceGraphic

PokegearPhone_GetPortraitClass:
; Return a = trainer class whose pic shows the selected contact, 0 for none.
	call PokegearPhone_GetCellNumber
	ld a, c
	and a
	ret z
	call GetCallerTrainerClass
	ld a, c
	and a
	ret nz
	call PokegearPhone_GetNonTrainerInfo
	ld bc, NONTRAINER_CONTACT_INFO_PIC
	add hl, bc
	ld a, [hl]
	ret

PokegearPhone_LoadPortraitGFX:
; Load the selected contact's trainer pic to VRAM bank 1.
	call PokegearPhone_GetPortraitClass
	and a
	ret z
	dec a
	ld hl, TrainerPicPointers
	ld bc, 3
	rst AddNTimes
	ld a, BANK(TrainerPicPointers)
	call GetFarByte
	ld b, a
	inc hl
	ld a, BANK(TrainerPicPointers)
	call GetFarWord
	call FarDecompressWRA6InB
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a ; VBlank must not write tiles while in bank 1
	inc a
	ldh [rVBK], a
	ld de, wDecompressScratch
	ld hl, vTiles5 tile 0
	ld c, 7 * 7
	call Request2bppInWRA6
	xor a
	ldh [rVBK], a
	ret

PokegearPhone_LoadPalettes:
	call PokegearPhone_GetPortraitClass
	ld e, a
	farjp LoadPokegearPhonePalettes

PokegearPhone_SetAttrs:
; Set the attributes of the phone card, highlighting the selected contact.
	call PokegearPhone_SetPlainAttrs
	hlcoord PHONE_LIST_X + 1, PHONE_LIST_Y, wAttrmap
	ld a, [wPokegearPhoneCursorPosition]
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ld a, PAL_PHONE_HIGHLIGHT
	ld bc, PHONE_PORTRAIT_PANEL_X - (PHONE_LIST_X + 1)
	rst ByteFill
	; the contact info also shows the mark
	hlcoord 1, 13
	jr PokegearPhone_SetMarkAttr

PokegearPhone_SetPlainAttrs:
; Set the attributes of the phone card, with nothing highlighted
; so that menus and text can be drawn over the list and the bottom box.
	hlcoord PHONE_LIST_X, PHONE_PANEL_Y, wAttrmap
	lb bc, PHONE_PANEL_HEIGHT, PHONE_PORTRAIT_PANEL_X - PHONE_LIST_X
	xor a
	call FillBoxWithByte
	hlcoord PHONE_PORTRAIT_PANEL_X, PHONE_PANEL_Y, wAttrmap
	lb bc, PHONE_PANEL_HEIGHT, PHONE_PORTRAIT_PANEL_WIDTH
	ld a, PAL_PHONE_PORTRAIT | BG_BANK1
	call FillBoxWithByte
	hlcoord 0, 12, wAttrmap
	ld bc, 6 * SCREEN_WIDTH
	xor a
	rst ByteFill
	hlcoord PHONE_LIST_X + 1, PHONE_LIST_Y
	ld b, PHONE_DISPLAY_HEIGHT
.loop
	push bc
	push hl
	call PokegearPhone_SetMarkAttr
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .loop
	ret

PokegearPhone_SetMarkAttr:
; Color the rematch mark at hl in wTilemap.
	ld a, [hl]
	ld bc, wAttrmap - wTilemap
	add hl, bc
	cp '!'
	ld b, PAL_PHONE_READY_MARK
	jr z, .got_pal
	cp '★'
	ld b, PAL_PHONE_DAY_MARK
	ret nz
.got_pal
	ld [hl], b
	ret

PokegearPhone_DeletePhoneNumber:
	call PokegearPhone_GetCellNumber
	call DelCellNum
	ld hl, wPokegearPhoneMaxContact
	dec [hl]
; Check if scroll position should be decremented as a result
	ld hl, wNumSetBits
	dec [hl]
	ld a, [wPokegearPhoneScrollPosition]
	and a
	jr z, .not_scrolled
	add PHONE_DISPLAY_HEIGHT - 1 ; assume cursor position is at the bottom for this calculation
	cp [hl]
	ret c
	sub PHONE_DISPLAY_HEIGHT
	ld [wPokegearPhoneScrollPosition], a
	ret

.not_scrolled
; Move the cursor up if it was on the last contact
	ld a, [wPokegearPhoneCursorPosition]
	cp [hl]
	ret c
	and a
	ret z
	dec a
	ld [wPokegearPhoneCursorPosition], a
	ret

PokegearPhone_GetCellNumber:
; Returns nth contact from wPhoneList in c, c=0 for invalid contact
; Input: wPokegearPhoneCursorPosition + wPokegearPhoneCursorPosition
	ld a, [wPokegearPhoneScrollPosition]
	ld e, a
	ld a, [wPokegearPhoneCursorPosition]
	add e
	ld e, a
	;fallthrough
PokegearPhone_GetCellNumberFromE:
; Returns e-th contact from wPhoneList in c, c=0 for invalid contact
; Input: e
	inc e
	call PokegearPhone_CountSetBits
	cp e ; result is returned in a
	ld c, 0
	ret c
.loop
	inc c
	call CheckCellNum
	jr z, .loop
	dec e
	jr nz, .loop
	ret

PokegearPhone_CountSetBits:
; Returns result in wNumSetBits
	ld hl, wPhoneList
	ld b, wPhoneListEnd - wPhoneList
	jmp CountSetBits

PokegearPhoneContactSubmenu:
	call PokegearPhone_GetCellNumber
	call CheckCanDeletePhoneNumber
	ld a, c
	and a
	jr z, .cant_delete
	ld hl, .CallDeleteCancelJumptable
	ld de, .CallDeleteCancelStrings
	jr .got_menu_data

.cant_delete
	ld hl, .CallCancelJumptable
	ld de, .CallCancelStrings
.got_menu_data
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	push hl
	push de
	hlcoord 0, 12
	lb bc, 4, 18
	call Textbox
	pop de
	push de
	inc de
	hlcoord 3, 13
	rst PlaceString
	ld a, '▷'
	call PokegearPhone_PlaceCursorChar
	call PokegearPhone_SetPlainAttrs
	pop de
	xor a
	ld [wPokegearPhoneSubmenuCursor], a
	call .UpdateCursor
	push de
	call PokegearPhone_ApplyPage
	pop de
.loop
	push de
	call JoyTextDelay
	pop de
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_UP
	jr nz, .d_up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .d_down
	ld a, [hl]
	and PAD_A | PAD_B
	jr nz, .a_b
	call DelayFrame
	jr .loop

.d_up
	ld hl, wPokegearPhoneSubmenuCursor
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
	call .UpdateCursor
	jr .loop

.d_down
	ld a, [de] ; number of options
	ld hl, wPokegearPhoneSubmenuCursor
	dec a
	cp [hl]
	jr z, .loop
	inc [hl]
	call .UpdateCursor
	jr .loop

.a_b
	pop hl
	ldh a, [hJoyPressed]
	and PAD_B
	jr nz, .Cancel
	ld a, [wPokegearPhoneSubmenuCursor]
	jmp JumpTable

.Delete:
	ld hl, PokegearText_DeleteStoredNumber
	call MenuTextbox
	call YesNoBox
	call ExitMenu
	jr c, .Cancel
	call PokegearPhone_DeletePhoneNumber
	call PokegearPhone_SetPortraitPending
.Cancel:
	call PokegearPhone_Refresh
	scf
	ret

.Call:
	and a
	ret

.UpdateCursor:
	hlcoord 2, 13
	lb bc, 4, 1
	call ClearBox
	hlcoord 2, 13
	ld a, [wPokegearPhoneSubmenuCursor]
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ld [hl], '▶'
	ret

.CallDeleteCancelStrings:
	db 3 ; options
	text "Call"
	next1 "Delete"
	next1 "Cancel"
	done

.CallDeleteCancelJumptable:
	dw .Call
	dw .Delete
	dw .Cancel

.CallCancelStrings:
	db 2 ; options
	text "Call"
	next1 "Cancel"
	done

.CallCancelJumptable:
	dw .Call
	dw .Cancel
