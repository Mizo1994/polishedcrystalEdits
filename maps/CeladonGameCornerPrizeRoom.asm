DEF CELADONGAMECORNERPRIZEROOM_TM32_COINS EQU 3500
DEF CELADONGAMECORNERPRIZEROOM_TM06_COINS EQU 5500
DEF CELADONGAMECORNERPRIZEROOM_TM68_COINS EQU 7500

CeladonGameCornerPrizeRoom_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  3,  7, CELADON_CITY, 7
	warp_event  4,  7, CELADON_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  1, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonGameCornerTMVendor, -1
	object_event  5,  1, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonGameCornerPokemonVendor, -1
	object_event  0,  3, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonGameCornerPrizeRoomGentlemanText, -1
	object_event  5,  5, SPRITE_PHARMACIST, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, CeladonGameCornerPrizeRoomPharmacistText, -1

CeladonGameCornerTMVendor:
	faceplayer
	opentext
	writetext CeladonPrizeRoom_PrizeVendorIntroText
	waitbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext CeladonPrizeRoom_NoCoinCaseText
	writetext CeladonPrizeRoom_AskWhichPrizeText
CeladonPrizeRoom_tmcounterloop:
	special Special_DisplayCoinCaseBalance
	loadmenu CeladonPrizeRoom_TMMenuDataHeader
	verticalmenu
	closewindow
	ifequalfwd $1, .doubleteam
	ifequalfwd $2, .toxic
	ifequalfwd $3, .gigaimpact
	jumpopenedtext CeladonPrizeRoom_ComeAgainText

.doubleteam
	checktmhm TM_DOUBLE_TEAM
	iftruefwd CeladonPrizeRoom_alreadyhavetm
	checkcoins CELADONGAMECORNERPRIZEROOM_TM32_COINS
	ifequalfwd HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	gettmhmname TM_DOUBLE_TEAM, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuytm
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	givetmhm TM_DOUBLE_TEAM
	takecoins CELADONGAMECORNERPRIZEROOM_TM32_COINS
	sjumpfwd CeladonPrizeRoom_purchased

.toxic
	checktmhm TM_TOXIC
	iftruefwd CeladonPrizeRoom_alreadyhavetm
	checkcoins CELADONGAMECORNERPRIZEROOM_TM06_COINS
	ifequalfwd HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	gettmhmname TM_TOXIC, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuytm
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	givetmhm TM_TOXIC
	takecoins CELADONGAMECORNERPRIZEROOM_TM06_COINS
	sjumpfwd CeladonPrizeRoom_purchased

.gigaimpact
	checktmhm TM_GIGA_IMPACT
	iftruefwd CeladonPrizeRoom_alreadyhavetm
	checkcoins CELADONGAMECORNERPRIZEROOM_TM68_COINS
	ifequalfwd HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	gettmhmname TM_GIGA_IMPACT, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuytm
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	givetmhm TM_GIGA_IMPACT
	takecoins CELADONGAMECORNERPRIZEROOM_TM68_COINS
	sjumpfwd CeladonPrizeRoom_purchased

CeladonPrizeRoom_askbuy:
	writetext CeladonPrizeRoom_ConfirmPurchaseText
	yesorno
	end

CeladonPrizeRoom_askbuytm:
	writetext CeladonPrizeRoom_ConfirmTMPurchaseText
	yesorno
	end

CeladonPrizeRoom_purchased:
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	sjump CeladonPrizeRoom_tmcounterloop

CeladonPrizeRoom_alreadyhavetm:
	writetext CeladonPrizeRoom_AlreadyHaveTMText
	waitbutton
	sjump CeladonPrizeRoom_tmcounterloop

CeladonPrizeRoom_notenoughcoins:
	jumpthisopenedtext

	text "You don't have"
	line "enough coins."
	done

CeladonPrizeRoom_TMMenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, 11
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 4 ; items
	db "TM32    {d:CELADONGAMECORNERPRIZEROOM_TM32_COINS}@"
	db "TM06    {d:CELADONGAMECORNERPRIZEROOM_TM06_COINS}@"
	db "TM68    {d:CELADONGAMECORNERPRIZEROOM_TM68_COINS}@"
	db "Cancel@"

CeladonGameCornerPokemonVendor:
	faceplayer
	opentext
	writetext CeladonPrizeRoom_PrizeVendorIntroText
	waitbutton
	checkkeyitem COIN_CASE
	iffalse_jumpopenedtext CeladonPrizeRoom_NoCoinCaseText
.loop
	writetext CeladonPrizeRoom_AskWhichPrizeText
	waitbutton
	setval PRIZES_CELADON
	reanchormap
	special PrizeMonMenu
	closetext
	opentext
	ifequalfwd $1, .absol
	ifequalfwd $2, .larvesta
	ifequalfwd $3, .beldum
	ifequalfwd $4, .deino
	ifequalfwd $5, .jangmo_o
	ifequalfwd $6, .drampa
	jumpopenedtext CeladonPrizeRoom_ComeAgainText

.absol
	checkcoins CELADONGAMECORNERPRIZEROOM_ABSOL_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname ABSOL, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke ABSOL, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval ABSOL
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_ABSOL_COINS
	sjump .loop

.larvesta
	checkcoins CELADONGAMECORNERPRIZEROOM_LARVESTA_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname LARVESTA, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke LARVESTA, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval LARVESTA
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_LARVESTA_COINS
	sjump .loop

.beldum
	checkcoins CELADONGAMECORNERPRIZEROOM_BELDUM_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname BELDUM, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke BELDUM, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval BELDUM
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_BELDUM_COINS
	sjump .loop

.deino
	checkcoins CELADONGAMECORNERPRIZEROOM_DEINO_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname DEINO, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke DEINO, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval DEINO
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_DEINO_COINS
	sjump .loop

.jangmo_o
	checkcoins CELADONGAMECORNERPRIZEROOM_JANGMO_O_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname JANGMO_O, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke JANGMO_O, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval JANGMO_O
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_JANGMO_O_COINS
	sjump .loop

.drampa
	checkcoins CELADONGAMECORNERPRIZEROOM_DRAMPA_COINS
	ifequal HAVE_LESS, CeladonPrizeRoom_notenoughcoins
	getmonname DRAMPA, STRING_BUFFER_3
	scall CeladonPrizeRoom_askbuy
	iffalse_jumpopenedtext CeladonPrizeRoom_ComeAgainText
	waitsfx
	playsound SFX_TRANSACTION
	writetext CeladonPrizeRoom_HereYouGoText
	waitbutton
	givepoke DRAMPA, CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	iffalse_jumpopenedtext CeladonPrizeRoom_NotEnoughRoomText
	setmonval DRAMPA
	special Special_GameCornerPrizeMonCheckDex
	takecoins CELADONGAMECORNERPRIZEROOM_DRAMPA_COINS
	sjump .loop

CeladonGameCornerPrizeRoomGentlemanText:
	text "I wanted Beldum,"
	line "but I was short by"
	cont "100 coins…"
	done

CeladonGameCornerPrizeRoomPharmacistText:
	text "Whew…"

	para "I've got to stay"
	line "calm and cool…"

	para "I can't lose my"
	line "cool, or I'll lose"
	cont "all my money…"
	done

CeladonPrizeRoom_PrizeVendorIntroText:
	text "Welcome!"

	para "We exchange your"
	line "coins for fabulous"
	cont "prizes!"
	done

CeladonPrizeRoom_AskWhichPrizeText:
	text "Which prize would"
	line "you like?"
	done

CeladonPrizeRoom_ConfirmPurchaseText:
	text "OK, so you wanted"
	line "a "
	text_ram wStringBuffer3
	text "?"
	done

CeladonPrizeRoom_ConfirmTMPurchaseText:
	text "OK, so you wanted"
	line ""
	text_ram wStringBuffer3
	text "?"
	done

CeladonPrizeRoom_HereYouGoText:
	text "Here you go!"
	done

CeladonPrizeRoom_AlreadyHaveTMText:
	text "You already have"
	line "that TM."
	done


CeladonPrizeRoom_NotEnoughRoomText:
	text "Wait, no, you have"
	line "no room for it."

	para "I'll return your"
	line "coins back to you."
	done

CeladonPrizeRoom_ComeAgainText:
	text "Oh. Please come"
	line "back with coins!"
	done

CeladonPrizeRoom_NoCoinCaseText:
	text "Oh? You don't have"
	line "a Coin Case."
	done
