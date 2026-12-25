DEF wCustomOutfitRGB EQUS "wStringBuffer4" ; red, green, blue (0-31)
DEF wCustomOutfitCursor EQUS "wStringBuffer4 + 3" ; 0-2
DEF wCustomOutfitHold EQUS "wStringBuffer4 + 4" ; frames left/right was held
DEF wCharacterPickerLocked EQUS "wStringBuffer4 + 5" ; nonzero for the stylist
DEF wOldPlayerLook EQUS "wStringBuffer3" ; the stylist: gender, skin tone, outfit color (2)

InitIntroGradient::
	; top stripe
	hlcoord 0, 0
	ld bc, SCREEN_WIDTH
	ld a, $70
	rst ByteFill
	; middle stripe
	; hlcoord 0, 1
	ld bc, SCREEN_WIDTH
	ld a, $71
	rst ByteFill
	; bottom stripe
	; hlcoord 0, 2
	ld bc, SCREEN_WIDTH
	ld a, $72
	rst ByteFill

	ld de, .IntroGradientGFX
	ld hl, vTiles2 tile $70
	lb bc, BANK(.IntroGradientGFX), 3
	jmp Get2bpp

.IntroGradientGFX:
INCBIN "gfx/new_game/intro_gradient.2bpp"

_MainMenu:
	ld e, MUSIC_NONE
	call PlayMusic
	call DelayFrame
	ld e, MUSIC_MAIN_MENU
	ld a, e
	ld [wMapMusic], a
	call PlayMusic
	farcall MainMenu
	jmp StartTitleScreen

NewGame_ClearTileMapEtc:
	xor a
	ldh [hMapAnims], a
	call LoadFrame
	call LoadStandardFont
	ld a, '<BLACK>'
	call FillTileMap
	jmp ClearWindowData

NewGamePlus:
	ld hl, .text
	call PrintText
	call YesNoBox
	jr c, _MainMenu
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	farcall TryLoadSaveFile
	ret c
	call ResetWRAM
	; Nothing is written to the kept #mon themselves, so resetting before
	; the new game is saved still gives back the old save unchanged.
	farcall KeepBoxMonsForNewGamePlus
	jr _NewGame_FinishSetup

.text
	text "New Game+ will"
	line "keep your previous"

	para "game's money,"
	line "Battle Points, and"

	para "any #mon stored"
	line "in the PC!"

	para "Those #mon will"
	line "restart at Lv.1."

	para "Are you sure you"
	line "want to start"
	cont "New Game+?"
	done

NewGame:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call ResetWRAM_NotPlus
	call ResetWRAM
_NewGame_FinishSetup:
	farcall ClearSavedObjPals
	ld a, -1
	ld [wOvercastRandomDay], a
	call NewGame_ClearTileMapEtc
	call WarnVBA
	farcall SetInitialOptions
	call ProfElmSpeech
	call InitializeWorld
	ld a, 1
	ld [wPrevLandmark], a

	ld a, SPAWN_HOME
	ld [wDefaultSpawnpoint], a

	ld a, MAPSETUP_WARP
	ldh [hMapEntryMethod], a
	jmp FinishContinueFunction

ResetWRAM_NotPlus:
	xor a
	ld [wSavedAtLeastOnce], a

	; Key items are 0-terminated, just load 0 into the first entry.
	xor a
	ld [wKeyItems], a

	ld [wBattlePoints], a
	ld [wBattlePoints + 1], a

	ld [wCurBox], a

	farcall InitializeBoxes
	call CloseSRAM

	ld hl, wMoney
	xor a
	assert START_MONEY < $10000
	ld [hli], a
	ld a, HIGH(START_MONEY)
	ld [hli], a
	ld a, LOW(START_MONEY)
	ld [hli], a
	; clear mom's money
	xor a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

ResetWRAM:
	ld hl, wShadowOAM
	ld bc, wMusic - wShadowOAM
	xor a
	rst ByteFill

	ld hl, wMusicEnd
	ld bc, wOptions3 - wMusicEnd
	rst ByteFill

	ld hl, wRAM1Start
	ld bc, wGameData - wRAM1Start
	rst ByteFill

	; erase wGameData, but keep wMoney and wBattlePoints
	ld hl, wGameData
	ld bc, wMoney - wGameData
	rst ByteFill
	ld hl, wMoneyEnd
	ld bc, wKeyItems - wMoneyEnd
	rst ByteFill
	ld hl, wKeyItemsEnd
	ld bc, wBattlePoints - wKeyItemsEnd
	rst ByteFill
	ld hl, wBattlePointsEnd
	ld bc, wGameDataEnd - wBattlePointsEnd
	rst ByteFill

	call Random
	call DelayFrame
	ldh a, [hRandomSub]
	ld [wPlayerID], a
	call DelayFrame
	ldh a, [hRandomAdd]
	ld [wPlayerID + 1], a

	call Random
	ld [wSecretID], a
	call DelayFrame
	call Random
	ld [wSecretID + 1], a

	farcall RollRivalTeams
	farcall RollTravelerTeams

	xor a
	ld [wPartyCount], a
	ld [wMonStatusFlags], a
	inc a ; PLAYER_FEMALE
	ld [wPlayerGender], a

	ld hl, wNumItems
	call _ResetWRAM_InitList

	ld hl, wNumMedicine
	call _ResetWRAM_InitList

	ld hl, wNumBalls
	call _ResetWRAM_InitList

	; We want to preserve charms, so track those down and put on top.
	ld hl, wKeyItems
	push de
	ld d, h
	ld e, l
.charms_loop
	ld a, [hli]
	and a
	jr z, .charms_done
	cp CHARMS_START
	jr c, .charms_loop
	ld [de], a
	inc de
	jr .charms_loop
.charms_done
	; Place a terminator after any charms, effectively deleting other items.
	; xor a (implicit from the "jr z" above)
	ld [de], a
	pop de

	ld hl, wNumBerries
	call _ResetWRAM_InitList

	ld hl, wNumPCItems
	call _ResetWRAM_InitList

	xor a

	ld hl, wTMsHMs
rept ((NUM_TMS + NUM_HMS) + 7) / 8 - 1
	ld [hli], a
endr
	ld [hl], a

	ld [wRoamMon1Species], a
	ld [wRoamMon2Species], a
	ld [wRoamMon3Species], a
	dec a ; -1
	ld [wRoamMon1MapGroup], a
	ld [wRoamMon2MapGroup], a
	ld [wRoamMon3MapGroup], a
	ld [wRoamMon1MapNumber], a
	ld [wRoamMon2MapNumber], a
	ld [wRoamMon3MapNumber], a

	call LoadOrRegenerateLuckyIDNumber
	call InitializeMagikarpHouse

	xor a
	ld [wMonType], a

	ld [wJohtoBadges], a
	ld [wKantoBadges], a

	ld [wCoins], a
	ld [wCoins + 1], a

	ld [wRegisteredItemFlags], a

	ld [wRegisteredItems], a
	ld [wRegisteredItems + 1], a
	ld [wRegisteredItems + 2], a
	ld [wRegisteredItems + 3], a

	ld [wWhichMomItem], a

	ld hl, wMomItemTriggerBalance
	xor a
	assert MOM_MONEY < $10000
	ld [hli], a
	ld a, HIGH(MOM_MONEY)
	ld [hli], a
	ld [hl], LOW(MOM_MONEY)

	call InitializeNPCNames

	farcall InitDecorations

	farcall DeletePartyMonMail

	jmp ResetGameTime

_ResetWRAM_InitList:
; Loads 0 in the count and -1 in the first item or mon slot.
	xor a
	ld [hli], a
	dec a
	ld [hl], a
	ret

InitializeMagikarpHouse:
	ld hl, wBestMagikarpLengthMmHi
	ld a, HIGH(BEST_MAGIKARP_LENGTH)
	ld [hli], a
	ld a, LOW(BEST_MAGIKARP_LENGTH)
	ld [hli], a
	ld de, .Ralph
	jmp CopyName2

.Ralph:
	db "Ralph@"

InitializeNPCNames:
	ld hl, .Rival
	ld de, wRivalName
	call .Copy

	ld hl, .Backup
	ld de, wBackupName
	call .Copy

	ld hl, .Trendy
	ld de, wTrendyPhrase

.Copy:
	ld bc, NAME_LENGTH
	rst CopyBytes
	ret

.Rival:
.Backup: db "???@"
.Trendy: db "Prism@"

InitializeWorld:
	call ShrinkPlayer
	farcall SpawnPlayer
	farcall InitializeStartDay
	farjp InitializeEvents

LoadOrRegenerateLuckyIDNumber:
	ld a, BANK(sLuckyIDNumber)
	call GetSRAMBank
	ld a, [wCurDay]
	inc a
	ld b, a
	ld a, [sLuckyNumberDay]
	cp b
	ld a, [sLuckyIDNumber + 1]
	ld c, a
	ld a, [sLuckyIDNumber]
	jr z, .skip
	ld a, b
	ld [sLuckyNumberDay], a
	call Random
	ld c, a
	call Random

.skip
	ld [wLuckyIDNumber], a
	ld [sLuckyIDNumber], a
	ld a, c
	ld [wLuckyIDNumber + 1], a
	ld [sLuckyIDNumber + 1], a
	jmp CloseSRAM

Continue:
	farcall TryLoadSaveFile
	ret c

	call LoadStandardMenuHeader
	call DisplaySaveInfoOnContinue
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ld c, 20
	call DelayFrames
	call ConfirmContinue
	jmp c, CloseWindow
	call WarnVBA
	call Continue_CheckRTC_RestartClock
	jmp c, CloseWindow
	call Continue_CheckEGO_ResetInitialOptions
	call .PrepareMap
	ld a, $8
	ld [wMusicFade], a
	xor a ; MUSIC_NONE
	ld [wMusicFadeIDLo], a
	ld [wMusicFadeIDHi], a
	call ClearBGPalettes
	call CloseWindow
	call ClearTileMap
	farcall ClearSavedObjPals
	farcall FixPlayerEVsAndStats
	farcall JumpRoamMons
	farcall ClockContinue ; time-related
	jmp FinishContinueFunction

.PrepareMap:
	; Clear the request in WRAM. Until the rebuilt map is saved, a reset
	; must still reload the old on-disk snapshot with the request set.
	ld hl, wStatusFlags3
	ld b, [hl]
	res STATUSFLAGS3_RELOAD_MAP_F, [hl]
	res STATUSFLAGS3_RELOCATED_RETURN_WARP_F, [hl]
	ld a, [wSpawnAfterChampion]
	cp SPAWN_LANCE
	jr z, .SpawnAfterE4
	ld a, b
	and (1 << STATUSFLAGS3_RELOAD_MAP_F) | (1 << STATUSFLAGS3_RELOCATED_RETURN_WARP_F)
	push bc
	call nz, .NotifyPatchedSave
	pop bc
	bit STATUSFLAGS3_RELOAD_MAP_F, b
	ld a, MAPSETUP_CONTINUE
	jr z, .enter

	; The warp setup reloads blocks and objects. SPAWN_N_A keeps the
	; saved map and coordinates, including the Pokécenter 2F return warp.
	xor a
	ld [wMapTileset], a ; force graphics to load on this cold entry
	ld hl, wPlayerStruct ; LoadMapAttributes clears only the NPC structs
	ld bc, OBJECT_LENGTH
	rst ByteFill
	ld a, SPAWN_N_A
	ld [wDefaultSpawnpoint], a
	ld a, MAPSETUP_WARP
.enter
	ldh [hMapEntryMethod], a
	ret

.SpawnAfterE4:
	ld a, SPAWN_NEW_BARK
	ld [wDefaultSpawnpoint], a
	jr PostCreditsSpawn

.NotifyPatchedSave:
	ld a, [wMapNumber]
	cp MAP_POKECENTER_2F
	ret nz
	ld a, [wMapGroup]
	cp GROUP_POKECENTER_2F
	ret nz
	ld hl, .GoDownstairsText
	bit STATUSFLAGS3_RELOCATED_RETURN_WARP_F, b
	jmp z, PrintText
	call PrintText

	; The shared upstairs uses the previous map to determine its landmark.
	call GetCurrentLandmark
	ld e, a
	farcall GetLandmarkName
	ld hl, .NewDestinationText
	jmp PrintText

.GoDownstairsText:
	text "Your save was"
	line "successfully"
	cont "patched."

	para "Please go straight"
	line "downstairs."
	prompt

.NewDestinationText:
	text "The stairs now"
	line "lead to"
	cont ""
	text_ram wStringBuffer1
	text "."
	prompt

SpawnAfterLeaf:
	ld a, SPAWN_HOME
	ld [wDefaultSpawnpoint], a
	; fallthrough

PostCreditsSpawn:
	xor a
	ld [wSpawnAfterChampion], a
	ld a, MAPSETUP_WARP
	ldh [hMapEntryMethod], a
	ret

ConfirmContinue:
.loop
	call DelayFrame
	call GetJoypad
	ld hl, hJoyPressed
	bit B_PAD_A, [hl]
	ret nz
	bit B_PAD_B, [hl]
	jr z, .loop
	scf
	ret

WarnVBA:
	farcall CheckVBA
	ret z
if !DEF(DEBUG)
	ld hl, .WarnVBAText
	jmp PrintText
else
	ld hl, wOptions1
	push hl
	set NO_TEXT_SCROLL, [hl]
	ld hl, .WarnVBAText
	call PrintText
	pop hl
	res NO_TEXT_SCROLL, [hl]
	ret
endc

.WarnVBAText:
	text_farend _WarnVBAText
Continue_CheckRTC_RestartClock:
	call CheckRTCStatus
	and %10000000 ; Day count exceeded 16383
	jr z, Continue_FinishReset
	farcall RestartClock
	ld a, c
	and a
	jr z, Continue_FinishReset
	scf
	ret

Continue_CheckEGO_ResetInitialOptions:
	ld a, [wInitialOptions2]
	bit RESET_INIT_OPTS, a
	jr z, .skip_reset_initial_options
	farcall SetInitialOptions
.skip_reset_initial_options
	; fallthrough
Continue_FinishReset:
	xor a
	ret

FinishContinueFunction:
.loop
	xor a
	ld [wDontPlayMapMusicOnReload], a
	ld [wLinkMode], a
	inc a ; TRUE
	ld [wGameTimerPaused], a
	ld hl, wEnteredMapFromContinue
	set 1, [hl]
	farcall OverworldLoop
	ld a, [wSpawnAfterChampion]
	cp SPAWN_LEAF
	jmp nz, SoftReset
	call SpawnAfterLeaf
	jr .loop

DisplaySaveInfoOnContinue:
	call CheckRTCStatus
	and %10000000
	jr z, .clock_ok
	lb de, 4, 8
	jr DisplayContinueDataWithRTCError

.clock_ok
	lb de, 4, 8
	jr DisplayNormalContinueData

DisplaySaveInfoOnSave:
	lb de, 0, 0
	; fallthrough

DisplayNormalContinueData:
	call Continue_LoadMenuHeader
	call Continue_DisplayBadgesDexPlayerName
	call Continue_PrintGameTime
	call LoadFrame
	jmp UpdateSprites

DisplayContinueDataWithRTCError:
	call Continue_LoadMenuHeader
	call Continue_DisplayBadgesDexPlayerName
	call Continue_UnknownGameTime
	call LoadFrame
	jmp UpdateSprites

Continue_LoadMenuHeader:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld hl, .MenuDataHeader_Dex
	ld a, [wStatusFlags]
	bit STATUSFLAGS_POKEDEX_F, a
	jr nz, .pokedex_header
	ld hl, .MenuDataHeader_NoDex

.pokedex_header
	call _OffsetMenuDataHeader
	call MenuBox
	jmp PlaceVerticalMenuItems

.MenuDataHeader_Dex:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 15, 9
	dw .MenuData2_Dex
	db 1 ; default option

.MenuData2_Dex:
	db $00 ; flags
	db 4 ; items
	db "Player@"
	db "Badges@"
	db "#dex@"
	db "Time@"

.MenuDataHeader_NoDex:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 15, 9
	dw .MenuData2_NoDex
	db 1 ; default option

.MenuData2_NoDex:
	db $00 ; flags
	db 4 ; items
	db "Player <PLAYER>@"
	db "Badges@"
	db " @"
	db "Time@"

Continue_DisplayBadgesDexPlayerName:
	call MenuBoxCoord2Tile
	push hl
	decoord 13, 4, 0
	add hl, de
	call Continue_DisplayBadgeCount
	pop hl
	push hl
	decoord 12, 6, 0
	add hl, de
	call Continue_DisplayPokedexNumCaught
	pop hl
	push hl
	decoord 8, 2, 0
	add hl, de
	ld de, .Player
	rst PlaceString
	pop hl
	ret

.Player:
	db "<PLAYER>@"

Continue_PrintGameTime:
	decoord 9, 8, 0
	add hl, de
	jr Continue_DisplayGameTime

Continue_UnknownGameTime:
	decoord 9, 8, 0
	add hl, de
	ld de, .three_question_marks
	rst PlaceString
	ret

.three_question_marks
	db " ???@"

Continue_DisplayBadgeCount:
	push hl
	ld hl, wBadges
	ld b, wBadgesEnd - wBadges
	call CountSetBits
	pop hl
	ld de, wNumSetBits
	lb bc, 1, 2
	jmp PrintNum

Continue_DisplayPokedexNumCaught:
	ld a, [wStatusFlags]
	bit STATUSFLAGS_POKEDEX_F, a
	ret z
	farcall Pokedex_CountSeenOwn
	ld de, wTempDexOwn
	lb bc, 2, 3
	jmp PrintNum

Continue_DisplayGameTime:
	ld de, wGameTimeHours
	lb bc, 2, 3
	call PrintNum
	ld a, ':'
	ld [hli], a
	ld de, wGameTimeMinutes
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	jmp PrintNum

ProfElmSpeech:
	farcall InitClock
	ld c, 31
	call FadeToBlack
	call ClearTileMap

	ld e, MUSIC_ROUTE_30
	call PlayMusic

	ld c, 31
	call FadeToWhite

	xor a
	ld [wCurPartySpecies], a
	ld a, PROF_ELM
	ld [wTrainerClass], a
	call Intro_PrepTrainerPic

	ld a, CGB_INTRO_PALS
	call GetCGBLayout
	call InitIntroGradient
	call Intro_RotatePalettesLeftFrontpic

	ld hl, ElmText1
	call PrintText
if !DEF(DEBUG)
	ld c, 15
	call FadeToWhite
	call ClearTileMap

	ld a, LOW(GLACEON)
	ld [wCurSpecies], a
	ld [wCurPartySpecies], a
	ld a, HIGH(GLACEON) << MON_EXTSPECIES_F
	ld [wCurForm], a
	ld [wTempMonForm], a
	call GetBaseData

	hlcoord 6, 4
	call PrepMonFrontpic

	xor a
	ld [wTempMonDVs], a
	ld [wTempMonDVs + 1], a
	ld [wTempMonDVs + 2], a

	ld a, CGB_INTRO_PALS
	call GetCGBLayout
	call InitIntroGradient
	call Intro_RotatePalettesLeftFrontpic

	ld hl, ElmText2
	call PrintText
	ld hl, ElmText4
	call PrintText
	ld c, 15
	call FadeToWhite
	call ClearTileMap

	xor a
	ld [wCurPartySpecies], a
	ld a, PROF_ELM
	ld [wTrainerClass], a
	call Intro_PrepTrainerPic

	ld a, CGB_INTRO_PALS
	call GetCGBLayout
	call InitIntroGradient
	call Intro_RotatePalettesLeftFrontpic

	ld hl, ElmText5
	call PrintText
endc

	call InitGender

	ld c, 10
	call DelayFrames

	ld hl, ElmText6
	call PrintText

	call NamePlayer

	call ClearTileMap
	call LoadFrame
	call ApplyTilemapInVBlank
	call DrawIntroPlayerPic

	ld a, CGB_INTRO_PALS
	call GetCGBLayout
	call InitIntroGradient
	call Intro_RotatePalettesLeftFrontpic

	ld hl, ElmText7
	jmp PrintText

ElmText1:
	text_farend _ElmText1
ElmText2:
	text_far _ElmText2
	text_asm
	lp bc, GLACEON
	call PlayMonCry
	ld hl, ElmText3
	ret

ElmText3:
	text_farend Text_Waitbutton_2
ElmText4:
	text_farend _ElmText4
ElmText5:
	text_farend _ElmText5
ElmText6:
	text_farend _ElmText6
ElmText7:
	text_farend _ElmText7
InitGender:
	xor a
	ld [wCharacterPickerLocked], a
	ld c, 15
	call FadeToWhite
	call ClearTileMap
	call ClearSprites

	call DrawCharacterPicker

	ld a, CGB_INTRO_GENDER_PALS
	call GetCGBLayout
	call Intro_RotatePalettesLeftFrontpic

	ld hl, AreYouABoyOrAreYouAGirlText
	call PrintText

	call ApplyAttrAndTilemapInVBlank
.pick_character
	call CharacterPicker
.pick_skin_tone
	call SkinTonePicker
	jr c, .back_to_character
	call OutfitColorPicker
	jr c, .pick_skin_tone

	ld c, 15
	call FadeToWhite
	call ClearSprites
	call ClearTileMap
	call ClearTileMap

	call DrawIntroPlayerPic

	ld a, CGB_INTRO_PALS
	call GetCGBLayout
	call InitIntroGradient
	call Intro_RotatePalettesLeftFrontpic

	ld hl, SoThisIsYouText
	call PrintText

	call YesNoBox
	jr c, InitGender
	ret

.back_to_character
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call DrawCharacterPicker
	ld de, .CharacterPrompt
	call PlaceCharacterPickerPrompt
	jr .pick_character

.CharacterPrompt:
	db "Pick a character.@"

DEF CHARACTER_PICKER_ROWS EQU 10 ; visible character names

CharacterPicker:
; Prism-style character picker: Left/Right switches between the Boy and Girl
; lists, Up/Down picks a character in the list, and A confirms.
	ld a, CGB_INTRO_GENDER_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	call ApplyAttrAndTilemapInVBlank

.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .done
	ld a, [wCharacterPickerLocked]
	and a
	jr z, .not_locked
	; the stylist: B cancels, and the Boy/Girl list can't change
	bit B_PAD_B, b
	jr nz, .cancel
	res B_PAD_LEFT, b
	res B_PAD_RIGHT, b
.not_locked
	push bc
	call GetCharacterPickerPosition
	pop bc
	bit B_PAD_UP, b
	jr nz, .up
	bit B_PAD_DOWN, b
	jr nz, .down
	ld a, b
	and PAD_LEFT | PAD_RIGHT
	jr z, .loop

	; switch lists, keeping the cursor row if the other list is long enough
	ld a, d
	xor 1
	ld hl, CharacterPickerBoys
	jr z, .got_list
	ld hl, CharacterPickerGirls
.got_list
	ld d, 0
	push hl
	add hl, de
	ld a, [hl]
	pop hl
	inc a ; past the end of the list?
	jr nz, .set
	dec e
	jr .set

.up
	ld a, e
	and a
	jr z, .loop
	dec e
	jr .set

.down
	inc e
	ld d, 0
	push hl
	add hl, de
	ld a, [hl]
	pop hl
	inc a ; past the end of the list?
	jr z, .loop

.set
	ld d, 0
	add hl, de
	ld a, [hl]
	ld [wPlayerGender], a
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call DrawCharacterPicker
	jr CharacterPicker

.done
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	and a
	ret

.cancel
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	scf
	ret

GetCharacterPickerPosition:
; Output: hl = the list holding [wPlayerGender] (CharacterPickerBoys or
; CharacterPickerGirls), d = 0 for the Boy list or 1 for the Girl list,
; e = the position of [wPlayerGender] in that list
	ld a, [wPlayerGender]
	ld c, a
	ld d, 0
	ld hl, CharacterPickerBoys
	call .Find
	ret c
	inc d
	ld hl, CharacterPickerGirls
.Find:
	ld e, 0
	push hl
.find_loop
	ld a, [hli]
	cp -1
	jr z, .not_found
	cp c
	jr z, .found
	inc e
	jr .find_loop

.found
	pop hl
	scf
	ret

.not_found
	pop hl
	ld e, 0
	and a
	ret

DrawCharacterPicker:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

	; list box (the header sits on its top border, leaving ten rows for names)
	hlcoord 0, 0
	lb bc, CHARACTER_PICKER_ROWS, 8
	call TextboxBorder

	call GetCharacterPickerPosition
	; a longer list scrolls so that the cursor stays in the visible rows
	ld a, e
	sub CHARACTER_PICKER_ROWS - 1
	jr nc, .got_scroll
	xor a
.got_scroll
	ld c, a ; the first visible entry
	ld b, 0
	add hl, bc
	ld a, e
	sub c
	ld e, a ; the cursor's row
	push de
	push hl

	; Boy/Girl header
	ld a, [wCharacterPickerLocked]
	and a
	ld a, d
	jr z, .got_header_set
	add 2 ; the stylist can't switch lists: no arrows
.got_header_set
	ld e, a
	ld d, 0
	ld hl, .HeaderStrings
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
.got_header
	hlcoord 1, 0
	rst PlaceString

	; character names
	pop hl
	decoord 2, 1
	ld b, CHARACTER_PICKER_ROWS
.names_loop
	ld a, [hli]
	cp -1
	jr z, .names_done
	push bc
	push hl
	push de
	; de = CharacterPickerNames + a * 8
	ld l, a
	ld h, 0
	add hl, hl ; * 2
	add hl, hl ; * 4
	add hl, hl ; * 8
	ld bc, CharacterPickerNames
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push hl
	rst PlaceString
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop bc
	dec b
	jr nz, .names_loop
	; more names below the visible rows?
	ld a, [hl]
	inc a
	jr z, .names_done
	hlcoord 8, CHARACTER_PICKER_ROWS + 1
	ld [hl], '▼'

.names_done
	; cursor
	pop de
	hlcoord 1, 1
	ld bc, SCREEN_WIDTH
	ld a, e
	rst AddNTimes
	ld [hl], '▶'

	; trainer pic
	xor a
	ld [wCurPartySpecies], a
	ld a, [wPlayerGender]
	player_gender_to_trainer_class
	ld [wTrainerClass], a
	ld de, vTiles2
	farcall GetTrainerPic
	xor a
	ldh [hGraphicStartTile], a
	hlcoord 12, 1
	lb bc, 7, 7
	farcall PlaceGraphic

	; overworld sprite, standing and facing down
	farcall GetPlayerIcon
	ld c, 4
	ld hl, vTiles0
	call Request2bppInWRA6
	ld hl, wShadowOAM
	ld de, .SpriteOAM
	ld c, 4
.oam_loop
	ld a, [de] ; y
	inc de
	ld [hli], a
	ld a, [de] ; x
	inc de
	ld [hli], a
	ld a, [de] ; tile
	inc de
	ld [hli], a
	xor a ; OBJ palette 0 (see _CGB_IntroGenderPals)
	ld [hli], a
	dec c
	jr nz, .oam_loop
	ret

.SpriteOAM:
	; y, x, tile: below the pic, centered on it
	db  9 * 8 + 16, 14 * 8 + 4 + 8, 0
	db  9 * 8 + 16, 15 * 8 + 4 + 8, 1
	db 10 * 8 + 16, 14 * 8 + 4 + 8, 2
	db 10 * 8 + 16, 15 * 8 + 4 + 8, 3

.HeaderStrings:
	dw .BoysString, .GirlsString, .BoysLockedString, .GirlsLockedString
.BoysString:  db "◀ Boys ▶@"
.GirlsString: db "◀ Girls▶@"
.BoysLockedString:  db "Boys@"
.GirlsLockedString: db "Girls@"

CharacterPickerBoys:
	db PLAYER_MALE
	db PLAYER_ENBY
	db PLAYER_MODEL_BOY1
	db PLAYER_MODEL_BOY2
	db PLAYER_MODEL_BOY3
	db PLAYER_MODEL_BOY4
	db PLAYER_MODEL_BOY5
	db PLAYER_MODEL_BOY6
	db PLAYER_MODEL_BOY7
	db PLAYER_MODEL_BOY8
	db PLAYER_MODEL_BOY9
	db PLAYER_MODEL_BOY10
	db PLAYER_MODEL_BOY11
	db PLAYER_MODEL_BOY12
	db -1 ; end

CharacterPickerGirls:
	db PLAYER_FEMALE
	db PLAYER_BETA
	db PLAYER_DAWN
	db PLAYER_MODEL_GIRL1
	db PLAYER_MODEL_GIRL2
	db PLAYER_MODEL_GIRL3
	db PLAYER_MODEL_GIRL4
	db PLAYER_MODEL_GIRL5
	db PLAYER_MODEL_GIRL6
	db PLAYER_MODEL_GIRL7
	db PLAYER_MODEL_GIRL8
	db PLAYER_MODEL_GIRL9
	db -1 ; end

CharacterPickerNames:
; each list is numbered Model 1 to N, in CharacterPickerBoys/Girls order
	table_width 8
	db "Model 1@" ; PLAYER_MALE
	db "Model 1@" ; PLAYER_FEMALE
	db "Model 2@" ; PLAYER_ENBY
	db "Model 2@" ; PLAYER_BETA
	db "Model 3@" ; PLAYER_DAWN
	db "Model 3@" ; PLAYER_MODEL_BOY1
	db "Model 4@" ; PLAYER_MODEL_GIRL1
	db "Model 4@" ; PLAYER_MODEL_BOY2
	db "Model 5@" ; PLAYER_MODEL_GIRL2
	db "Model 5@" ; PLAYER_MODEL_BOY3
	db "Model 6@" ; PLAYER_MODEL_GIRL3
	db "Model 6@" ; PLAYER_MODEL_BOY4
	db "Model 7@" ; PLAYER_MODEL_GIRL4
	db "Model 7@" ; PLAYER_MODEL_BOY5
	db "Model 8@" ; PLAYER_MODEL_GIRL5
	db "Model 8@" ; PLAYER_MODEL_BOY6
	db "Model 9@" ; PLAYER_MODEL_GIRL6
	db "Model 9@" ; PLAYER_MODEL_BOY7
	db "Model10@" ; PLAYER_MODEL_GIRL7
	db "Model10@" ; PLAYER_MODEL_BOY8
	db "Model11@" ; PLAYER_MODEL_GIRL8
	db "Model11@" ; PLAYER_MODEL_BOY9
	db "Model12@" ; PLAYER_MODEL_GIRL9
	db "Model12@" ; PLAYER_MODEL_BOY10
	db "Model13@" ; PLAYER_MODEL_BOY11
	db "Model14@" ; PLAYER_MODEL_BOY12
	assert_table_length NUM_PLAYER_GENDERS

DEF COLOR_LIST_ROWS EQU 9 ; visible list entries

SkinTonePicker:
; Pick wPlayerSkinTone from a list: "Default", then Prism's skin tones.
; Returns carry if B was pressed.
	ld a, [wPlayerSkinTone]
	ld [wMenuSelection], a
	xor a
	ld [wMenuScrollPosition], a
	ld de, .Prompt
	call PlaceCharacterPickerPrompt
.redraw
	ld de, .Header
	ld hl, SkinToneNames
	ld b, NUM_SKIN_TONES + 1
	call DrawColorList
	call UpdateCharacterPickerPals
.loop
	ld b, NUM_SKIN_TONES + 1
	call ColorListJoypad
	and a
	jr z, .loop
	dec a
	jr z, .moved
	dec a
	ret z ; A (no carry)
	scf ; B
	ret

.moved
	ld a, [wMenuSelection]
	ld [wPlayerSkinTone], a
	jr .redraw

.Header: db "Skin@"
.Prompt: db "Pick a skin tone.@"

SkinToneNames:
	db "Default@"
for n, 1, NUM_SKIN_TONES + 1
	db "Tone {d:n}@@"
endr

DEF COLOR_SLIDER_BAR_TILE EQU $40 ; in vTiles2, after the 7x7 trainer pic
DEF COLOR_SLIDER_KNOB_TILE EQU 4 ; in vTiles0, after the 4 overworld sprite tiles
DEF COLOR_SLIDER_FIRST_OAM EQU 4 ; after the 4 overworld sprite entries
DEF CUSTOM_OUTFIT_COLOR EQU 16 ; "Default", 15 presets, then "Custom"
DEF NUM_OUTFIT_COLOR_ENTRIES EQU CUSTOM_OUTFIT_COLOR + 1

OutfitColorPicker:
; Pick wPlayerOutfitColor from a list: "Default", Prism's 15 colors, or a
; custom RGB color. Returns carry if B was pressed.
	; the list entry and custom color for the current wPlayerOutfitColor
	xor a
	ld [wMenuSelection], a
	ld hl, wCustomOutfitRGB
	ld a, 16
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, [wPlayerOutfitColor]
	ld e, a
	ld a, [wPlayerOutfitColor + 1]
	ld d, a
	bit OUTFIT_COLOR_SET_F, d
	jr z, .got_entry
	call SplitOutfitColor
	ld a, CUSTOM_OUTFIT_COLOR
	ld [wMenuSelection], a
	res OUTFIT_COLOR_SET_F, d
	ld hl, OutfitColorPresets
	ld c, 1
.find
	ld a, [hli]
	cp e
	ld a, [hli]
	jr nz, .next
	cp d
	jr nz, .next
	ld a, c
	ld [wMenuSelection], a
	jr .got_entry
.next
	inc c
	ld a, c
	cp CUSTOM_OUTFIT_COLOR
	jr c, .find
.got_entry
	call .ScrollToCursor

.list
	ld de, .Prompt
	call PlaceCharacterPickerPrompt
.redraw
	call .SetColor
	ld de, .Header
	ld hl, OutfitColorNames
	ld b, NUM_OUTFIT_COLOR_ENTRIES
	call DrawColorList
	call UpdateCharacterPickerPals
.loop
	ld b, NUM_OUTFIT_COLOR_ENTRIES
	call ColorListJoypad
	and a
	jr z, .loop
	dec a
	jr z, .redraw
	dec a
	jr nz, .cancel
	; A: done, unless this is "Custom"
	ld a, [wMenuSelection]
	cp CUSTOM_OUTFIT_COLOR
	jr nc, .custom_editor
	and a ; done (no carry)
	ret

.custom_editor
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call CustomOutfitColorEditor
	jr c, .list
	and a
	ret

.cancel
	scf
	ret

.ScrollToCursor:
; keep the cursor in the 9 visible rows
	ld a, [wMenuSelection]
	sub COLOR_LIST_ROWS - 1
	jr nc, .got_scroll
	xor a
.got_scroll
	ld [wMenuScrollPosition], a
	ret

.SetColor:
; wPlayerOutfitColor = the color of list entry [wMenuSelection]
	ld a, [wMenuSelection]
	and a
	ld de, 0
	jr z, .got_color
	cp CUSTOM_OUTFIT_COLOR
	jr z, .custom
	dec a
	add a
	ld e, a
	ld d, 0
	ld hl, OutfitColorPresets
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	set OUTFIT_COLOR_SET_F, d
	jr .got_color
.custom
	call JoinOutfitColor
.got_color
	ld a, e
	ld [wPlayerOutfitColor], a
	ld a, d
	ld [wPlayerOutfitColor + 1], a
	ret

.Header: db "Outfit@"
.Prompt: db "Pick a color.@"

CustomOutfitColorEditor:
; Up/Down picks red, green or blue; Left/Right changes it.
; Returns carry if B was pressed.
	xor a
	ld [wCustomOutfitCursor], a
	ld [wCustomOutfitHold], a
	; slider bar (BG) and knob (OBJ) tiles
	ld de, ColorSliderGFX
	ld hl, vTiles2 tile COLOR_SLIDER_BAR_TILE
	lb bc, BANK(ColorSliderGFX), 1
	call Request2bpp
	ld de, ColorSliderGFX + 1 tiles
	ld hl, vTiles0 tile COLOR_SLIDER_KNOB_TILE
	lb bc, BANK(ColorSliderGFX), 1
	call Request2bpp
	ld de, .Prompt
	call PlaceCharacterPickerPrompt
.redraw
	call JoinOutfitColor
	ld a, e
	ld [wPlayerOutfitColor], a
	ld a, d
	ld [wPlayerOutfitColor + 1], a
	call .Draw
	call UpdateCharacterPickerPals
.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .done
	bit B_PAD_B, a
	jr nz, .cancel
	ld hl, wCustomOutfitCursor
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	; Left/Right: one step when pressed, then repeat while held
	ld b, a
	ldh a, [hJoyDown]
	and PAD_LEFT | PAD_RIGHT
	ld c, a
	ld hl, wCustomOutfitHold
	jr nz, .held
	ld [hl], a
	jr .loop
.held
	ld a, b
	and PAD_LEFT | PAD_RIGHT
	jr nz, .step
	inc [hl]
	ld a, [hl]
	cp 12
	jr c, .loop
	dec [hl] ; then every frame
	ld a, c
.step
	ld c, a
	ld a, [wCustomOutfitCursor]
	ld e, a
	ld d, 0
	ld hl, wCustomOutfitRGB
	add hl, de
	bit B_PAD_LEFT, c
	jr nz, .left
	ld a, [hl]
	cp 31
	jr nc, .loop
	inc [hl]
	jr .redraw
.left
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
	jr .redraw

.up
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
	jr .moved
.down
	ld a, [hl]
	cp 2
	jr nc, .loop
	inc [hl]
.moved
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call .Draw
	call ApplyAttrAndTilemapInVBlank
	jr .loop

.done
	call .HideKnobs
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	and a
	ret

.cancel
	call .HideKnobs
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	scf
	ret

.HideKnobs:
	xor a
	ld hl, wShadowOAM + COLOR_SLIDER_FIRST_OAM * OBJ_SIZE
	ld [hl], a
	ld hl, wShadowOAM + (COLOR_SLIDER_FIRST_OAM + 1) * OBJ_SIZE
	ld [hl], a
	ld hl, wShadowOAM + (COLOR_SLIDER_FIRST_OAM + 2) * OBJ_SIZE
	ld [hl], a
	ret

.Draw:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 0, 0
	lb bc, COLOR_LIST_ROWS + 1, 8
	call TextboxBorder
	ld de, .Header
	hlcoord 1, 1
	rst PlaceString
	ld de, .Red
	hlcoord 2, 2
	rst PlaceString
	ld de, .Green
	hlcoord 2, 5
	rst PlaceString
	ld de, .Blue
	hlcoord 2, 8
	rst PlaceString
	ld de, wCustomOutfitRGB
	hlcoord 7, 3
	call .PrintValue
	hlcoord 7, 6
	call .PrintValue
	hlcoord 7, 9
	call .PrintValue

	; a slider for each color: a 32-pixel bar and a knob at the value
	hlcoord 2, 3
	call .PlaceBar
	hlcoord 2, 6
	call .PlaceBar
	hlcoord 2, 9
	call .PlaceBar
	ld hl, wShadowOAM + COLOR_SLIDER_FIRST_OAM * OBJ_SIZE
	ld de, wCustomOutfitRGB
	lb bc, 3 * TILE_WIDTH + OAM_Y_OFS, 1 ; y, OBJ palette (red)
.knob_loop
	ld a, b
	ld [hli], a ; y
	ld a, [de]
	inc de
	add 2 * TILE_WIDTH + OAM_X_OFS - 3 ; the knob's middle is 3 pixels in
	ld [hli], a ; x
	ld a, COLOR_SLIDER_KNOB_TILE
	ld [hli], a
	ld a, c
	ld [hli], a ; attributes
	ld a, b
	add 3 * TILE_WIDTH
	ld b, a
	inc c
	ld a, c
	cp 4
	jr c, .knob_loop
	; cursor
	hlcoord 1, 2
	ld bc, 3 * SCREEN_WIDTH
	ld a, [wCustomOutfitCursor]
	rst AddNTimes
	ld [hl], '▶'
	ret

.PlaceBar:
	ld a, COLOR_SLIDER_BAR_TILE
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

.PrintValue:
	push de
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	pop de
	inc de
	ret

.Header: db "Custom@"
.Red:    db "Red@"
.Green:  db "Green@"
.Blue:   db "Blue@"
.Prompt: db "◀▶ Change color.@"

ColorSliderGFX: INCBIN "gfx/new_game/color_slider.2bpp"

SplitOutfitColor:
; Split RGB color de into wCustomOutfitRGB (bit 15 is ignored).
	ld hl, wCustomOutfitRGB
	ld a, e
	and %11111
	ld [hli], a
	ld a, d
	xor e
	and %11
	xor e
	and %11100011
	swap a
	rrca
	ld [hli], a
	ld a, d
	rrca
	rrca
	and %11111
	ld [hl], a
	ret

JoinOutfitColor:
; de = the color in wCustomOutfitRGB, with OUTFIT_COLOR_SET_F set
	ld hl, wCustomOutfitRGB
	ld a, [hli]
	ld e, a
	ld a, [hl]
	and %111
	swap a
	add a
	or e
	ld e, a
	ld a, [hli]
	rrca
	rrca
	rrca
	and %00011111
	ld d, a
	ld a, [hl]
	add a
	add a
	or d
	set OUTFIT_COLOR_SET_F, a
	ld d, a
	ret

OutfitColorPresets:
; Pokémon Prism's outfit colors
	table_width 2
	RGB 00, 00, 31
	RGB 31, 15, 10
	RGB 03, 18, 31
	RGB 00, 31, 15
	RGB 19, 25, 06
	RGB 00, 16, 00
	RGB 31, 08, 00
	RGB 31, 00, 00
	RGB 27, 20, 04
	RGB 31, 13, 22
	RGB 11, 19, 20
	RGB 05, 17, 10
	RGB 26, 13, 03
	RGB 17, 05, 28
	RGB 22, 04, 04
	assert_table_length CUSTOM_OUTFIT_COLOR - 1

OutfitColorNames:
	db "Default@"
	db "Blue@@@@"
	db "Coral@@@"
	db "Sky@@@@@"
	db "Mint@@@@"
	db "Lime@@@@"
	db "Green@@@"
	db "Orange@@"
	db "Red@@@@@"
	db "Gold@@@@"
	db "Pink@@@@"
	db "Teal@@@@"
	db "Sea@@@@@"
	db "Brown@@@"
	db "Violet@@"
	db "Crimson@"
	db "Custom@@"

DrawColorList:
; Draw list box with header de and b entries of 8 bytes at hl,
; scrolled by [wMenuScrollPosition], with the cursor at [wMenuSelection].
	push bc
	push hl
	push de
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 0, 0
	lb bc, COLOR_LIST_ROWS + 1, 8
	call TextboxBorder
	pop de
	hlcoord 1, 1
	rst PlaceString
	pop hl
	pop bc

	; hl = the first visible name
	ld a, [wMenuScrollPosition]
	ld c, a
	add a
	add a
	add a
	ld e, a
	ld d, 0
	add hl, de

	; arrows if there is more above or below
	ld a, c
	and a
	jr z, .no_up_arrow
	ld a, '▲'
	ldcoord_a 8, 1
.no_up_arrow
	ld a, b
	sub c
	cp COLOR_LIST_ROWS + 1
	jr c, .got_rows
	ld a, '▼'
	ldcoord_a 8, COLOR_LIST_ROWS + 2
	ld a, COLOR_LIST_ROWS
.got_rows
	ld b, a
	decoord 2, 2
.names_loop
	push bc
	push hl
	push de
	ld d, h
	ld e, l
	pop hl
	push hl
	rst PlaceString
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	ld bc, 8
	add hl, bc
	pop bc
	dec b
	jr nz, .names_loop

	; cursor
	ld a, [wMenuScrollPosition]
	ld b, a
	ld a, [wMenuSelection]
	sub b
	hlcoord 1, 2
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ld [hl], '▶'
	ret

ColorListJoypad:
; b = the number of list entries. Moves the cursor (and the scroll) on Up and
; Down. Returns a = 0 if nothing happened, 1 if the cursor moved, 2 for A, 3 for B.
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .a_button
	bit B_PAD_B, a
	jr nz, .b_button
	ld hl, wMenuSelection
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	xor a
	ret

.up
	ld a, [hl]
	and a
	jr z, .nothing
	dec [hl]
	jr .moved

.down
	ld a, [hl]
	inc a
	cp b
	jr nc, .nothing
	ld [hl], a

.moved
	; scroll to keep the cursor visible
	ld a, [wMenuScrollPosition]
	ld c, a
	ld a, [hl]
	cp c
	jr nc, .not_above
	ld [wMenuScrollPosition], a
	jr .scrolled
.not_above
	sub COLOR_LIST_ROWS - 1
	jr c, .scrolled
	cp c
	jr c, .scrolled
	ld [wMenuScrollPosition], a
.scrolled
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, 1
	ret

.nothing
	xor a
	ret

.a_button
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, 2
	ret

.b_button
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	ld a, 3
	ret

UpdateCharacterPickerPals:
	ld a, CGB_INTRO_GENDER_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	jmp ApplyAttrAndTilemapInVBlank

PlaceCharacterPickerPrompt:
; Show the one-line prompt de in the text box.
	push de
	hlcoord TEXTBOX_X, TEXTBOX_Y
	lb bc, TEXTBOX_INNERH, TEXTBOX_INNERW
	call TextboxBorder
	pop de
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY
	rst PlaceString
	ret

ChangePlayerLook::
; The stylist: pick a new character from your own Boy or Girl list, then a
; skin tone and outfit color. B on the character list keeps your old look.
	ld hl, wOldPlayerLook
	ld a, [wPlayerGender]
	ld [hli], a
	ld a, [wPlayerSkinTone]
	ld [hli], a
	ld a, [wPlayerOutfitColor]
	ld [hli], a
	ld a, [wPlayerOutfitColor + 1]
	ld [hl], a
	ld a, TRUE
	ld [wCharacterPickerLocked], a

	call ClearTileMap
	call ClearSprites
	call DrawCharacterPicker
.prompt
	ld de, .Prompt
	call PlaceCharacterPickerPrompt
.pick_character
	call CharacterPicker
	jr c, .cancel
.pick_skin_tone
	call SkinTonePicker
	jr c, .back_to_character
	call OutfitColorPicker
	jr c, .pick_skin_tone
	jr .done

.back_to_character
	call DrawCharacterPicker
	jr .prompt

.cancel
	ld hl, wOldPlayerLook
	ld a, [hli]
	ld [wPlayerGender], a
	ld a, [hli]
	ld [wPlayerSkinTone], a
	ld a, [hli]
	ld [wPlayerOutfitColor], a
	ld a, [hl]
	ld [wPlayerOutfitColor + 1], a
.done
	xor a
	ld [wCharacterPickerLocked], a
	jmp ClearSprites

.Prompt: db "Pick a new look.@"

AreYouABoyOrAreYouAGirlText:
	; Are you a boy? Or are you a girl?
	text_farend Text_AreYouABoyOrAreYouAGirl
SoThisIsYouText:
	; So this is you?
	text_farend Text_SoThisIsYou

NamePlayer:
	ld b, $1 ; player
	ld de, wPlayerName
	farcall NamingScreen
	ld a, [wPlayerGender]
	assert NAME_LENGTH == 11
	ld d, a
	add a ; * 2
	ld e, a
	add a ; * 4
	add a ; * 8
	add e ; * 10
	add d ; * 11
	add LOW(DefaultPlayerNames)
	ld e, a
	adc HIGH(DefaultPlayerNames)
	sub e
	ld d, a
	ld hl, wPlayerName
	jmp InitName

INCLUDE "data/player/default_names.asm"

ShrinkPlayer:
	ld a, 0 << 7 | 32 ; fade out
	ld [wMusicFade], a
	xor a ; MUSIC_NONE
	ld [wMusicFadeIDLo], a
	ld [wMusicFadeIDHi], a

	ld de, SFX_ESCAPE_ROPE
	call PlaySFX

	ld c, 16
	call DelayFrames

	ld hl, Shrink1Pic
	call ShrinkFrame

	ld c, 16
	call DelayFrames

	ld hl, Shrink2Pic
	call ShrinkFrame

	ld c, 16
	call DelayFrames

	hlcoord 6, 4
	lb bc, 7, 7
	call ClearBox

	ld c, 6
	call DelayFrames

	call Intro_PlacePlayerSprite
	call LoadFrame

	ld c, 50
	call DelayFrames

	ld c, 15
	call FadeToWhite
	jmp ClearTileMap

Intro_RotatePalettesLeftFrontpic:
	ld hl, IntroFadePalettes
	ld b, IntroFadePalettesEnd - IntroFadePalettes
.loop
	ld a, [hli]
	call DmgToCgbBGPals
	ld c, 10
	call DelayFrames
	dec b
	jr nz, .loop
	ret

IntroFadePalettes:
	db %01010100
	db %10101000
	db %11111100
	db %11111000
	db %11110100
	db %11100100
IntroFadePalettesEnd:

DrawIntroPlayerPic:
	xor a
	ld [wCurPartySpecies], a
	ld a, [wPlayerGender]
	player_gender_to_trainer_class
	ld [wTrainerClass], a
Intro_PrepTrainerPic:
	ld de, vTiles2
	farcall GetTrainerPic
	jr FinishPrepIntroPic

ShrinkFrame:
	ld de, vTiles2
	lb bc, BANK("Shrink Graphics"), $31
	call DecompressRequest2bpp
FinishPrepIntroPic:
	xor a
	ldh [hGraphicStartTile], a
	hlcoord 6, 4
	lb bc, 7, 7
	farjp PlaceGraphic

Intro_PlacePlayerSprite:
	farcall GetPlayerIcon
	ld c, $c
	ld hl, vTiles0
	call Request2bppInWRA6

	ld hl, wShadowOAM
	ld de, .sprites
	ld a, [de]
	inc de

	ld c, a
.loop
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [wPlayerGender]
	player_gender_to_ow_pal ; same order as the icon palettes
	ld [hli], a
	dec c
	jr nz, .loop
	ret

.sprites
	db 4
	db  9 * 8 + 4,  9 * 8, 0
	db  9 * 8 + 4, 10 * 8, 1
	db 10 * 8 + 4,  9 * 8, 2
	db 10 * 8 + 4, 10 * 8, 3

CrystalIntroSequence:
	farcall SplashScreen
	jr c, StartTitleScreen
	farcall CrystalIntro

StartTitleScreen:
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a

	farcall _TitleScreen
	call DelayFrame
.loop
	call RunTitleScreen
	jr nc, .loop

	call ClearSprites
	call ClearBGPalettes

	pop af
	ldh [rWBK], a

	ld hl, rLCDC
	res B_LCDC_OBJ_SIZE, [hl]
	call ClearScreen
	call ApplyAttrAndTilemapInVBlank
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $7
	ldh [hWX], a
	ld a, $90
	ldh [hWY], a
	ld a, CGB_PLAIN
	call GetCGBLayout
	call UpdateTimePals
	ld a, [wIntroSceneFrameCounter]
	cp $6
	jr c, .ok
	xor a
.ok
	call StackJumpTable

.Jumptable
	dw _MainMenu
	dw DeleteSaveData
	dw CrystalIntroSequence
	dw CrystalIntroSequence
	dw ResetClock
	dw ResetInitialOptions

RunTitleScreen:
	ld a, [wJumptableIndex]
	bit 7, a
	jr nz, .done_title
	call TitleScreenScene
	farcall SuicuneFrameIterator
	call DelayFrame
	and a
	ret

.done_title
	scf
	ret

TitleScreenScene:
	call StackJumpTable

.scenes
	dw TitleScreenEntrance
	dw TitleScreenTimer
	dw TitleScreenMain
	dw TitleScreenEnd

TitleScreenEntrance:

; Animate the logo:
; Move each line by 4 pixels until our count hits 0.
	ldh a, [hSCX]
	and a
	jr z, .done
	sub 4
	ldh [hSCX], a

; Lay out a base (all lines scrolling together).
	ld e, a
	ld hl, wLYOverrides
	ld bc, 8 * 10 ; logo height
	rst ByteFill

; Reversed signage for every other line's position.
; This is responsible for the interlaced effect.
	ld a, e
	cpl
	inc a

	ld b, 8 * 10 / 2 ; logo height / 2
	ld hl, wLYOverrides + 1
.loop
	ld [hli], a
	inc hl
	dec b
	jr nz, .loop

	farjp AnimateTitleCrystal

.done
; Next scene
	ld hl, wJumptableIndex
	inc [hl]

	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a

	ld a, BANK(sPlayerData)
	call GetSRAMBank
	ld hl, sPlayerData + wStatusFlags - wPlayerData
	ld de, wStatusFlags
	ld a, [hl]
	ld [de], a
	call CloseSRAM

; Play the title screen music.
	ld e, MUSIC_TITLE
	ld a, [wSaveFileExists]
	and a
	jr z, .ok
	ld hl, wStatusFlags
	bit 6, [hl] ; hall of fame
	jr z, .ok
	ld e, MUSIC_TITLE_XY
.ok
	call PlayMusic

	ld a, $88
	ldh [hWY], a
	ret

TitleScreenTimer:

; Next scene
	ld hl, wJumptableIndex
	inc [hl]

	ld a, BANK(sPlayerData)
	call GetSRAMBank
	ld hl, sPlayerData + wStatusFlags - wPlayerData
	ld de, wStatusFlags
	ld a, [hl]
	ld [de], a
	call CloseSRAM

; Start a timer
	ld de, 73 * 60 + 36
	ld a, [wSaveFileExists]
	and a
	jr z, .ok
	ld hl, wStatusFlags
	bit 6, [hl] ; hall of fame
	jr z, .ok
	ld de, 56 * 60
.ok
	ld hl, wTitleScreenTimer
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

TitleScreenMain:
; Run the timer down.
	ld hl, wTitleScreenTimer
	ld a, [hli]
	ld d, [hl]
	ld e, a
	or d
	jr z, .end

	dec de
	ld a, d
	ld [hld], a
	ld [hl], e

	call GetJoypad
	ld hl, hJoyDown

; Save data can be deleted by pressing Up + B + Select.
	ld a, [hl]
	or ~(PAD_UP + PAD_B + PAD_SELECT)
	inc a
	jr z, .delete_save_data

; The clock can be reset by pressing Down + B.
	ld a, [hl]
	or ~(PAD_DOWN + PAD_B)
	inc a
	jr z, .clock_reset

; The early game options can be reset by pressing Left + B.
	ld a, [hl]
	or ~(PAD_LEFT + PAD_B)
	inc a
	jr z, .early_option_reset

; Press Start or A to start the game.
	ld a, [hl]
	and PAD_START | PAD_A
	jr nz, .start_game
	ret

.done
	ld [wIntroSceneFrameCounter], a
; Return to the intro sequence.
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

.end
; Next scene
	ld hl, wJumptableIndex
	inc [hl]

; Fade out the title screen music
	xor a ; MUSIC_NONE
	ld [wMusicFadeIDLo], a
	ld [wMusicFadeIDHi], a
	ld hl, wMusicFade
	ld [hl], 8 ; 1 second

	ld hl, wTitleScreenTimer
	inc [hl]
	ret

.start_game
	xor a
	jr .done

.delete_save_data
	ld a, 1
	jr .done

.clock_reset
	ld a, 4
	jr .done

.early_option_reset
	ld a, 5
	jr .done

TitleScreenEnd:

; Wait until the music is done fading.

	ld hl, wTitleScreenTimer
	inc [hl]

	ld a, [wMusicFade]
	and a
	ret nz

	ld a, 2
	ld [wIntroSceneFrameCounter], a

; Back to the intro.
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

DeleteSaveData:
	farcall _DeleteSaveData
	jmp Init

ResetClock:
	farcall _ResetClock
	jmp Init

ResetInitialOptions:
	farcall _ResetInitialOptions
	jmp Init

Copyright:
	call ClearTileMap
	call LoadFrame
	ld hl, CopyrightGFX
	ld de, vTiles2 tile $60
	lb bc, BANK(CopyrightGFX), $1e
	call DecompressRequest2bpp
	hlcoord 2, 7
	ld de, CopyrightString
	rst PlaceString
	ret

CopyrightString:
INCLUDE "data/copyright.asm"
