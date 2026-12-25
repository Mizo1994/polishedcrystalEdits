LancesRoom_MapScriptHeader:
	def_scene_scripts
	scene_script LancesRoomLockDoorScene, SCENE_LANCESROOM_LOCK_DOOR
	scene_const SCENE_LANCESROOM_APPROACH_LANCE

	def_callbacks
	callback MAPCALLBACK_TILES, LancesRoomDoorCallback
	callback MAPCALLBACK_OBJECTS, LancesRoomObjectsCallback

	def_warp_events
	warp_event  6, 23, KARENS_ROOM, 3
	warp_event  7, 23, KARENS_ROOM, 4
	warp_event  6,  1, HALL_OF_FAME, 1
	warp_event  7,  1, HALL_OF_FAME, 2

	def_coord_events
	coord_event  6,  5, SCENE_LANCESROOM_APPROACH_LANCE, ApproachLanceFromLeftTrigger
	coord_event  7,  5, SCENE_LANCESROOM_APPROACH_LANCE, ApproachLanceFromRightTrigger

	def_bg_events

	def_object_events
	object_event  7,  3, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, LanceScript, EVENT_LANCES_ROOM_LANCE
	object_event  6,  7, SPRITE_MARY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LANCES_ROOM_OAK_AND_MARY
	object_event  6,  7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LANCES_ROOM_OAK_AND_MARY
	object_event  7,  8, SPRITE_COPYCAT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LANCES_ROOM_CHALLENGER

	object_const_def
	const LANCESROOM_LANCE
	const LANCESROOM_MARY
	const LANCESROOM_OAK
	const LANCESROOM_CHALLENGER

LancesRoomLockDoorScene:
	sdefer .Script
	end

.Script:
	applymovement PLAYER, WalkIntoEliteFourRoomMovement
	reanchormap
	playsound SFX_STRENGTH
	earthquake 80
	changeblock 6, 22, $26
	refreshmap
	closetext
	setscene SCENE_LANCESROOM_APPROACH_LANCE
	setevent EVENT_LANCES_ROOM_ENTRANCE_CLOSED
	end

WalkIntoEliteFourRoomMovement:
	step_up
	step_up
	step_up
	step_up
	step_end

LancesRoomDoorCallback:
	checkevent EVENT_LANCES_ROOM_ENTRANCE_CLOSED
	iffalsefwd .LanceEntranceOpen
	changeblock 6, 22, $26
.LanceEntranceOpen:
	checkevent EVENT_LANCES_ROOM_EXIT_OPEN
	iffalsefwd .LanceExitClosed
	changeblock 6, 0, $13
.LanceExitClosed:
	endcallback

LancesRoomObjectsCallback:
; After the first League win, the player defends the title against a challenger
	setevent EVENT_LANCES_ROOM_CHALLENGER
	checkevent EVENT_BEAT_ELITE_FOUR
	iftruefwd .TitleDefense
	clearevent EVENT_LANCES_ROOM_LANCE
	endcallback

.TitleDefense:
	setevent EVENT_LANCES_ROOM_LANCE
	endcallback

ApproachLanceFromLeftTrigger:
	special Special_FadeOutMusic
	checkevent EVENT_BEAT_ELITE_FOUR
	iffalsefwd .NoTitleDefense
	applymovement PLAYER, TitleDefenseFromLeftMovement
	sjump TitleDefenseScript

.NoTitleDefense:
	applymovement PLAYER, ApproachLanceFromLeftMovement
	sjumpfwd LanceScript

ApproachLanceFromRightTrigger:
	special Special_FadeOutMusic
	checkevent EVENT_BEAT_ELITE_FOUR
	iffalsefwd .NoTitleDefense
	applymovement PLAYER, TitleDefenseFromRightMovement
	sjump TitleDefenseScript

.NoTitleDefense:
	applymovement PLAYER, ApproachLanceFromRightMovement
LanceScript:
	turnobject LANCESROOM_LANCE, LEFT
	readvar VAR_BADGES
	ifequalfwd 16, .Rematch
	showtext .SeenText
	winlosstext .BeatenText, 0
	setlasttalked LANCESROOM_LANCE
	loadtrainer CHAMPION, LANCE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	showtext .AfterText
	sjumpfwd .EndBattle

.Rematch:
	showtext .SeenRematchText
	winlosstext .BeatenText, 0
	setlasttalked LANCESROOM_LANCE
	loadtrainer CHAMPION, LANCE2
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	showtext .AfterRematchText
.EndBattle:
	setevent EVENT_BEAT_CHAMPION_LANCE
	playsound SFX_ENTER_DOOR
	changeblock 6, 0, $13
	refreshmap
	closetext
	setevent EVENT_LANCES_ROOM_ENTRANCE_CLOSED
	musicfadeout MUSIC_BEAUTY_ENCOUNTER, $10
	pause 30
	showemote EMOTE_SHOCK, LANCESROOM_LANCE, 15
	turnobject LANCESROOM_LANCE, DOWN
	pause 10
	turnobject PLAYER, DOWN
	appear LANCESROOM_MARY
	applymovement LANCESROOM_MARY, .RushInMovement
	showtext .MaryText1
	appear LANCESROOM_OAK
	applymovement LANCESROOM_OAK, .WalkInMovement
	follow LANCESROOM_MARY, LANCESROOM_OAK
	applymovement LANCESROOM_MARY, .StepAsideMovement
	stopfollow
	turnobject LANCESROOM_OAK, UP
	turnobject LANCESROOM_LANCE, LEFT
	readvar VAR_BADGES
	ifnotequal 16, .DefaultOakSpeech
	checkevent EVENT_OPENED_MT_SILVER
	iffalsefwd .DefaultOakSpeech
	showtext .OakRematchSpeechText
	sjumpfwd .OakSpeechDone
.DefaultOakSpeech
	showtext .OakSpeechText
.OakSpeechDone
	applymovement LANCESROOM_MARY, .ApproachPlayerMovement
	turnobject PLAYER, LEFT
	showtext .MaryText2
	applymovement LANCESROOM_LANCE, .WalkTowardExitMovement
	turnobject PLAYER, UP
	showtext .LanceLeavingText
	follow LANCESROOM_LANCE, PLAYER
	turnobject LANCESROOM_MARY, UP
	turnobject LANCESROOM_OAK, UP
	applyonemovement LANCESROOM_LANCE, step_up
	stopfollow
	playsound SFX_EXIT_BUILDING
	disappear LANCESROOM_LANCE
	applyonemovement PLAYER, step_up
	playsound SFX_EXIT_BUILDING
	disappear PLAYER
	applymovement LANCESROOM_MARY, .TryToFollowMovement
	showemote EMOTE_SHOCK, LANCESROOM_MARY, 15
	opentext
	writetext .MaryText3
	pause 30
	closetext
	applymovement LANCESROOM_MARY, .RunBackAndForthMovement
	special FadeOutPalettes
	pause 15
	warpfacing UP, HALL_OF_FAME, 4, 13
	end

.SeenText:
	text "Lance: I've been"
	line "waiting for you."

	para "<PLAYER>!"

	para "I knew that you,"
	line "with your skills,"

	para "would eventually"
	line "reach me here."

	para "There's no need"
	line "for words now."

	para "We will battle to"
	line "determine who is"

	para "the stronger of"
	line "the two of us."

	para "As the most power-"
	line "ful trainer and as"

	para "the #mon League"
	line "Champion…"

	para "I, Lance the drag-"
	line "on master, accept"
	cont "your challenge!"
	done

.BeatenText:
	text "…It's over."

	para "But it's an odd"
	line "feeling."

	para "I'm not angry that"
	line "I lost. In fact, I"
	cont "feel happy."

	para "Happy that I"
	line "witnessed the rise"

	para "of a great new"
	line "Champion!"
	done

.AfterText:
	text "…Whew."

	para "You have become"
	line "truly powerful,"
	cont "<PLAYER>."

	para "Your #mon have"
	line "responded to your"

	para "strong and up-"
	line "standing nature."

	para "As a trainer, you"
	line "will continue to"

	para "grow strong with"
	line "your #mon."
	done

.SeenRematchText:
	text "Lance: There's no"
	line "need for words"
	cont "now."

	para "We will battle to"
	line "determine who is"

	para "the stronger of"
	line "the two of us."

	para "I, Lance the drag-"
	line "on master, accept"
	cont "your challenge!"
	done

.AfterRematchText:
	text "Just as I"
	line "expected."

	para "You and your"
	line "#mon make"
	cont "quite a team."

	para "As a trainer, you"
	line "will continue to"

	para "grow strong with"
	line "your #mon."
	done

.MaryText1:
	text "Mary: Oh, no!"
	line "It's all over!"

	para "Prof.Oak, if you"
	line "weren't so slow…"
	done

.OakSpeechText:
	text "Prof.Oak: Ah,"
	line "<PLAYER>!"

	para "It's been a long"
	line "while."

	para "You certainly look"
	line "more impressive."

	para "Your conquest of"
	line "the League is just"
	cont "fantastic!"

	para "Your dedication,"
	line "trust and love for"

	para "your #mon made"
	line "this happen."

	para "Your #mon were"
	line "outstanding too."

	para "Because they be-"
	line "lieved in you as a"

	para "trainer, they per-"
	line "severed."

	para "Congratulations,"
	line "<PLAYER>!"
	done

.OakRematchSpeechText:
	text "Prof.Oak: Ah,"
	line "<PLAYER>!"

	para "Your rematch with"
	line "the League was"
	cont "just fantastic!"

	para "It's clear to me"
	line "that you deeply"

	para "understand, trust,"
	line "and love #mon."

	para "Your team's out-"
	line "standing skills"
	cont "demonstrate that."

	para "I think you just"
	line "might be capable"

	para "of handling a"
	line "certain dangerous"
	cont "challenge."

	para "Come see me in my"
	line "lab after this!"
	done

.MaryText2:
	text "Mary: Let's inter-"
	line "view the brand new"
	cont "Champion!"
	done

.LanceLeavingText:
	text "Lance: This is"
	line "getting to be a"
	cont "bit too noisy…"

	para "<PLAYER>, could you"
	line "come with me?"
	done

.MaryText3:
	text "Mary: Oh, wait!"
	line "We haven't done"
	cont "the interview!"
	done

.RushInMovement:
	run_step_up
	run_step_up
	run_step_up
	turn_head_down
	step_end

.WalkInMovement:
	step_up
	step_up
	step_end

.StepAsideMovement:
	step_left
	turn_head_right
	step_end

.ApproachPlayerMovement:
	run_step_up
	turn_head_right
	step_end

.WalkTowardExitMovement:
	step_up
	step_left
	turn_head_down
	step_end

.TryToFollowMovement:
	step_up
	step_right
	turn_head_up
	step_end

.RunBackAndForthMovement:
	run_step_right
	run_step_right
	run_step_left
	run_step_left
	run_step_left
	run_step_right
	run_step_right
	run_step_right
	run_step_left
	run_step_left
	turn_head_up
	step_end

ApproachLanceFromLeftMovement:
	step_up
	step_up
	turn_head_right
	step_end

ApproachLanceFromRightMovement:
	step_up
	step_left
	step_up
	turn_head_right
	step_end

DEF NUM_TITLE_CHALLENGERS EQU 45

TitleDefenseScript:
	pause 20
.Reroll:
	random NUM_TITLE_CHALLENGERS
	ifequal 0, TitleDefenseLance
	ifequalfwd 1, TitleDefenseFalkner
	ifequalfwd 2, TitleDefenseBugsy
	ifequalfwd 3, TitleDefenseWhitney
	ifequalfwd 4, TitleDefenseMorty
	ifequalfwd 5, TitleDefenseChuck
	ifequal 6, TitleDefenseJasmine
	ifequal 7, TitleDefensePryce
	ifequal 8, TitleDefenseClair
	ifequal 9, TitleDefenseBrock
	ifequal 10, TitleDefenseMisty
	ifequal 11, TitleDefenseSurge
	ifequal 12, TitleDefenseErika
	ifequal 13, TitleDefenseJanine
	ifequal 14, TitleDefenseSabrina
	ifequal 15, TitleDefenseBlaine
	ifequal 16, TitleDefenseBlue
	ifequal 17, TitleDefenseRival
	ifequal 18, TitleDefenseLyra
	ifequal 19, TitleDefenseSteven
	ifequal 20, TitleDefenseCynthia
	ifequal 21, TitleDefenseKukui
	ifequal 22, TitleDefenseFlannery
	ifequal 23, TitleDefenseMaylene
	ifequal 24, TitleDefenseMarlon
	ifequal 25, TitleDefenseValerie
	ifequal 26, TitleDefensePiers
	ifequal 27, TitleDefenseLarry
	ifequal 28, TitleDefenseWalker
	ifequal 29, TitleDefenseJosiah
	ifequal 30, TitleDefenseBrooklyn
	ifequal 31, TitleDefenseRinji
	ifequal 32, TitleDefenseEdison
	ifequal 33, TitleDefenseAndre
	ifequal 34, TitleDefenseAyaka
	ifequal 35, TitleDefenseCadence
	ifequal 36, TitleDefenseBruce
	ifequal 37, TitleDefenseAdam
	ifequal 38, TitleDefenseCandela
	ifequal 39, TitleDefenseBlanche
	ifequal 40, TitleDefenseSpark
	ifequal 41, TitleDefenseSoren
	ifequal 42, TitleDefenseSkye
	ifequal 43, TitleDefenseLinus
	ifequal 44, TitleDefenseMagnus
	sjump .Reroll

TitleDefenseFalkner:
	variablesprite SPRITE_COPYCAT, SPRITE_FALKNER
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BLUE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseFalknerSeenText
	winlosstext TitleDefenseFalknerBeatenText, 0
	loadtrainer FALKNER, 2
	sjump TitleDefenseBattle

TitleDefenseBugsy:
	variablesprite SPRITE_COPYCAT, SPRITE_BUGSY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_GREEN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBugsySeenText
	winlosstext TitleDefenseBugsyBeatenText, 0
	loadtrainer BUGSY, 2
	sjump TitleDefenseBattle

TitleDefenseWhitney:
	variablesprite SPRITE_COPYCAT, SPRITE_WHITNEY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_RED
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseWhitneySeenText
	winlosstext TitleDefenseWhitneyBeatenText, 0
	loadtrainer WHITNEY, 2
	sjump TitleDefenseBattle

TitleDefenseMorty:
	variablesprite SPRITE_COPYCAT, SPRITE_MORTY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseMortySeenText
	winlosstext TitleDefenseMortyBeatenText, 0
	loadtrainer MORTY, 2
	sjump TitleDefenseBattle

TitleDefenseChuck:
	variablesprite SPRITE_COPYCAT, SPRITE_CHUCK
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseChuckSeenText
	winlosstext TitleDefenseChuckBeatenText, 0
	loadtrainer CHUCK, 2
	sjump TitleDefenseBattle

TitleDefenseJasmine:
	variablesprite SPRITE_COPYCAT, SPRITE_JASMINE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_RED
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseJasmineSeenText
	winlosstext TitleDefenseJasmineBeatenText, 0
	loadtrainer JASMINE, 2
	sjump TitleDefenseBattle

TitleDefensePryce:
	variablesprite SPRITE_COPYCAT, SPRITE_PRYCE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefensePryceSeenText
	winlosstext TitleDefensePryceBeatenText, 0
	loadtrainer PRYCE, 2
	sjump TitleDefenseBattle

TitleDefenseClair:
	variablesprite SPRITE_COPYCAT, SPRITE_CLAIR
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BLUE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseClairSeenText
	winlosstext TitleDefenseClairBeatenText, 0
	loadtrainer CLAIR, 2
	sjump TitleDefenseBattle

TitleDefenseBrock:
	checkevent EVENT_BEAT_BROCK
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_BROCK
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBrockSeenText
	winlosstext TitleDefenseBrockBeatenText, 0
	loadtrainer BROCK, 2
	sjump TitleDefenseBattle

TitleDefenseMisty:
	checkevent EVENT_BEAT_MISTY
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_MISTY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_ORANGE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseMistySeenText
	winlosstext TitleDefenseMistyBeatenText, 0
	loadtrainer MISTY, 2
	sjump TitleDefenseBattle

TitleDefenseSurge:
	checkevent EVENT_BEAT_LTSURGE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_SURGE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseSurgeSeenText
	winlosstext TitleDefenseSurgeBeatenText, 0
	loadtrainer LT_SURGE, 2
	sjump TitleDefenseBattle

TitleDefenseErika:
	checkevent EVENT_BEAT_ERIKA
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_ERIKA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_GREEN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseErikaSeenText
	winlosstext TitleDefenseErikaBeatenText, 0
	loadtrainer ERIKA, 2
	sjump TitleDefenseBattle

TitleDefenseJanine:
	checkevent EVENT_BEAT_JANINE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_JANINE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_PURPLE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseJanineSeenText
	winlosstext TitleDefenseJanineBeatenText, 0
	loadtrainer JANINE, 2
	sjump TitleDefenseBattle

TitleDefenseSabrina:
	checkevent EVENT_BEAT_SABRINA
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_SABRINA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_RED
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseSabrinaSeenText
	winlosstext TitleDefenseSabrinaBeatenText, 0
	loadtrainer SABRINA, 2
	sjump TitleDefenseBattle

TitleDefenseBlaine:
	checkevent EVENT_BEAT_BLAINE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_BLAINE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BROWN
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBlaineSeenText
	winlosstext TitleDefenseBlaineBeatenText, 0
	loadtrainer BLAINE, 2
	sjump TitleDefenseBattle

TitleDefenseBlue:
	checkevent EVENT_BEAT_BLUE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_BLUE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BLUE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBlueSeenText
	winlosstext TitleDefenseBlueBeatenText, 0
	loadtrainer BLUE, 2
	sjump TitleDefenseBattle

TitleDefenseSteven:
	checkevent EVENT_BEAT_STEVEN
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_STEVEN
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseStevenSeenText
	winlosstext TitleDefenseStevenBeatenText, 0
	loadtrainer STEVEN, 2
	sjump TitleDefenseBattle

TitleDefenseCynthia:
	checkevent EVENT_BEAT_CYNTHIA
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_CYNTHIA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseCynthiaSeenText
	winlosstext TitleDefenseCynthiaBeatenText, 0
	loadtrainer CYNTHIA, 2
	sjump TitleDefenseBattle

TitleDefenseKukui:
	checkevent EVENT_BEAT_KUKUI
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_KUKUI
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseKukuiSeenText
	winlosstext TitleDefenseKukuiBeatenText, 0
	loadtrainer KUKUI, 2
	sjump TitleDefenseBattle

TitleDefenseFlannery:
	checkevent EVENT_BEAT_FLANNERY
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_FLANNERY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseFlannerySeenText
	winlosstext TitleDefenseFlanneryBeatenText, 0
	loadtrainer FLANNERY, 2
	sjump TitleDefenseBattle

TitleDefenseMaylene:
	checkevent EVENT_BEAT_MAYLENE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_MAYLENE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseMayleneSeenText
	winlosstext TitleDefenseMayleneBeatenText, 0
	loadtrainer MAYLENE, 2
	sjump TitleDefenseBattle

TitleDefenseMarlon:
	checkevent EVENT_BEAT_MARLON
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_MARLON
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseMarlonSeenText
	winlosstext TitleDefenseMarlonBeatenText, 0
	loadtrainer MARLON, 3
	sjump TitleDefenseBattle

TitleDefenseValerie:
	checkevent EVENT_BEAT_VALERIE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_VALERIE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseValerieSeenText
	winlosstext TitleDefenseValerieBeatenText, 0
	loadtrainer VALERIE, 3
	sjump TitleDefenseBattle

TitleDefensePiers:
	checkevent EVENT_BEAT_PIERS
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_PIERS
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefensePiersSeenText
	winlosstext TitleDefensePiersBeatenText, 0
	loadtrainer PIERS, 2
	sjump TitleDefenseBattle

TitleDefenseLarry:
	checkevent EVENT_BEAT_LARRY
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_LARRY
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseLarrySeenText
	winlosstext TitleDefenseLarryBeatenText, 0
	loadtrainer LARRY, 2
	sjump TitleDefenseBattle

TitleDefenseWalker:
	checkevent EVENT_BEAT_WALKER
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_WALKER
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_BLUE
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseWalkerSeenText
	winlosstext TitleDefenseWalkerBeatenText, 0
	loadtrainer WALKER, 2
	sjump TitleDefenseBattle

TitleDefenseJosiah:
	variablesprite SPRITE_COPYCAT, SPRITE_JOSIAH
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseJosiahSeenText
	winlosstext TitleDefenseJosiahBeatenText, 0
	loadtrainer NALJO_JOSIAH, JOSIAH1
	sjump TitleDefenseBattle

TitleDefenseBrooklyn:
	variablesprite SPRITE_COPYCAT, SPRITE_BROOKLYN
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBrooklynSeenText
	winlosstext TitleDefenseBrooklynBeatenText, 0
	loadtrainer NALJO_BROOKLYN, BROOKLYN1
	sjump TitleDefenseBattle

TitleDefenseRinji:
	variablesprite SPRITE_COPYCAT, SPRITE_RINJI
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseRinjiSeenText
	winlosstext TitleDefenseRinjiBeatenText, 0
	loadtrainer NALJO_RINJI, RINJI1
	sjump TitleDefenseBattle

TitleDefenseEdison:
	variablesprite SPRITE_COPYCAT, SPRITE_EDISON
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseEdisonSeenText
	winlosstext TitleDefenseEdisonBeatenText, 0
	loadtrainer NALJO_EDISON, EDISON1
	sjump TitleDefenseBattle

TitleDefenseAndre:
	variablesprite SPRITE_COPYCAT, SPRITE_ANDRE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseAndreSeenText
	winlosstext TitleDefenseAndreBeatenText, 0
	loadtrainer NALJO_ANDRE, ANDRE1
	sjump TitleDefenseBattle

TitleDefenseAyaka:
	variablesprite SPRITE_COPYCAT, SPRITE_AYAKA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseAyakaSeenText
	winlosstext TitleDefenseAyakaBeatenText, 0
	loadtrainer NALJO_AYAKA, AYAKA1
	sjump TitleDefenseBattle

TitleDefenseCadence:
	variablesprite SPRITE_COPYCAT, SPRITE_CADENCE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseCadenceSeenText
	winlosstext TitleDefenseCadenceBeatenText, 0
	loadtrainer NALJO_CADENCE, CADENCE1
	sjump TitleDefenseBattle

TitleDefenseBruce:
	variablesprite SPRITE_COPYCAT, SPRITE_BRUCE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBruceSeenText
	winlosstext TitleDefenseBruceBeatenText, 0
	loadtrainer NALJO_BRUCE, BRUCE1
	sjump TitleDefenseBattle

TitleDefenseAdam:
	variablesprite SPRITE_COPYCAT, SPRITE_ADAM
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseAdamSeenText
	winlosstext TitleDefenseAdamBeatenText, 0
	loadtrainer NALJO_ADAM, ADAM1
	sjump TitleDefenseBattle

TitleDefenseSoren:
	variablesprite SPRITE_COPYCAT, SPRITE_SOREN
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseSorenSeenText
	winlosstext TitleDefenseSorenBeatenText, 0
	loadtrainer NALJO_SOREN, SOREN1
	sjump TitleDefenseBattle

TitleDefenseSkye:
	variablesprite SPRITE_COPYCAT, SPRITE_SKYE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseSkyeSeenText
	winlosstext TitleDefenseSkyeBeatenText, 0
	loadtrainer NALJO_SKYE, SKYE1
	sjump TitleDefenseBattle

TitleDefenseLinus:
	variablesprite SPRITE_COPYCAT, SPRITE_LINUS
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseLinusSeenText
	winlosstext TitleDefenseLinusBeatenText, 0
	loadtrainer NALJO_LINUS, LINUS1
	sjump TitleDefenseBattle

TitleDefenseMagnus:
	variablesprite SPRITE_COPYCAT, SPRITE_MAGNUS
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseMagnusSeenText
	winlosstext TitleDefenseMagnusBeatenText, 0
	loadtrainer NALJO_MAGNUS, MAGNUS1
	sjump TitleDefenseBattle

TitleDefenseCandela:
	checkevent EVENT_BEAT_CANDELA
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_CANDELA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseCandelaSeenText
	winlosstext TitleDefenseCandelaBeatenText, 0
	loadtrainer CANDELA, CANDELA2
	sjump TitleDefenseBattle

TitleDefenseBlanche:
	checkevent EVENT_BEAT_BLANCHE
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_BLANCHE
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseBlancheSeenText
	winlosstext TitleDefenseBlancheBeatenText, 0
	loadtrainer BLANCHE, BLANCHE2
	sjump TitleDefenseBattle

TitleDefenseSpark:
	checkevent EVENT_BEAT_SPARK
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_SPARK
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseSparkSeenText
	winlosstext TitleDefenseSparkBeatenText, 0
	loadtrainer SPARK_T, SPARK2
	sjump TitleDefenseBattle

TitleDefenseRival:
	checkevent EVENT_BEAT_RIVAL_FINAL_TEAM
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_RIVAL
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseRivalSeenText
	winlosstext TitleDefenseRivalBeatenText, 0
	; pick the team by the rival's own starter, as every earlier battle does
	checkevent EVENT_RIVAL_GOT_CHIKORITA
	iftruefwd .Chikorita
	checkevent EVENT_RIVAL_GOT_CYNDAQUIL
	iftruefwd .Cyndaquil
	loadtrainer RIVAL2, 6
	sjumpfwd TitleDefenseBattle

.Chikorita:
	loadtrainer RIVAL2, 4
	sjumpfwd TitleDefenseBattle

.Cyndaquil:
	loadtrainer RIVAL2, 5
	sjumpfwd TitleDefenseBattle

TitleDefenseLyra:
	checkevent EVENT_BEAT_LYRA_FINAL_TEAM
	iffalse TitleDefenseScript.Reroll
	variablesprite SPRITE_COPYCAT, SPRITE_LYRA
	setmapobjectpal LANCESROOM_CHALLENGER, PAL_NPC_DEFAULT
	scall TitleDefenseChallengerEnters
	showtext TitleDefenseLyraSeenText
	winlosstext TitleDefenseLyraBeatenText, 0
	; pick the team by Lyra's own starter, as every earlier battle does
	checkevent EVENT_LYRA_GOT_CYNDAQUIL
	iftruefwd .Cyndaquil
	checkevent EVENT_LYRA_GOT_TOTODILE
	iftruefwd .Totodile
	loadtrainer LYRA2, 1
	sjumpfwd TitleDefenseBattle

.Cyndaquil:
	loadtrainer LYRA2, 2
	sjumpfwd TitleDefenseBattle

.Totodile:
	loadtrainer LYRA2, 3
	sjumpfwd TitleDefenseBattle

TitleDefenseLance:
	moveobject LANCESROOM_LANCE, 7, 8
	appear LANCESROOM_LANCE
	applymovement LANCESROOM_LANCE, TitleDefenseChallengerApproachMovement
	showtext TitleDefenseLanceSeenText
	winlosstext TitleDefenseLanceBeatenText, 0
	setlasttalked LANCESROOM_LANCE
	loadtrainer CHAMPION, LANCE2
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject LANCESROOM_LANCE, UP
	sjumpfwd TitleDefenseLanceStepsAside

TitleDefenseChallengerEnters:
	moveobject LANCESROOM_CHALLENGER, 7, 8
	appear LANCESROOM_CHALLENGER
	special RefreshSprites
	applymovement LANCESROOM_CHALLENGER, TitleDefenseChallengerApproachMovement
	setlasttalked LANCESROOM_CHALLENGER
	end

TitleDefenseBattle:
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	turnobject LANCESROOM_CHALLENGER, UP
	pause 15
	applymovement LANCESROOM_CHALLENGER, TitleDefenseChallengerLeaveMovement
	disappear LANCESROOM_CHALLENGER
	moveobject LANCESROOM_LANCE, 7, 8
	appear LANCESROOM_LANCE
	applymovement LANCESROOM_LANCE, TitleDefenseChallengerApproachMovement
	showtext TitleDefenseLanceArrivesText
TitleDefenseLanceStepsAside:
	applymovement PLAYER, TitleDefensePlayerStepAsideMovement
	applymovement LANCESROOM_LANCE, TitleDefenseLanceStepUpMovement
	sjump LanceScript.EndBattle

TitleDefenseFromLeftMovement:
	step_up
	step_up
	step_right
	turn_head_down
	step_end

TitleDefenseFromRightMovement:
	step_up
	step_up
	turn_head_down
	step_end

TitleDefenseChallengerApproachMovement:
	step_up
	step_up
	step_up
	step_up
	step_end

TitleDefenseChallengerLeaveMovement:
	step_down
	step_down
	step_down
	step_down
	step_down
	step_end

TitleDefensePlayerStepAsideMovement:
	step_left
	turn_head_right
	step_end

TitleDefenseLanceStepUpMovement:
	step_up
	turn_head_left
	step_end

TitleDefenseLanceSeenText:
	text "Lance: <PLAYER>."
	line "Today I'm the"
	cont "challenger."

	para "I have trained"
	line "hard to reclaim"
	cont "this place."

	para "I, Lance the"
	line "dragon master,"
	cont "challenge the"
	cont "Champion!"
	done

TitleDefenseLanceBeatenText:
	text "…Magnificent."

	para "The title is truly"
	line "yours, Champion."
	done

TitleDefenseFalknerSeenText:
	text "So this is the"
	line "view from the top!"

	para "Champion <PLAYER>,"
	line "my bird #mon"
	cont "have flown higher"
	cont "than ever since"
	cont "our last battle."

	para "Today, the sky"
	line "over the League"
	cont "belongs to us!"
	done

TitleDefenseFalknerBeatenText:
	text "My wings were"
	line "clipped again…"

	para "You truly soar"
	line "above everyone,"
	cont "Champion!"
	done

TitleDefenseBugsySeenText:
	text "Hi, Champion! I've"
	line "been researching"
	cont "how to beat you."

	para "My bug #mon"
	line "have evolved their"
	cont "tactics. Let me"
	cont "test my theory!"
	done

TitleDefenseBugsyBeatenText:
	text "Fascinating… My"
	line "data was"
	cont "incomplete."

	para "I'll study this"
	line "battle for weeks!"
	done

TitleDefenseWhitneySeenText:
	text "Hiya, <PLAYER>! Bet"
	line "you didn't expect"
	cont "me!"

	para "I'm not gonna cry"
	line "this time. I'm"
	cont "gonna take that"
	cont "title!"
	done

TitleDefenseWhitneyBeatenText:
	text "Waaah! No fair!"
	line "You're too strong!"

	para "…Okay, okay. You"
	line "earned it, Champ."
	done

TitleDefenseMortySeenText:
	text "I foresaw this"
	line "moment, <PLAYER>."

	para "But the future is"
	line "not set in stone."
	cont "My ghosts will"
	cont "change it!"
	done

TitleDefenseMortyBeatenText:
	text "So this is the"
	line "future I saw…"

	para "You are still the"
	line "Champion, it"
	cont "seems."
	done

TitleDefenseChuckSeenText:
	text "WAHAHAH! Champion!"
	line "I trained under"
	cont "the waterfall"
	cont "every day for"
	cont "this!"

	para "My fists are"
	line "ready! Are yours?"
	done

TitleDefenseChuckBeatenText:
	text "Hwaaarrgh! What"
	line "power!"

	para "Back to the"
	line "waterfall for me!"
	done

TitleDefenseJasmineSeenText:
	text "…Um, hello,"
	line "<PLAYER>."

	para "I've grown much"
	line "stronger. My steel"
	cont "#mon won't bend"
	cont "this time."
	done

TitleDefenseJasmineBeatenText:
	text "…You're amazing."
	line "Even steel can't"
	cont "stand against you."
	done

TitleDefensePryceSeenText:
	text "Hmm. So the young"
	line "Champion awaits."

	para "Fifty years of ice"
	line "and snow have"
	cont "tempered my"
	cont "#mon. Let us"
	cont "see if your fire"
	cont "still burns!"
	done

TitleDefensePryceBeatenText:
	text "Hah! Your spirit"
	line "melts even the"
	cont "coldest winter."
	done

TitleDefenseClairSeenText:
	text "I am Clair, the"
	line "world's best"
	cont "dragon master!"

	para "That title should"
	line "be mine. Prepare"
	cont "yourself, <PLAYER>!"
	done

TitleDefenseClairBeatenText:
	text "…I lost again."

	para "Fine. You're still"
	line "the Champion. For"
	cont "now."
	done

TitleDefenseBrockSeenText:
	text "Hey, <PLAYER>! My"
	line "rock-solid defense"
	cont "has only gotten"
	cont "tougher."

	para "Let's see you"
	line "break through it!"
	done

TitleDefenseBrockBeatenText:
	text "You crushed even"
	line "my hardest rocks!"

	para "That's a true"
	line "Champion."
	done

TitleDefenseMistySeenText:
	text "Surprised? I came"
	line "all the way from"
	cont "Cerulean!"

	para "My water #mon"
	line "are going to wash"
	cont "that title right"
	cont "off you!"
	done

TitleDefenseMistyBeatenText:
	text "Ugh! You win this"
	line "time!"

	para "But I'll be back!"
	done

TitleDefenseSurgeSeenText:
	text "Hey, kid! Lt."
	line "Surge reporting"
	cont "for battle!"

	para "My electric"
	line "#mon will shock"
	cont "you right off that"
	cont "throne!"
	done

TitleDefenseSurgeBeatenText:
	text "Whoa! You're the"
	line "real deal, kid!"

	para "I salute you,"
	line "Champion!"
	done

TitleDefenseErikaSeenText:
	text "Oh, hello,"
	line "<PLAYER>. I nearly"
	cont "dozed off waiting…"

	para "My grass #mon"
	line "have bloomed"
	cont "beautifully. Shall"
	cont "we begin?"
	done

TitleDefenseErikaBeatenText:
	text "Oh my… You are as"
	line "splendid as ever,"
	cont "Champion."
	done

TitleDefenseJanineSeenText:
	text "Fufufu… Did you"
	line "sense me coming?"

	para "A ninja strikes"
	line "from the shadows."
	cont "Your title is"
	cont "mine!"
	done

TitleDefenseJanineBeatenText:
	text "Gah! You saw"
	line "through every"
	cont "trick!"

	para "Father would be"
	line "impressed."
	done

TitleDefenseSabrinaSeenText:
	text "I saw this battle"
	line "in a vision,"
	cont "<PLAYER>."

	para "But I could not"
	line "see who won. Let"
	cont "us find out"
	cont "together."
	done

TitleDefenseSabrinaBeatenText:
	text "Your power is"
	line "beyond my sight."

	para "The title stays"
	line "with you."
	done

TitleDefenseBlaineSeenText:
	text "Hah! Here's a quiz"
	line "for you, Champion!"

	para "What burns hotter"
	line "than a volcano? My"
	cont "passion to win!"
	done

TitleDefenseBlaineBeatenText:
	text "Hah! I've burned"
	line "out!"

	para "You got the answer"
	line "right, Champion!"
	done

TitleDefenseBlueSeenText:
	text "Yo, <PLAYER>!"
	line "Remember me? I"
	cont "used to be the"
	cont "Champion."

	para "I want that"
	line "feeling back."
	cont "Smell ya later,"
	cont "title!"
	done

TitleDefenseBlueBeatenText:
	text "…Tch. You've"
	line "really got it."

	para "Fine. Keep the"
	line "title warm for me."
	done

TitleDefenseRivalSeenText:
	text "…So you made it to"
	line "the top."

	para "I didn't come here"
	line "to talk. I came to"
	cont "take that title"
	cont "from you!"
	done

TitleDefenseRivalBeatenText:
	text "…Hmph. Fine."

	para "But I'm coming"
	line "back. Count on it."
	done

TitleDefenseLyraSeenText:
	text "<PLAYER>! Surprise!"
	line "I wanted to be"
	cont "your challenger!"

	para "My #mon and I"
	line "trained super"
	cont "hard. Here we go!"
	done

TitleDefenseLyraBeatenText:
	text "Aww! You're still"
	line "the best, <PLAYER>!"
	done

TitleDefenseStevenSeenText:
	text "Hello again,"
	line "<PLAYER>. I came to"
	cont "see how Johto's"
	cont "Champion shines."

	para "Show me your full"
	line "strength!"
	done

TitleDefenseStevenBeatenText:
	text "Splendid! Like a"
	line "polished gem."

	para "You are a worthy"
	line "Champion."
	done

TitleDefenseCynthiaSeenText:
	text "Hello, <PLAYER>."
	line "Champion to"
	cont "Champion, I"
	cont "couldn't resist."

	para "I won't hold back."
	line "Not even a little."
	done

TitleDefenseCynthiaBeatenText:
	text "Remarkable… That"
	line "was a battle I'll"
	cont "never forget."
	done

TitleDefenseKukuiSeenText:
	text "Alola, cousin! I"
	line "told you I'd come"
	cont "to the League!"

	para "My #mon and I"
	line "are fired up! Woo!"
	done

TitleDefenseKukuiBeatenText:
	text "Woo! What a"
	line "battle!"

	para "That's a Champion"
	line "move right there!"
	done

TitleDefenseFlannerySeenText:
	text "Hey! I'm all fired"
	line "up, Champion!"

	para "My fire #mon"
	line "will turn this"
	cont "hall into a sauna!"
	done

TitleDefenseFlanneryBeatenText:
	text "Ow, ow, ow! I got"
	line "burned!"

	para "You're too hot to"
	line "handle!"
	done

TitleDefenseMayleneSeenText:
	text "I came barefoot"
	line "all the way here"
	cont "to train with you!"

	para "Let's give it"
	line "everything we've"
	cont "got!"
	done

TitleDefenseMayleneBeatenText:
	text "You won… I need to"
	line "train even harder!"
	done

TitleDefenseMarlonSeenText:
	text "Hey there, Champ!"
	line "The waves brought"
	cont "me here!"

	para "Get ready to ride"
	line "the tide of my"
	cont "water #mon!"
	done

TitleDefenseMarlonBeatenText:
	text "Whoa, you calmed"
	line "the stormy sea!"

	para "Gnarly win, Champ!"
	done

TitleDefenseValerieSeenText:
	text "Oh! So you are the"
	line "Champion now…"

	para "My fairies would"
	line "like to dance with"
	cont "you. One last"
	cont "time."
	done

TitleDefenseValerieBeatenText:
	text "How lovely… Like a"
	line "butterfly in"
	cont "flight."
	done

TitleDefensePiersSeenText:
	text "This hall's got"
	line "great acoustics,"
	cont "Champ."

	para "Let's make some"
	line "noise and see"
	cont "who's still"
	cont "standing at the"
	cont "end!"
	done

TitleDefensePiersBeatenText:
	text "…Encore's over."
	line "You win, Champ."
	done

TitleDefenseLarrySeenText:
	text "Larry here. I'm on"
	line "the clock, so"
	cont "let's keep this"
	cont "short."

	para "Normal is strong,"
	line "Champion."
	done

TitleDefenseLarryBeatenText:
	text "I'll write this"
	line "one up as"
	cont "overtime."
	done

TitleDefenseWalkerSeenText:
	text "My son told me"
	line "about you,"
	cont "Champion."

	para "Let an old flier"
	line "show you how high"
	cont "the sky goes!"
	done

TitleDefenseWalkerBeatenText:
	text "Hahaha! The young"
	line "ones fly higher"
	cont "every year."
	done

TitleDefenseJosiahSeenText:
	text "Yo, Champ! It's"
	line "Josiah, all the"
	cont "way from Naljo!"

	para "I brought the sun"
	line "with me. Let's see"
	cont "if you melt!"
	done

TitleDefenseJosiahBeatenText:
	text "Sunset already?"
	line "What a battle,"
	cont "Champ!"
	done

TitleDefenseBrooklynSeenText:
	text "Hiya, Champion!"
	line "It's Brooklyn!"

	para "My team can put on"
	line "a real show. Don't"
	cont "blink, or you'll"
	cont "miss the finale!"
	done

TitleDefenseBrooklynBeatenText:
	text "Aww, no encore?"
	line "You stole the"
	cont "whole show!"
	done

TitleDefenseRinjiSeenText:
	text "Champion. I am"
	line "Rinji of Heath"
	cont "Village."

	para "Storms pass. The"
	line "forest remains."

	para "Let us see which"
	line "one you are."
	done

TitleDefenseRinjiBeatenText:
	text "Even old forests"
	line "fall one day."
	done

TitleDefenseEdisonSeenText:
	text "…Champion."
	line "I'm Edison."

	para "You're used to"
	line "being the fastest."

	para "In my dark room,"
	line "that won't help."
	done

TitleDefenseEdisonBeatenText:
	text "The lights are"
	line "back on. You win."
	done

TitleDefenseAndreSeenText:
	text "Champion! Andre"
	line "of Phacelia Town!"

	para "Burns, poison, any"
	line "pain at all…"

	para "We turn it all"
	line "into strength!"
	done

TitleDefenseAndreBeatenText:
	text "Hah! That hurt!"
	line "I loved it!"
	done

TitleDefenseAyakaSeenText:
	text "Do you feel it,"
	line "Champion? The air"
	cont "has turned foul."

	para "I'm Ayaka. Nobody"
	line "leaves my fog"
	cont "easily."
	done

TitleDefenseAyakaBeatenText:
	text "The fog has"
	line "cleared… You"
	cont "still stand."
	done

TitleDefenseCadenceSeenText:
	text "Hey, hey, Champ!"
	line "Cadence is here!"

	para "This big hall has"
	line "a killer echo!"

	para "Ready for the"
	line "loudest battle of"
	cont "your life?"
	done

TitleDefenseCadenceBeatenText:
	text "And that's the"
	line "last note! You"
	cont "rocked it!"
	done

TitleDefenseBruceSeenText:
	text "Champion! Bruce,"
	line "from Spurge City."

	para "I have tested this"
	line "team in the worst"
	cont "sandstorms."

	para "Now for the final"
	line "stress test!"
	done

TitleDefenseBruceBeatenText:
	text "Remarkable! You"
	line "passed every"
	cont "test!"
	done

TitleDefenseAdamSeenText:
	text "So you're the"
	line "Champion here?"

	para "I'm Adam. I didn't"
	line "come from Naljo to"
	cont "finish second."

	para "Once I get going,"
	line "nobody stops me!"
	done

TitleDefenseAdamBeatenText:
	text "No way! I had you"
	line "right there!"
	done

TitleDefenseSorenSeenText:
	text "...Champion."
	line "I'm Soren."

	para "I've watched all"
	line "your battles."

	para "I know just where"
	line "to aim."
	done

TitleDefenseSorenBeatenText:
	text "Hm. A clean loss."
	line "No excuses."
	done

TitleDefenseSkyeSeenText:
	text "Ready? OK! It's"
	line "Skye, and I made"
	cont "it to the top!"

	para "When my team gets"
	line "dancing, nobody"
	cont "keeps up!"
	done

TitleDefenseSkyeBeatenText:
	text "What a finish!"
	line "Let's hear it for"
	cont "the Champion!"
	done

TitleDefenseLinusSeenText:
	text "Champion! Linus,"
	line "weather research."

	para "My forecast for"
	line "this room is a"
	cont "long, hard hail."
	done

TitleDefenseLinusBeatenText:
	text "The forecast was"
	line "wrong! Wonderful!"
	done

TitleDefenseMagnusSeenText:
	text "Peace, Champion!"
	line "Magnus greets you."

	para "Big or small, it"
	line "doesn't matter."

	para "The first strike"
	line "decides it all!"
	done

TitleDefenseMagnusBeatenText:
	text "Calm to the end!"
	line "You are a true"
	cont "Champion."
	done

TitleDefenseCandelaSeenText:
	text "Champion! It's"
	line "Candela!"

	para "I don't hold back,"
	line "even if it hurts."

	para "Give me everything"
	line "you've got!"
	done

TitleDefenseCandelaBeatenText:
	text "What a fire! You"
	line "burned brighter"
	cont "than me!"
	done

TitleDefenseBlancheSeenText:
	text "Champion. I have"
	line "studied your past"
	cont "battles."

	para "My conclusion:"
	line "rain will fall,"
	cont "and so will you."
	done

TitleDefenseBlancheBeatenText:
	text "My data did not"
	line "predict this"
	cont "outcome."
	done

TitleDefenseSparkSeenText:
	text "Hey, Champ! Spark"
	line "here!"

	para "My gut told me"
	line "today's the day."

	para "Try and catch us"
	line "if you can!"
	done

TitleDefenseSparkBeatenText:
	text "Ha! You caught us!"
	line "Great battle,"
	cont "Champ!"
	done

TitleDefenseLanceArrivesText:
	text "Lance: Splendid,"
	line "<PLAYER>!"

	para "You have defended"
	line "the Champion's"
	cont "title with honor!"
	done
