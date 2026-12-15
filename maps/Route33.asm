Route33_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route33RainScript

	def_warp_events
	warp_event 11,  9, UNION_CAVE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 11, 11, BGEVENT_JUMPTEXT, Route33SignText

	def_object_events
	object_event  6, 13, SPRITE_HIKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerHikerAnthony, -1
	object_event 12, 17, SPRITE_SCHOOLGIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, PAL_NPC_DARK_RED, OBJECTTYPE_TRAINER, 3, TrainerSchoolgirlImogen, -1
	fruittree_event 14, 16, FRUITTREE_ROUTE_33, PECHA_BERRY, PAL_NPC_PINK

Route33RainScript:
	special Special_GetOvercastIndex
	ifequalfwd AZALEA_OVERCAST, .rain
	changemapblocks Route33_BlockData
	endcallback

.rain
	changemapblocks Route33Raining_BlockData
	endcallback

TrainerHikerAnthony:
	trainer HIKER, ANTHONY1, EVENT_BEAT_HIKER_ANTHONY, HikerAnthony1SeenText, HikerAnthony1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_HIKER_ANTHONY
	opentext
	checkflag ENGINE_ANTHONY_READY_FOR_REMATCH
	iftruefwd .Rematch
	checkflag ENGINE_DUNSPARCE_SWARM
	iftrue_jumpopenedtext HikerAnthonyDunsparceText
	checkcellnum PHONE_HIKER_ANTHONY
	iftruefwd .NumberAccepted
	checkevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	iftruefwd .AskAgain
	writetext HikerAnthony1AfterText
	promptbutton
	setevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	callstd asknumber1m
	sjumpfwd .AskForPhoneNumber

.AskAgain:
	callstd asknumber2m
.AskForPhoneNumber:
	askforphonenumber PHONE_HIKER_ANTHONY
	ifequalfwd $1, .PhoneFull
	ifequalfwd $2, .NumberDeclined
	gettrainername HIKER, ANTHONY1, STRING_BUFFER_3
	callstd registerednumberm
	jumpstd numberacceptedm

.Rematch:
	callstd rematchm
	winlosstext HikerAnthony1BeatenText, 0
	rematchbattle REMATCH_ANTHONY
	end

.NumberAccepted:
	jumpstd numberacceptedm

.NumberDeclined:
	jumpstd numberdeclinedm

.PhoneFull:
	jumpstd phonefullm

TrainerSchoolgirlImogen:
	trainer SCHOOLGIRL, IMOGEN, EVENT_BEAT_SCHOOLGIRL_IMOGEN, SchoolgirlImogenSeenText, SchoolgirlImogenBeatenText, 0, .Script, TRAINERPAL_DARK_SCHOOLGIRL

.Script:
	endifjustbattled
	jumpthistextfaceplayer

	text "I'm trying hard so"
	line "I can be the star"
	cont "in my class."
	done

HikerAnthony1SeenText:
	text "I came through the"
	line "tunnel, but I"

	para "still have plenty"
	line "of energy left."
	done

HikerAnthony1BeatenText:
	text "Whoa! You've got"
	line "more zip than me!"
	done

HikerAnthony1AfterText:
	text "We Hikers are at"
	line "our best in the"
	cont "mountains."
	done

HikerAnthonyDunsparceText:
	text "Hey, did you get a"
	line "Dunsparce?"

	para "I caught one too."

	para "Take a look at it"
	line "in the light. It's"
	cont "got a funny face!"
	done

SchoolgirlImogenSeenText:
	text "I'm the best in my"
	line "class at #mon."
	done

SchoolgirlImogenBeatenText:
	text "So there are bet-"
	line "ter trainers…"
	done

Route33SignText:
	text "Route 33"
	done
