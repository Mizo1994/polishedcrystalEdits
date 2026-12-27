if !DEF(FAITHFUL)
ChooseHardGyms::
; The new game intro: set or reset HARD_GYMS_OPT.
	ld hl, .Text
	call PrintText
	ld hl, .MenuHeader
	call LoadMenuHeader
	call VerticalMenu
	call CloseWindow
	ld hl, wInitialOptions2
	res HARD_GYMS_OPT, [hl]
	ld a, [wMenuCursorY]
	dec a
	ret z ; Normal
	set HARD_GYMS_OPT, [hl]
	ret

.Text:
	text_farend _HardGymsText

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 11, 7, 19, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_NO_TOP_SPACING | STATICMENU_DISABLE_B ; flags
	db 2
	db "Normal@"
	db "Hard@"
endc
