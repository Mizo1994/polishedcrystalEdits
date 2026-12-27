PsychicInversHouse_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  2,  7, ROUTE_16_WEST, 1
	warp_event  3,  7, ROUTE_16_WEST, 1

	def_coord_events

	def_bg_events
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf

	def_object_events
	object_event  2,  2, SPRITE_PSYCHIC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, PsychicInverScript, -1
	object_event  6,  3, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, PsychicInversHouseHexManiacText, -1

	object_const_def
	const PSYCHICINVERSHOUSE_INVER

PsychicInverScript:
	checkflag ENGINE_FOUGHT_PSYCHIC_INVER
	iftrue_jumptextfaceplayer PsychicInverTomorrowText
	faceplayer
	opentext
	writetext PsychicInverGreetingText
	yesorno
	iffalse_jumpopenedtext PsychicInverNoText
	writetext PsychicInverYesText
	waitbutton
	closetext
	setflag ENGINE_FOUGHT_PSYCHIC_INVER
	winlosstext PsychicInverBeatenText, 0
	setlasttalked PSYCHICINVERSHOUSE_INVER
	special PickPsychicInverParty
	loadtrainer INVER, 1
	loadvar VAR_BATTLETYPE, BATTLETYPE_INVERSE
	startbattle
	reloadmapafterbattle
	opentext
	readmem wInverseBattleScore
	ifequalfwd 0, .Score0
	ifgreater 127, .Score0 ; negative
	ifless 4, .Score1_3
	ifless 7, .Score4_6
	ifless 10, .Score7_9
	writetext InverseBattle10PointRewardText
	scall .OfferReward
	verbosegiveitems_unsafe RARE_CANDY, 3
	endtext

; Any daily reward that doesn't fit in the Bag is forfeited,
; so all of these use the _unsafe macros.
.Score0
	writetext InverseBattle0PointRewardText
	waitbutton
	writetext PsychicInverZeroRewardText
	promptbutton
	verbosegiveitem_unsafe SITRUS_BERRY
	endtext

.Score1_3
	writetext InverseBattle1_3PointRewardText
	scall .OfferReward
	verbosegiveitems_unsafe SITRUS_BERRY, 5
	verbosegiveitems_unsafe LUM_BERRY, 2
	endtext

.Score4_6
	writetext InverseBattle4_6PointRewardText
	scall .OfferReward
	verbosegiveitems_unsafe SITRUS_BERRY, 5
	random MARANGABERRY - LIECHI_BERRY + 1 ; only the rare berries
	addval LIECHI_BERRY
	verbosegiveitems_unsafe ITEM_FROM_MEM, 5
	endtext

.Score7_9
	writetext InverseBattle7_9PointRewardText
	scall .OfferReward
	random NUM_STONES
	addval FIRST_STONE
	verbosegiveitem_unsafe ITEM_FROM_MEM
	scall .GiveVitamin
	scall .GiveVitamin
	endtext

.OfferReward
	waitbutton
	writetext PsychicInverRewardText
	promptbutton
	end

.GiveVitamin
	random ZINC - HP_UP + 1
	addval HP_UP
	verbosegiveitem_unsafe ITEM_FROM_MEM
	end

PsychicInverGreetingText:
	text "Oh. I wasn't ex-"
	line "pecting a visitor"
	cont "here. Hmm…"

	para "Shall we have a"
	line "rather strange"
	cont "battle?"

	para "I call this an"
	line "Inverse Battle!"

	para "What do you think?"
	line "Would you care to"
	cont "try an Inverse"
	cont "Battle?"
	done

PsychicInverNoText:
	text "Oh, I see… That's"
	line "too bad."

	para "If you change your"
	line "mind, come again."
	done

PsychicInverYesText:
	text "Super effective"
	line "moves will not be"
	cont "very effective,"
	cont "and vice-versa."
	done

PsychicInverBeatenText:
	text "That battle may"
	line "have tired me out"

	para "even more than my"
	line "#mon…"
	done

InverseBattle0PointRewardText:
	text "I'm not sure if"
	line "you understand"
	cont "Inverse Battles…"
	done

InverseBattle1_3PointRewardText:
	text "You understand"
	line "Inverse Battles…"
	done

InverseBattle4_6PointRewardText:
	text "You understand"
	line "Inverse Battles"
	cont "pretty well."
	done

InverseBattle7_9PointRewardText:
	text "You understand"
	line "Inverse Battles"
	cont "perfectly!"
	done

InverseBattle10PointRewardText:
	text "You're an expert at"
	line "Inverse Battles."

	para "I'm no match for"
	line "you."
	done

PsychicInverZeroRewardText:
	text "Still, I'll give"
	line "you a little some-"
	cont "thing, so be sure"
	cont "to come try again!"
	done

PsychicInverRewardText:
	text "I've got a little"
	line "something for an"
	cont "opponent like you!"

	para "Here! Take it!"
	done

PsychicInverTomorrowText:
	text "This strange power"
	line "that reverses type"
	cont "matchups…"

	para "I can't use it very"
	line "often."

	para "Please come back"
	line "tomorrow."
	done

PsychicInversHouseHexManiacText:
	text "My brother has a"
	line "mysterious power!"

	para "He can reverse"
	line "type matchups!"
	cont "It's really crazy!"

	para "Super effective"
	line "and not very eff-"
	cont "moves get swapped!"
	done
