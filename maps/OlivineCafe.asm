OlivineCafe_MapScriptHeader:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, OlivineCafeTouristCallback

	def_warp_events
	warp_event  4,  7, OLIVINE_CITY, 6
	warp_event  5,  7, OLIVINE_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_BAKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeStrengthSailorScript, -1
	object_event  4,  4, SPRITE_LYRA, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeLyraScript, EVENT_GOT_AMULET_COIN_FROM_LYRA
	object_event  9,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, PAL_NPC_BLUE, OBJECTTYPE_COMMAND, jumptextfaceplayer, OlivineCafeFishingGuruText, -1
	object_event  9,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OlivineCafeSailorText, -1
	object_event  7,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, (1 << MORN), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OlivineCafeOfficerText, -1
	object_event  7,  4, SPRITE_SCHOOLBOY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, (1 << DAY), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OlivineCafeYoungsterText, -1
	object_event  3,  2, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, (1 << EVE) | (1 << NITE), 0, OBJECTTYPE_COMMAND, jumptextfaceplayer, OlivineCafeFisherText, -1
	object_event  1,  4, SPRITE_SIGHTSEER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, OlivineCafeTouristScript, EVENT_OLIVINE_CAFE_TOURIST_M
	object_event  1,  4, SPRITE_LADY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, OlivineCafeTouristScript, EVENT_OLIVINE_CAFE_TOURIST_F

	object_const_def
	const OLIVINECAFE_BAKER
	const OLIVINECAFE_LYRA
	const_skip 5
	const OLIVINECAFE_TOURIST_M
	const OLIVINECAFE_TOURIST_F

MACRO tourist_battle ; class, id, text label
	checkflag ENGINE_FOUGHT_OLIVINE_CAFE_TOURIST
	iftrue_jumpopenedtext OlivineCafeTourist\3AfterText
	writetext OlivineCafeTourist\3GreetingText
	yesorno
	iffalse_jumpopenedtext OlivineCafeTouristRefusedText
	writetext OlivineCafeTourist\3SeenText
	waitbutton
	closetext
	winlosstext OlivineCafeTourist\3BeatenText, 0
	loadtrainer \1, \2
	startbattle
	reloadmapafterbattle
	setflag ENGINE_FOUGHT_OLIVINE_CAFE_TOURIST
	jumptext OlivineCafeTourist\3AfterText
ENDM

; A foreign tourist visits every day: men on Monday, Wednesday and Friday,
; women on the other days. Each one can be battled once per day.
OlivineCafeTouristCallback:
	disappear OLIVINECAFE_TOURIST_M
	disappear OLIVINECAFE_TOURIST_F
	readvar VAR_WEEKDAY
	ifequalfwd MONDAY, .Man
	ifequalfwd WEDNESDAY, .Man
	ifequalfwd FRIDAY, .Man
	appear OLIVINECAFE_TOURIST_F
	endcallback

.Man:
	appear OLIVINECAFE_TOURIST_M
	endcallback

OlivineCafeTouristScript:
	faceplayer
	opentext
	readvar VAR_WEEKDAY
	ifequalfwd SUNDAY, .Sunday
	ifequalfwd MONDAY, .Monday
	ifequalfwd TUESDAY, .Tuesday
	ifequalfwd WEDNESDAY, .Wednesday
	ifequalfwd THURSDAY, .Thursday
	ifequalfwd FRIDAY, .Friday
	tourist_battle SIGHTSEERF, INES, Ines

.Sunday:
	tourist_battle SIGHTSEERF, MAI, Mai

.Monday:
	tourist_battle SIGHTSEERM, VOLKAN, Volkan

.Tuesday:
	tourist_battle SIGHTSEERF, AUREA, Aurea

.Wednesday:
	tourist_battle SIGHTSEERM, ALISTAIR, Alistair

.Thursday:
	tourist_battle SIGHTSEERF, LEILANI, Leilani

.Friday:
	tourist_battle SIGHTSEERM, MATEO, Mateo

OlivineCafeTouristRefusedText:
	text "Oh, that's a pity."
	line "I'll be here all"
	cont "day if you change"
	cont "your mind!"
	done

OlivineCafeTouristMaiGreetingText:
	text "Hello! I'm Mai,"
	line "visiting from"
	cont "Hoenn."

	para "Will you battle a"
	line "tourist?"
	done

OlivineCafeTouristMaiSeenText:
	text "Let me show you"
	line "#mon from my"
	cont "home region!"
	done

OlivineCafeTouristMaiBeatenText:
	text "Johto trainers"
	line "are tough!"
	done

OlivineCafeTouristMaiAfterText:
	text "In Hoenn there's a"
	line "volcano and the"
	cont "bluest sea ever."

	para "You should go"
	line "see it someday!"
	done

OlivineCafeTouristVolkanGreetingText:
	text "Hey! I'm Volkan"
	line "from Sinnoh."

	para "Johto is so warm"
	line "compared to home!"

	para "Up for a battle?"
	done

OlivineCafeTouristVolkanSeenText:
	text "My #mon are"
	line "used to the snow"
	cont "of Mt.Coronet!"
	done

OlivineCafeTouristVolkanBeatenText:
	text "That was a cold"
	line "shower!"
	done

OlivineCafeTouristVolkanAfterText:
	text "I'm sailing home"
	line "tomorrow."

	para "This cafe's food"
	line "is what I'll miss"
	cont "the most."
	done

OlivineCafeTouristAureaGreetingText:
	text "Bonjour… no wait,"
	line "that's Kalos."

	para "I'm Aurea, from"
	line "Unova! Let's have"
	cont "a battle?"
	done

OlivineCafeTouristAureaSeenText:
	text "Unova #mon are"
	line "full of surprises!"
	done

OlivineCafeTouristAureaBeatenText:
	text "You saw through"
	line "my illusions!"
	done

OlivineCafeTouristAureaAfterText:
	text "Castelia City is"
	line "ten times bigger"
	cont "than Goldenrod!"

	para "But your Radio"
	line "Tower is cute."
	done

OlivineCafeTouristAlistairGreetingText:
	text "Cheerio! Alistair,"
	line "from Galar."

	para "Fancy a battle"
	line "with your tea?"
	done

OlivineCafeTouristAlistairSeenText:
	text "Right then, let's"
	line "have a proper"
	cont "match!"
	done

OlivineCafeTouristAlistairBeatenText:
	text "Brilliant! Simply"
	line "brilliant!"
	done

OlivineCafeTouristAlistairAfterText:
	text "In Galar, battles"
	line "fill huge stadiums."

	para "You'd have the"
	line "crowds roaring!"
	done

OlivineCafeTouristLeilaniGreetingText:
	text "Alola! I'm Leilani"

	para "I came all the way"
	line "from Alola to see"
	cont "the Lighthouse!"

	para "Want to battle?"
	done

OlivineCafeTouristLeilaniSeenText:
	text "Island challenge"
	line "style, here we go!"
	done

OlivineCafeTouristLeilaniBeatenText:
	text "Cheehoo! You'd"
	line "ace the island"
	cont "challenge!"
	done

OlivineCafeTouristLeilaniAfterText:
	text "Alolan #mon look"
	line "different from"
	cont "yours."

	para "The sun and sea"
	line "changed them!"
	done

OlivineCafeTouristMateoGreetingText:
	text "¡Hola! I'm Mateo,"
	line "from Paldea."

	para "I'm writing a"
	line "travel blog. Can"
	cont "I battle you?"
	done

OlivineCafeTouristMateoSeenText:
	text "This will make a"
	line "great post!"
	done

OlivineCafeTouristMateoBeatenText:
	text "¡Increíble!"
	line "What a battle!"
	done

OlivineCafeTouristMateoAfterText:
	text "Title of today's"
	line "post: “Olivine's"
	cont "toughest trainer”."

	para "That's you!"
	done

OlivineCafeTouristInesGreetingText:
	text "Bonjour! I'm Ines,"
	line "from Kalos."

	para "Shall we have an"
	line "elegant battle?"
	done

OlivineCafeTouristInesSeenText:
	text "En garde!"
	done

OlivineCafeTouristInesBeatenText:
	text "Magnifique! You"
	line "are so strong!"
	done

OlivineCafeTouristInesAfterText:
	text "Lumiose City has"
	line "a tower like your"
	cont "Lighthouse."

	para "But ours glows"
	line "every night!"
	done

OlivineCafeStrengthSailorScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BAKER_CHELSIE
	iftrue_jumpopenedtext BakerChelsieAfterText
	writetext BakerChelsieGreetingText
	yesorno
	iffalse_jumpopenedtext BakerChelsieNoBattleText
	writetext BakerChelsieSeenText
	waitbutton
	closetext
	winlosstext BakerChelsieBeatenText, 0
	setlasttalked OLIVINECAFE_BAKER
	loadtrainer BAKER, CHELSIE
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BAKER_CHELSIE
	opentext
	jumpthisopenedtext

BakerChelsieAfterText:
	text "I always add vita-"
	line "mins to my bread."

	para "They make my #-"
	line "mon stronger."
	done

OlivineCafeLyraScript:
	faceplayer
	opentext
	writetext OlivineCafeLyraText1
	promptbutton
	verbosegiveitem AMULET_COIN, iffalse_endtext
	writetext OlivineCafeLyraText2
	waitbutton
	closetext
	readvar VAR_FACING
	ifnotequal UP, .GoStraightDown
	applyonemovement OLIVINECAFE_LYRA, step_right
.GoStraightDown
	applymovement OLIVINECAFE_LYRA, OlivineCafeMovementData_LyraLeaves
	playsound SFX_EXIT_BUILDING
	disappear OLIVINECAFE_LYRA
	setevent EVENT_GOT_AMULET_COIN_FROM_LYRA
	waitsfx
	end

OlivineCafeMovementData_LyraLeaves:
	step_down
	step_down
	step_down
	step_end

OlivineCafeFishingGuruText:
	text "Olivine Café's"
	line "menu is chock full"

	para "of hearty fare for"
	line "beefy sailors!"
	done

OlivineCafeSailorText:
	text "Whenever I roll"
	line "into this town, I"

	para "always visit the"
	line "Olivine Café."

	para "Everything on the"
	line "menu makes me feel"

	para "stronger. I can't"
	line "stop eating!"
	done

BakerChelsieGreetingText:
	text "My #mon are on"
	line "the rise!"

	para "I raised them with"
	line "my special yeast"
	cont "bread!"

	para "Want to battle"
	line "them?"
	done

BakerChelsieSeenText:
	text "You'll see what my"
	line "bread can do!"
	done

BakerChelsieBeatenText:
	text "You are strong."
	line "Are you eating my"
	cont "special bread?"
	done

BakerChelsieNoBattleText:
	text "My bread-raised"
	line "#mon are un-"
	cont "beatable!"
	done

OlivineCafeLyraText1:
	text "Lyra: Hi, <PLAYER>!"
	line "You should try the"

	para "food here. It's"
	line "really good!"

	para "Although I don't"
	line "want to eat too"
	cont "much…"

	para "Oh, that's right!"
	line "I found an item"

	para "that you might"
	line "like. Here!"
	done

OlivineCafeLyraText2:
	text "Isn't it pretty?"
	line "And useful, too."

	para "Well, I should"
	line "get going."

	para "I want to see the"
	line "Yellow Forest in"

	para "Cianwood before I"
	line "go back home."

	para "See you,"
	line "<PLAYER>!"
	done

OlivineCafeOfficerText:
	text "I know it's cli-"
	line "ché, but I always"

	para "come to this place"
	line "for doughnuts."

	para "I can't get enough!"
	done

OlivineCafeYoungsterText:
	text "These doughnuts"
	line "are great."

	para "Jelly-filled ones"
	line "are my favorite!"

	para "Nothing beats a"
	line "jelly-filled"
	cont "doughnut."
	done

OlivineCafeFisherText:
	text "I'd go for a run,"
	line "but I wouldn't"

	para "want to ruin my"
	line "physique."
	done
