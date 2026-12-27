OaksLab_MapScriptHeader:
	def_scene_scripts

	def_callbacks

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  6,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  1, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  0,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  1,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  2,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  3,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  6,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  7,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  8,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  9,  7, BGEVENT_JUMPSTD, difficultbookshelf
	bg_event  4,  0, BGEVENT_JUMPTEXT, OaksLabPoster1Text
	bg_event  5,  0, BGEVENT_JUMPTEXT, OaksLabPoster2Text
	bg_event  0,  1, BGEVENT_JUMPTEXT, OaksLabPCText

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, -1
	object_event  9,  3, SPRITE_MON_ICON, SPRITEMOVEDATA_STILL, 0, EEVEE, -1, PAL_MON_WHITE_BROWN, OBJECTTYPE_SCRIPT, NO_FORM, EeveeDollScript, EVENT_DECO_EEVEE_DOLL
	object_event  1,  8, SPRITE_AROMA_LADY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 0, 1, -1, PAL_NPC_GREEN, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant1Text, -1
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant2Text, -1
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptextfaceplayer, OaksAssistant3Text, -1
	object_event  2,  1, SPRITE_BOOK_PAPER_POKEDEX, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, PAL_NPC_RED, OBJECTTYPE_COMMAND, jumptext, OaksLabPokedexText, -1
	object_event  6,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_RED, OBJECTTYPE_SCRIPT, 0, OaksLabFirePokeBallScript, EVENT_GOT_A_POKEMON_FROM_OAK
	object_event  7,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_BLUE, OBJECTTYPE_SCRIPT, 0, OaksLabWaterPokeBallScript, EVENT_GOT_A_POKEMON_FROM_OAK
	object_event  8,  3, SPRITE_BALL_CUT_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, PAL_NPC_ENV_GREEN, OBJECTTYPE_SCRIPT, 0, OaksLabGrassPokeBallScript, EVENT_GOT_A_POKEMON_FROM_OAK

	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_EEVEE_DOLL
	const OAKSLAB_ASSISTANT1
	const OAKSLAB_ASSISTANT2
	const OAKSLAB_ASSISTANT3
	const OAKSLAB_POKEDEX
	const OAKSLAB_POKE_BALL1
	const OAKSLAB_POKE_BALL2
	const OAKSLAB_POKE_BALL3

Oak:
	faceplayer
	opentext
	checkevent EVENT_OPENED_MT_SILVER
	iftruefwd .GiveStarter
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iftruefwd .GiveStarter
	writetext OakWelcomeKantoText
	promptbutton
	setevent EVENT_TALKED_TO_OAK_IN_KANTO
.GiveStarter:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iftruefwd .CheckBadges
	checkevent EVENT_GOT_A_POKEMON_FROM_IVY
	iffalsefwd .CheckBadges
	; only once per visit, so that Oak can still talk about the badges
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .CheckBadges
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	jumpopenedtext OakLabGiveStarterText

.CheckBadges:
	checkevent EVENT_OPENED_MT_SILVER
	iftruefwd .CheckPokedex
	checkevent EVENT_BEAT_ELITE_FOUR_AGAIN
	iftruefwd .BattleOak
	readvar VAR_BADGES
	ifequalfwd 16, .Complain1
	ifequalfwd  8, .Complain2
	writetext OakYesKantoBadgesText
	promptbutton
.CheckPokedex:
	checkkeyitem CATCH_CHARM
	iftruefwd .GotCatchCharm
	writetext OakLabCatchMoreText
	promptbutton
	verbosegivekeyitem CATCH_CHARM
	writetext OakLabCatchCharmText
	waitbutton
.GotCatchCharm
	writetext OakLabDexCheckText
	waitbutton
	special ProfOaksPCBoot
	checkkeyitem OVAL_CHARM
	iftruefwd .NoOvalCharm
	setval16 NUM_POKEMON
	special CountSeen
	iffalsefwd .NoOvalCharm
	writetext OakLabSeenAllText
	promptbutton
	verbosegivekeyitem OVAL_CHARM
	writetext OakLabOvalCharmText
	waitbutton
.NoOvalCharm
	checkkeyitem SHINY_CHARM
	iftruefwd .NoShinyCharm
	setval16 NUM_POKEMON
	special CountCaught
	iffalsefwd .NoShinyCharm
	writetext OakLabCaughtAllText
	promptbutton
	verbosegivekeyitem SHINY_CHARM
	writetext OakLabShinyCharmText
	waitbutton
.NoShinyCharm
	jumpthisopenedtext

	text "If you're in the"
	line "area, I hope you"
	cont "come visit again."
	done

.BattleOak:
	checkevent EVENT_LISTENED_TO_OAK_INTRO
	iftruefwd .HeardIntro
	writetext OakMightBeReadyText
	waitbutton
	setevent EVENT_LISTENED_TO_OAK_INTRO
.HeardIntro:
	writetext OakChallengeText
	yesorno
	iffalsefwd .NotReady
	writetext OakSeenText
	waitbutton
	closetext
	winlosstext OakWinText, 0
	setlasttalked OAKSLAB_OAK
	loadtrainer PROF_OAK, 1
	startbattle
	reloadmapafterbattle
	opentext
	writetext OakOpenMtSilverText
	promptbutton
	setevent EVENT_BEAT_PROF_OAK
	setevent EVENT_OPENED_MT_SILVER
	sjump .CheckPokedex

.NotReady:
	writetext OakRefusedText
	promptbutton
	sjump .CheckPokedex

.Complain1:
	writetext OakNoEliteFourRematchText
	promptbutton
	sjump .CheckPokedex

.Complain2:
	writetext OakNoKantoBadgesText
	promptbutton
	sjump .CheckPokedex

OaksLabFirePokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iftrue_jumptext OakLabOneStarterText
	checkevent EVENT_GOT_A_POKEMON_FROM_IVY
	iffalse_jumptext OakLabPokeBallText
	turnobject OAKSLAB_OAK, RIGHT
	opentext
	scall OaksLabOfferStarterScript
	writetext OakLabFireStartersText
	waitbutton
.Menu:
	setval STARTERS_FIRE
	reanchormap
	special ExtraStarterMenu
	closetext
	iffalse_jumptext OakLabDidntChooseText
	opentext
	writetext OakLabTakeStarterText
	yesorno
	iffalse .Menu
	writetext OakLabChoseStarterText
	promptbutton
	waitsfx
	special GiveOakStarter
	iffalse_jumpopenedtext OakLabPartyAndBoxFullText
	closetext
	disappear OAKSLAB_POKE_BALL1 ; sets EVENT_GOT_A_POKEMON_FROM_OAK
	end

OaksLabWaterPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iftrue_jumptext OakLabOneStarterText
	checkevent EVENT_GOT_A_POKEMON_FROM_IVY
	iffalse_jumptext OakLabPokeBallText
	turnobject OAKSLAB_OAK, RIGHT
	opentext
	scall OaksLabOfferStarterScript
	writetext OakLabWaterStartersText
	waitbutton
.Menu:
	setval STARTERS_WATER
	reanchormap
	special ExtraStarterMenu
	closetext
	iffalse_jumptext OakLabDidntChooseText
	opentext
	writetext OakLabTakeStarterText
	yesorno
	iffalse .Menu
	writetext OakLabChoseStarterText
	promptbutton
	waitsfx
	special GiveOakStarter
	iffalse_jumpopenedtext OakLabPartyAndBoxFullText
	closetext
	disappear OAKSLAB_POKE_BALL2 ; sets EVENT_GOT_A_POKEMON_FROM_OAK
	end

OaksLabGrassPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_OAK
	iftrue_jumptext OakLabOneStarterText
	checkevent EVENT_GOT_A_POKEMON_FROM_IVY
	iffalse_jumptext OakLabPokeBallText
	turnobject OAKSLAB_OAK, RIGHT
	opentext
	scall OaksLabOfferStarterScript
	writetext OakLabGrassStartersText
	waitbutton
.Menu:
	setval STARTERS_GRASS
	reanchormap
	special ExtraStarterMenu
	closetext
	iffalse_jumptext OakLabDidntChooseText
	opentext
	writetext OakLabTakeStarterText
	yesorno
	iffalse .Menu
	writetext OakLabChoseStarterText
	promptbutton
	waitsfx
	special GiveOakStarter
	iffalse_jumpopenedtext OakLabPartyAndBoxFullText
	closetext
	disappear OAKSLAB_POKE_BALL3 ; sets EVENT_GOT_A_POKEMON_FROM_OAK
	end

OaksLabOfferStarterScript:
; If the player goes for a Poke Ball without talking to Oak first
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftruefwd .done
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	writetext OakLabGiveStarterText
	promptbutton
.done
	end

EeveeDollScript:
	turnobject OAKSLAB_OAK, RIGHT
	opentext
	writetext ProfOakEeveeDollTradeText
	waitbutton
	checkitem EVERSTONE
	iffalse_jumpopenedtext NoEverstoneText
	writetext WantToTradeText
	yesorno
	iffalse_jumpopenedtext NoTradeText
	takeitem EVERSTONE
	disappear OAKSLAB_EEVEE_DOLL
	setevent EVENT_DECO_EEVEE_DOLL
	writetext EeveeDollText
	playsound SFX_ITEM
	pause 60
	waitbutton
	writetext EeveeDollSentText
	waitbutton
	jumpthisopenedtext

	text "Prof.Oak: Set it"
	line "somewhere you can"
	cont "appreciate it!"
	done

OakWelcomeKantoText:
	text "Oak: Ah, <PLAYER>!"
	line "It's good of you"

	para "to come all this"
	line "way to Kanto."

	para "What do you think"
	line "of the trainers"

	para "out here?"
	line "Pretty tough, huh?"
	done

OakLabGiveStarterText:
	text "Oak: Oh, so Prof."
	line "Ivy says hello?"

	para "Thanks for convey-"
	line "ing her message,"
	cont "<PLAYER>."

	para "She's a good friend"
	line "of mine."

	para "If she gave you a"
	line "#mon, let me do"
	cont "the same!"

	para "Choose one from"
	line "the # Balls on"
	cont "my table!"
	done

OakLabPokeBallText:
	text "It contains a"
	line "#mon raised by"
	cont "Prof.Oak."
	done

OakLabOneStarterText:
	text "You already chose"
	line "a #mon."
	done

OakLabFireStartersText:
	text "Oak: That Ball is"
	line "for fire #mon."

	para "You can pick any"
	line "one of the seven!"
	done

OakLabWaterStartersText:
	text "Oak: That Ball is"
	line "for water #mon."

	para "You can pick any"
	line "one of the six!"
	done

OakLabGrassStartersText:
	text "Oak: That Ball is"
	line "for grass #mon."

	para "You can pick any"
	line "one of the six!"
	done

OakLabTakeStarterText:
	text "Oak: So, you want"
	line ""
	text_ram wStringBuffer3
	text "?"
	done

OakLabDidntChooseText:
	text "Oak: Take your"
	line "time, <PLAYER>."
	done

OakLabChoseStarterText:
	text "Oak: Good choice!"
	line "Take good care"
	cont "of it."
	done

OakLabPartyAndBoxFullText:
	text "Hm, you don't have"
	line "room for it, and"
	cont "your Box is full."
	done

OakLabDexCheckText:
	text "How is your #-"
	line "dex coming?"

	para "Let's see…"
	done

OakLabCatchMoreText:
	text "I want to thank"
	line "you for being of"

	para "such help with"
	line "filling out the"
	cont "#dex."

	para "Take this as a"
	line "reward for your"
	cont "hard work!"
	done

OakLabCatchCharmText:
	text "Holding a Catch"
	line "Charm will improve"

	para "your chances of a"
	line "critical capture."

	para "That's when your"
	line "# Ball is"

	para "thrown just right"
	line "and is more likely"
	cont "to succeed!"
	done

OakLabSeenAllText:
	text "You've been meeting"
	line "new #mon at a"

	para "good clip, haven't"
	line "you?"

	para "Take this as a"
	line "reward for your"
	cont "hard work!"
	done

OakLabOvalCharmText:
	text "Holding an Oval"
	line "Charm will improve"

	para "your chances of"
	line "finding an Egg at"
	cont "the Day-Care."
	done

OakLabCaughtAllText:
	text "I was completely"
	line "justified in"

	para "giving you that"
	line "#dex."

	para "It is a testament"
	line "to your effort…"

	para "And to the support"
	line "of the many who"
	cont "helped you…"

	para "And to the bonds"
	line "you have built"
	cont "with your #mon!"

	para "Take this as a"
	line "reward for your"
	cont "hard work!"
	done

OakLabShinyCharmText:
	text "Holding a Shiny"
	line "Charm will improve"

	para "your chances of"
	line "finding a shiny"
	cont "#mon!"
	done


OakMightBeReadyText:
	text "Oak: Incredible,"
	line "<PLAYER>!"

	para "You won against"
	line "the Elite Four"
	cont "a second time!"

	para "You just might be"
	line "ready to ascend"
	cont "Mt.Silver."
	done

OakChallengeText:
	text "Oak: Mt.Silver is"
	line "a tall mountain"

	para "that is home to"
	line "many wild #mon."

	para "It's too dangerous"
	line "for your average"

	para "trainer, so it's"
	line "off limits."

	para "I'll need to see"
	line "your skills for"
	cont "myself."

	para "Are you ready for"
	line "a battle?"
	done

OakRefusedText:
	text "Oak: Come back"
	line "when you're ready."
	done

OakSeenText:
	text "Oak: Put every-"
	line "thing you have"
	cont "into this battle!"
	done

OakWinText:
	text "I was right in my"
	line "assessment of you!"
	done

OakOpenMtSilverText:
	text "Oak: Spectacular,"
	line "<PLAYER>!"

	para "I'll make arrange-"
	line "ments so that you"

	para "can go to Mt."
	line "Silver."

	para "It's unusual, but"
	line "we can make an"

	para "exception in your"
	line "case, <PLAYER>."

	para "Go up to Indigo"
	line "Plateau. You can"

	para "reach Mt.Silver"
	line "from there."

	para "…"

	para "I let Red train on"
	line "Mt.Silver after"

	para "his first defeat"
	line "as Champion."

	para "But he hasn't"
	line "come back…"
	done

OakNoKantoBadgesText:
	text "Oak: Hmm? You're"
	line "not collecting"
	cont "Kanto Gym Badges?"

	para "The Gym Leaders in"
	line "Kanto are as tough"

	para "as any you battled"
	line "in Johto."

	para "I recommend that"
	line "you challenge"
	cont "them."
	done

OakNoEliteFourRematchText:
	text "Oak: Wow! That's"
	line "excellent!"

	para "You collected the"
	line "Badges of Gyms in"
	cont "Kanto. Well done!"

	para "Now you can cha-"
	line "llenge the Elite"

	para "Four with their"
	line "best #mon."

	para "Keep trying hard,"
	line "<PLAYER>!"
	done

OakYesKantoBadgesText:
	text "Oak: Ah, you're"
	line "collecting Kanto"
	cont "Gym Badges."

	para "I imagine that"
	line "it's hard, but the"

	para "experience is sure"
	line "to help you."

	para "After you earn all"
	line "eight, you can"
	cont "challenge the"

	para "Elite Four at"
	line "their best."

	para "Keep trying hard,"
	line "<PLAYER>!"
	done

OaksAssistant1Text:
	text "The Prof's #mon"
	line "Talk radio program"

	para "isn't aired here"
	line "in Kanto."

	para "It's a shame--I'd"
	line "like to hear it."
	done

OaksAssistant2Text:
	text "Thanks to your"
	line "work on the #-"
	cont "dex, the Prof's"

	para "research is coming"
	line "along great."
	done

OaksAssistant3Text:
	text "Don't tell anyone,"
	line "but Prof.Oak's"

	para "#mon Talk isn't"
	line "a live broadcast."
	done

OaksLabPoster1Text:
	text "Press Start to"
	line "open the Menu."
	done

OaksLabPoster2Text:
	text "The Save option is"
	line "on the Menu."

	para "Use it in a timely"
	line "manner."
	done

OaksLabPCText:
	text "There's an e-mail"
	line "message on the PC."

	para "…"

	para "Prof.Oak, how is"
	line "your research"
	cont "coming along?"

	para "I'm still plugging"
	line "away."

	para "I heard rumors"
	line "that <PLAYER> is"

	para "getting quite a"
	line "reputation."

	para "I'm delighted to"
	line "hear that."

	para "Elm in New Bark"
	line "Town 8-)"
	done

ProfOakEeveeDollTradeText:
	text "Oak: Oh, are you"
	line "admiring my"
	cont "Eevee Doll?"

	para "I'll trade it"
	line "to you for an"
	cont "Everstone."
	done

NoEverstoneText:
	text "But you don't have"
	line "one of those…"
	done

WantToTradeText:
	text "Do you want to"
	line "trade?"
	done

NoTradeText:
	text "It will still be"
	line "here if you change"
	cont "your mind."
	done

EeveeDollText:
	text "<PLAYER> received"
	line "Eevee Doll."
	done

EeveeDollSentText:
	text "Eevee Doll"
	line "was sent home."
	done


OaksLabPokedexText:
	text "It's Prof.Oak's"
	line "#dex."
	done
