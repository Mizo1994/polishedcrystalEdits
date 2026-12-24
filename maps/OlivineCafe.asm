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
	object_event  1,  4, SPRITE_COPYCAT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeTouristScript, EVENT_OLIVINE_CAFE_TOURIST_GONE

	object_const_def
	const OLIVINECAFE_BAKER
	const OLIVINECAFE_LYRA
	const_skip 5
	const OLIVINECAFE_TOURIST

; A foreign tourist visits the cafe twice a day: one from 5 AM to 5 PM and
; one from 6 PM to 4 AM. The cafe has no visitor from 5 to 6 PM and from
; 4 to 5 AM. Each visitor is picked at random from every tourist, never the
; same one twice in a row, and can be battled once.
OlivineCafeTouristCallback:
	callasm OlivineCafeUpdateTouristAsm
	iffalsefwd .NoVisitor
	appear OLIVINECAFE_TOURIST
	endcallback

.NoVisitor:
	disappear OLIVINECAFE_TOURIST
	endcallback

OlivineCafeTouristScript:
	faceplayer
	opentext
	callasm OlivineCafeCheckBattledTouristAsm
	iftruefwd .After
	callasm OlivineCafeLoadTouristAsm
	callasm OlivineCafeTouristGreetingAsm
	yesorno
	iffalse_jumpopenedtext OlivineCafeTouristRefusedText
	callasm OlivineCafeTouristSeenAsm
	waitbutton
	closetext
	startbattle
	reloadmapafterbattle
	callasm OlivineCafeSetBattledTouristAsm
	opentext
.After:
	callasm OlivineCafeTouristAfterAsm
	waitendtext

; entries: trainer class, trainer id (+1 after the Elite Four), overworld
; sprite, then the beaten, greeting, pre-battle and after-battle texts
MACRO cafe_tourist
	db \1, \2, \3
	dw OlivineCafeTourist\4Text
	dw OlivineCafeTourist\4GreetingText
	dw OlivineCafeTourist\4SeenText
	dw OlivineCafeTourist\4AfterText
ENDM
DEF CAFE_TOURIST_ENTRY_SIZE EQU 11

OlivineCafeTourists:
; Sightseers
	cafe_tourist SIGHTSEERM, VOLKAN1, SPRITE_SIGHTSEER_M, Volkan
	cafe_tourist SIGHTSEERF, MAI1, SPRITE_LADY, Mai
	cafe_tourist SIGHTSEERS, ANAANDLEO1, SPRITE_SIGHTSEER_M, AnaAndLeo
; Backpackers and Cyclists
	cafe_tourist BACKPACKER_M, ALISTAIR1, SPRITE_NOMAD_M, Alistair
	cafe_tourist BACKPACKER_F, AUREA1, SPRITE_NOMAD_F, Aurea
	cafe_tourist CYCLIST_M, MATEO1, SPRITE_CYCLIST_M, Mateo
	cafe_tourist CYCLIST_F, LEILANI1, SPRITE_CYCLIST_F, Leilani
; Dancer, Parasol Lady, Socialite
	cafe_tourist DANCER, RICO1, SPRITE_COOL_DUDE, Rico
	cafe_tourist PARASOL_LADY, HANA1, SPRITE_LADY, Hana
	cafe_tourist SOCIALITE, VIVIENNE1, SPRITE_SOCIALITE, Vivienne
; Hoopster, Linebacker, Guitarist, Musician, Smasher
	cafe_tourist HOOPSTER, DWAYNE_U1, SPRITE_COOL_DUDE, Dwayne
	cafe_tourist LINEBACKER, TANK1, SPRITE_LINEBACKER, Tank
	cafe_tourist GUITARIST_U, JOAN1, SPRITE_ROCKER, Joan
	cafe_tourist MUSICIAN, ELIO1, SPRITE_MUSICIAN, Elio
	cafe_tourist SMASHER, STEFFI1, SPRITE_BEACH_GIRL, Steffi
; Breeders, Scientist, Maid
	cafe_tourist BREEDER_M, TOBIAS1, SPRITE_POKEFAN_M, Tobias
	cafe_tourist BREEDER_F, PETRA1, SPRITE_BREEDER, Petra
	cafe_tourist SCIENTIST_F, INGRID1, SPRITE_SCIENTIST_F, Ingrid
	cafe_tourist MAID, BELLA1, SPRITE_WAITRESS, Bella
; Ace Trainers
	cafe_tourist ACE_TRAINER_U_M, CEDRIC1, SPRITE_ACE_TRAINER_M, Cedric
	cafe_tourist ACE_TRAINER_U_M_D, MARCUS1, SPRITE_ACE_TRAINER_M, Marcus
	cafe_tourist ACE_TRAINER_U_F, ELENA1, SPRITE_ACE_TRAINER_F, Elena
	cafe_tourist ACE_TRAINER_U_F_D, NIA1, SPRITE_ACE_TRAINER_F, Nia
; Special foreign trainers, who walk around instead of standing still
DEF FIRST_SPECIAL_CAFE_TOURIST EQU (@ - OlivineCafeTourists) / CAFE_TOURIST_ENTRY_SIZE
	cafe_tourist NALJO_JOSIAH, JOSIAH1, SPRITE_JOSIAH, Josiah
	cafe_tourist NALJO_BROOKLYN, BROOKLYN1, SPRITE_BROOKLYN, Brooklyn
	cafe_tourist NALJO_RINJI, RINJI1, SPRITE_RINJI, Rinji
	cafe_tourist NALJO_EDISON, EDISON1, SPRITE_EDISON, Edison
	cafe_tourist NALJO_ANDRE, ANDRE1, SPRITE_ANDRE, Andre
	cafe_tourist NALJO_AYAKA, AYAKA1, SPRITE_AYAKA, Ayaka
	cafe_tourist NALJO_CADENCE, CADENCE1, SPRITE_CADENCE, Cadence
	cafe_tourist NALJO_BRUCE, BRUCE1, SPRITE_BRUCE, Bruce
	cafe_tourist NALJO_ADAM, ADAM1, SPRITE_ADAM, Adam
	cafe_tourist FOREIGN_GRIFFIN, GRIFFIN1, SPRITE_GRIFFIN, Griffin
	cafe_tourist FOREIGN_KIRA, KIRA1, SPRITE_KIRA, Kira
	cafe_tourist FOREIGN_SIMON, SIMON1, SPRITE_SIMON, Simon
	cafe_tourist FOREIGN_MIKO, MIKO1, SPRITE_MIKO, Miko
	cafe_tourist FOREIGN_ROBIN, ROBIN1, SPRITE_ROBIN, Robin
	cafe_tourist CANDELA, CANDELA2, SPRITE_CANDELA, Candela
	cafe_tourist BLANCHE, BLANCHE2, SPRITE_BLANCHE, Blanche
	cafe_tourist SPARK_T, SPARK2, SPRITE_SPARK, Spark
DEF NUM_OLIVINE_CAFE_TOURISTS EQU (@ - OlivineCafeTourists) / CAFE_TOURIST_ENTRY_SIZE

DEF CAFE_TOURIST_DAY_START   EQU 5  ; 5 AM
DEF CAFE_TOURIST_DAY_END     EQU 17 ; 5 PM
DEF CAFE_TOURIST_NIGHT_START EQU 18 ; 6 PM
DEF CAFE_TOURIST_NIGHT_END   EQU 4  ; 4 AM

OlivineCafeUpdateTouristAsm:
; sets hScriptVar to 0 when there is no visitor right now, otherwise 1
; slot id: day * 2 + (0 = 5 AM-5 PM, 1 = 6 PM-4 AM)
	ld a, [wCurDay]
	ld b, a
	ld c, 1
	ldh a, [hHours]
	cp CAFE_TOURIST_NIGHT_END
	jr nc, .not_early
	dec b ; midnight to 4 AM still belongs to the previous evening
	jr .got_half
.not_early
	cp CAFE_TOURIST_NIGHT_START
	jr nc, .got_half
	cp CAFE_TOURIST_DAY_END
	jr nc, .no_visitor
	cp CAFE_TOURIST_DAY_START
	jr c, .no_visitor
	dec c
.got_half
	ld a, b
	add a
	add c
	ld hl, wOlivineCafeTouristSlot
	cp [hl]
	jr z, .set_sprite
	ld [hl], a
	; new slot: pick anyone but the previous visitor
	ld a, [wOlivineCafeTourist]
	and $7f
	ld b, a
	ld a, NUM_OLIVINE_CAFE_TOURISTS - 1
	call RandomRange
	cp b
	jr c, .store
	inc a
.store
	ld [wOlivineCafeTourist], a ; also clears the battled bit
.set_sprite
	call OlivineCafeGetTouristEntry
	inc hl
	inc hl
	ld a, [hl]
	ld [wVariableSprites + SPRITE_COPYCAT - SPRITE_VARS], a
	; the special trainers pace up and down beside their table
	ld a, [wOlivineCafeTourist]
	and $7f
	cp FIRST_SPECIAL_CAFE_TOURIST
	jr c, .got_movement
	ld a, SPRITEMOVEDATA_WALK_UP_DOWN
	ld [wMapObjects + OLIVINECAFE_TOURIST * MAPOBJECT_LENGTH + MAPOBJECT_MOVEMENT], a
	ld a, 1 << 4 ; radius: 1 y, 0 x
	ld [wMapObjects + OLIVINECAFE_TOURIST * MAPOBJECT_LENGTH + MAPOBJECT_RADIUS], a
.got_movement
	ld a, 1
	jr .done

.no_visitor
	xor a
.done
	ldh [hScriptVar], a
	xor a
	ldh [hScriptVar + 1], a
	ret

OlivineCafeGetTouristEntry:
; returns hl = the current visitor's entry in OlivineCafeTourists
	ld a, [wOlivineCafeTourist]
	and $7f
	cp NUM_OLIVINE_CAFE_TOURISTS
	jr c, .ok
	xor a
.ok
	ld hl, OlivineCafeTourists
	ld bc, CAFE_TOURIST_ENTRY_SIZE
	rst AddNTimes
	ret

OlivineCafeTouristGreetingAsm:
	ld de, 5
	jr OlivineCafePrintTouristText

OlivineCafeTouristSeenAsm:
	ld de, 7
	jr OlivineCafePrintTouristText

OlivineCafeTouristAfterAsm:
	ld de, 9
OlivineCafePrintTouristText:
; prints the text pointer at offset de of the current visitor's entry
	push de
	call OlivineCafeGetTouristEntry
	pop de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ldh a, [hScriptBank]
	ld b, a
	jmp MapTextbox

OlivineCafeCheckBattledTouristAsm:
	ld a, [wOlivineCafeTourist]
	rlca
	and 1
	ldh [hScriptVar], a
	xor a
	ldh [hScriptVar + 1], a
	ret

OlivineCafeSetBattledTouristAsm:
	ld hl, wOlivineCafeTourist
	set 7, [hl]
	ret

OlivineCafeLoadTouristAsm:
	call OlivineCafeGetTouristEntry
	ld a, (1 << 7) | 1
	ld [wBattleScriptFlags], a
	ld a, [hli]
	ld [wOtherTrainerClass], a
	; the second party (ID + 1) is used after beating the Elite Four
	ld a, [hli]
	ld [wOtherTrainerID], a
	push hl
	eventflagcheck EVENT_BEAT_ELITE_FOUR
	pop hl
	jr z, .before_e4
	ld a, [wOtherTrainerID]
	inc a
	ld [wOtherTrainerID], a
.before_e4
	inc hl
	ld a, [hli]
	ld [wWinTextPointer], a
	ld a, [hl]
	ld [wWinTextPointer + 1], a
	xor a
	ld [wLossTextPointer], a
	ld [wLossTextPointer + 1], a
	ld [wTrainerPal], a
	; wStringBuffer3 = trainer name, wStringBuffer4 = class name
	ld a, [wOtherTrainerClass]
	ld c, a
	ld a, [wOtherTrainerID]
	ld b, a
	farcall GetTrainerName
	ld hl, wStringBuffer3
	call CopyName2
	ld a, [wOtherTrainerClass]
	ld [wNamedObjectIndex], a
	call GetTrainerClassName
	ld hl, wStringBuffer4
	jmp CopyName2

OlivineCafeTouristRefusedText:
	text "Oh, that's a pity."
	line "I'll be here a"
	cont "while if you"
	cont "change your mind!"
	done

OlivineCafeTouristVolkanText:
	text "That was a cold"
	line "shower!"
	done

OlivineCafeTouristVolkanGreetingText:
	text "Hey! I'm Volkan,"
	line "a Sightseer from"
	cont "Sinnoh."

	para "Johto is so warm"
	line "compared to home!"

	para "Up for a battle?"
	done

OlivineCafeTouristVolkanSeenText:
	text "My #mon braved"
	line "the snow of"
	cont "Mt.Coronet!"
	done

OlivineCafeTouristVolkanAfterText:
	text "Next stop is the"
	line "Lighthouse."

	para "I hear the view"
	line "beats Snowpoint!"
	done

OlivineCafeTouristMaiText:
	text "Hoenn's sea is"
	line "calmer than you!"
	done

OlivineCafeTouristMaiGreetingText:
	text "Hello! I'm Mai,"
	line "visiting from"
	cont "Hoenn."

	para "Would you battle"
	line "a sightseer?"
	done

OlivineCafeTouristMaiSeenText:
	text "Let me show you"
	line "#mon from my"
	cont "home region!"
	done

OlivineCafeTouristMaiAfterText:
	text "Hoenn has a vol-"
	line "cano and the"
	cont "bluest sea ever."

	para "You should go"
	line "see it someday!"
	done

OlivineCafeTouristAnaAndLeoText:
	text "Ana: Magnifique!"
	line "Leo: Bravo!"
	done

OlivineCafeTouristAnaAndLeoGreetingText:
	text "Ana: Bonjour! We"
	line "came from Kalos."

	para "Leo: It's our"
	line "honeymoon trip!"

	para "Ana: Care for a"
	line "battle with us?"
	done

OlivineCafeTouristAnaAndLeoSeenText:
	text "Leo: Shall we"
	line "show them, Ana?"

	para "Ana: Oui, mon"
	line "amour!"
	done

OlivineCafeTouristAnaAndLeoAfterText:
	text "Ana: Next we're"
	line "going to Ecruteak."

	para "Leo: For the"
	line "old towers!"
	done

OlivineCafeTouristAlistairText:
	text "Brilliant! Simply"
	line "brilliant!"
	done

OlivineCafeTouristAlistairGreetingText:
	text "Cheerio! I'm"
	line "Alistair."

	para "I've backpacked"
	line "all the way from"
	cont "Galar, you know."

	para "Fancy a battle"
	line "with your tea?"
	done

OlivineCafeTouristAlistairSeenText:
	text "Right then, let's"
	line "have a proper"
	cont "match!"
	done

OlivineCafeTouristAlistairAfterText:
	text "In Galar, battles"
	line "fill stadiums!"

	para "You'd have the"
	line "crowd roaring."
	done

OlivineCafeTouristAureaText:
	text "You saw through"
	line "my illusions!"
	done

OlivineCafeTouristAureaGreetingText:
	text "Hi! I'm Aurea,"
	line "backpacking from"
	cont "Unova."

	para "I've slept in a"
	line "tent for weeks!"

	para "How about a quick"
	line "battle?"
	done

OlivineCafeTouristAureaSeenText:
	text "Unova #mon are"
	line "full of surprises!"
	done

OlivineCafeTouristAureaAfterText:
	text "Castelia City is"
	line "ten times bigger"
	cont "than Goldenrod!"

	para "But I love how"
	line "cosy Johto is."
	done

OlivineCafeTouristMateoText:
	text "¡Increíble!"
	line "What a ride!"
	done

OlivineCafeTouristMateoGreetingText:
	text "¡Hola! I'm Mateo."
	line "I cycled here"
	cont "from the docks!"

	para "I'm writing a"
	line "travel blog about"
	cont "Paldea's #mon."

	para "Battle me for"
	line "my next post?"
	done

OlivineCafeTouristMateoSeenText:
	text "This will make a"
	line "great post!"
	done

OlivineCafeTouristMateoAfterText:
	text "Today's post:"
	line "“Olivine's"
	cont "toughest trainer”."

	para "That's you!"
	done

OlivineCafeTouristLeilaniText:
	text "Cheehoo! You're"
	line "pretty good!"
	done

OlivineCafeTouristLeilaniGreetingText:
	text "Alola! Leilani"
	line "here, biking"
	cont "around Johto!"

	para "Your hills are"
	line "harder than the"
	cont "Alolan beaches!"

	para "Want to battle?"
	done

OlivineCafeTouristLeilaniSeenText:
	text "Island challenge"
	line "style, here we go!"
	done

OlivineCafeTouristLeilaniAfterText:
	text "Alolan #mon look"
	line "different from"
	cont "yours."

	para "The sun and sea"
	line "changed them!"
	done

OlivineCafeTouristRicoText:
	text "You stepped on"
	line "my rhythm!"
	done

OlivineCafeTouristRicoGreetingText:
	text "Hey! I'm Rico."

	para "I dance at fest-"
	line "ivals all over"
	cont "the world."

	para "Will you dance a"
	line "battle with me?"
	done

OlivineCafeTouristRicoSeenText:
	text "Feel the rhythm!"
	line "One, two, three!"
	done

OlivineCafeTouristRicoAfterText:
	text "Every battle has"
	line "its own rhythm."

	para "Yours was a"
	line "fast one!"
	done

OlivineCafeTouristHanaText:
	text "Looks like rain"
	line "on my parade…"
	done

OlivineCafeTouristHanaGreetingText:
	text "Oh, hello. I'm"
	line "Hana."

	para "My parasol keeps"
	line "off the sun AND"
	cont "the rain."

	para "Would you like a"
	line "gentle battle?"
	done

OlivineCafeTouristHanaSeenText:
	text "I hope it rains."
	line "My #mon love it."
	done

OlivineCafeTouristHanaAfterText:
	text "The rain in Johto"
	line "smells sweet."

	para "I'll stay until"
	line "it clears up."
	done

OlivineCafeTouristVivienneText:
	text "How terribly"
	line "unrefined of me."
	done

OlivineCafeTouristVivienneGreetingText:
	text "Bonjour, darling."
	line "I'm Vivienne."

	para "I simply had to"
	line "see this charming"
	cont "little port."

	para "Shall we battle?"
	line "Elegantly, please."
	done

OlivineCafeTouristVivienneSeenText:
	text "Try not to ruin"
	line "my dress, dear."
	done

OlivineCafeTouristVivienneAfterText:
	text "This cafe's tea"
	line "is delightful."

	para "I may have to buy"
	line "the whole shop."
	done

OlivineCafeTouristDwayneText:
	text "Blocked at the"
	line "buzzer!"
	done

OlivineCafeTouristDwayneGreetingText:
	text "Yo! I'm Dwayne."
	line "I play hoops back"
	cont "home in Unova."

	para "Wanna shoot a"
	line "battle with me?"
	done

OlivineCafeTouristDwayneSeenText:
	text "Ball's in my"
	line "court!"
	done

OlivineCafeTouristDwayneAfterText:
	text "You've got skills!"

	para "We'd win any"
	line "league together."
	done

OlivineCafeTouristTankText:
	text "I got sacked!"
	done

OlivineCafeTouristTankGreetingText:
	text "Name's Tank."

	para "I'm a linebacker,"
	line "here for training"
	cont "camp."

	para "Ready to get"
	line "tackled?"
	done

OlivineCafeTouristTankSeenText:
	text "Hut, hut, HIKE!"
	done

OlivineCafeTouristTankAfterText:
	text "Gotta hit the gym"
	line "and bulk up."

	para "Then I'll come"
	line "back for a"
	cont "rematch!"
	done

OlivineCafeTouristJoanText:
	text "You broke all"
	line "my strings!"
	done

OlivineCafeTouristJoanGreetingText:
	text "Hey. I'm Joan."
	line "I'm on tour with"
	cont "my band."

	para "Our gig is in"
	line "Goldenrod tonight."

	para "Wanna jam? Let's"
	line "battle!"
	done

OlivineCafeTouristJoanSeenText:
	text "Turn it up to"
	line "eleven!"
	done

OlivineCafeTouristJoanAfterText:
	text "Come to the show!"

	para "I'll dedicate a"
	line "song to you."
	done

OlivineCafeTouristElioText:
	text "My song ended on"
	line "a sour note."
	done

OlivineCafeTouristElioGreetingText:
	text "Ciao! I'm Elio,"
	line "a musician."

	para "I write songs"
	line "about every place"
	cont "I visit."

	para "Battle me and"
	line "inspire a song?"
	done

OlivineCafeTouristElioSeenText:
	text "Listen to my"
	line "#mon's melody!"
	done

OlivineCafeTouristElioAfterText:
	text "I'll call my new"
	line "song “The Olivine"
	cont "Showdown”."
	done

OlivineCafeTouristSteffiText:
	text "Game, set and"
	line "match to you!"
	done

OlivineCafeTouristSteffiGreetingText:
	text "Hi! I'm Steffi."
	line "I'm in town for a"
	cont "tennis tournament."

	para "Need a warm-up!"
	line "Battle me?"
	done

OlivineCafeTouristSteffiSeenText:
	text "Serving first!"
	done

OlivineCafeTouristSteffiAfterText:
	text "My backhand needs"
	line "work. So do my"
	cont "#mon!"
	done

OlivineCafeTouristTobiasText:
	text "My #mon need"
	line "more training!"
	done

OlivineCafeTouristTobiasGreetingText:
	text "Greetings. I'm"
	line "Tobias, a #mon"
	cont "breeder."

	para "I raise dragons"
	line "from all over the"
	cont "world."

	para "Care to battle"
	line "my pride and joy?"
	done

OlivineCafeTouristTobiasSeenText:
	text "Each of these"
	line "hatched in my"
	cont "own hands!"
	done

OlivineCafeTouristTobiasAfterText:
	text "Strong #mon"
	line "start with good"
	cont "care."

	para "Remember that!"
	done

OlivineCafeTouristPetraText:
	text "My babies did"
	line "their best!"
	done

OlivineCafeTouristPetraGreetingText:
	text "Hi there! I'm"
	line "Petra. I breed"
	cont "Eevee!"

	para "I came to show my"
	line "babies Johto."

	para "Will you battle"
	line "with us?"
	done

OlivineCafeTouristPetraSeenText:
	text "Go, my darlings!"
	done

OlivineCafeTouristPetraAfterText:
	text "Eevee can evolve"
	line "in so many ways."

	para "Just like us"
	line "trainers!"
	done

OlivineCafeTouristIngridText:
	text "My hypothesis was"
	line "wrong!"
	done

OlivineCafeTouristIngridGreetingText:
	text "Hello. I'm Ingrid,"
	line "a scientist."

	para "I'm studying how"
	line "#mon adapt to"
	cont "new regions."

	para "May I collect"
	line "some battle data?"
	done

OlivineCafeTouristIngridSeenText:
	text "Commencing the"
	line "experiment!"
	done

OlivineCafeTouristIngridAfterText:
	text "Fascinating data!"

	para "Your #mon are"
	line "very well raised."
	done

OlivineCafeTouristBellaText:
	text "Oh dear, what a"
	line "mess I've made."
	done

OlivineCafeTouristBellaGreetingText:
	text "Good day! I'm"
	line "Bella, a maid."

	para "My master gave me"
	line "a holiday abroad!"

	para "Might I offer you"
	line "a battle?"
	done

OlivineCafeTouristBellaSeenText:
	text "Allow me to serve"
	line "you a defeat!"
	done

OlivineCafeTouristBellaAfterText:
	text "Now I must tidy"
	line "up after that"
	cont "battle."

	para "Do come again!"
	done

OlivineCafeTouristCedricText:
	text "An Ace from Unova"
	line "beaten? Amazing!"
	done

OlivineCafeTouristCedricGreetingText:
	text "I'm Cedric, an Ace"
	line "Trainer of Unova."

	para "I came to test"
	line "myself against"
	cont "Johto's best."

	para "Are you one of"
	line "them?"
	done

OlivineCafeTouristCedricSeenText:
	text "Show me what"
	line "you've got!"
	done

OlivineCafeTouristCedricAfterText:
	text "I'll train harder"
	line "and come back."

	para "Next time, I win."
	done

OlivineCafeTouristMarcusText:
	text "You hit harder"
	line "than I thought!"
	done

OlivineCafeTouristMarcusGreetingText:
	text "The name's Marcus."

	para "I'm an Ace Trainer"
	line "on a world tour."

	para "I only battle the"
	line "strongest. You?"
	done

OlivineCafeTouristMarcusSeenText:
	text "Don't hold back!"
	done

OlivineCafeTouristMarcusAfterText:
	text "You've got real"
	line "talent."

	para "See you at the"
	line "top!"
	done

OlivineCafeTouristElenaText:
	text "Elegant and"
	line "strong. Well done!"
	done

OlivineCafeTouristElenaGreetingText:
	text "Hello, I'm Elena,"
	line "an Ace Trainer."

	para "I travel to learn"
	line "new battle styles."

	para "Teach me yours?"
	done

OlivineCafeTouristElenaSeenText:
	text "Grace and power,"
	line "in one!"
	done

OlivineCafeTouristElenaAfterText:
	text "What a lovely"
	line "battle."

	para "I learned a lot"
	line "from you!"
	done

OlivineCafeTouristNiaText:
	text "You're the real"
	line "Ace here!"
	done

OlivineCafeTouristNiaGreetingText:
	text "Hey! Nia here,"
	line "Ace Trainer."

	para "I've beaten Gym"
	line "Leaders in four"
	cont "regions!"

	para "Ready for me?"
	done

OlivineCafeTouristNiaSeenText:
	text "Let's make this"
	line "quick!"
	done

OlivineCafeTouristNiaAfterText:
	text "Okay, Johto's"
	line "tougher than I"
	cont "thought."

	para "I'm impressed!"
	done

OlivineCafeTouristJosiahText:
	text "My flame's out"
	line "for today!"
	done

OlivineCafeTouristJosiahGreetingText:
	text "Yo! I'm Josiah,"
	line "from Naljo."

	para "I run the Fire Gym"
	line "in Oxalis City."

	para "Think you can"
	line "stand the heat?"
	done

OlivineCafeTouristJosiahSeenText:
	text "Let's light this"
	line "place up!"
	done

OlivineCafeTouristJosiahAfterText:
	text "You burn hotter"
	line "than I do!"

	para "My Gym could use"
	line "a fire like yours."
	done

OlivineCafeTouristBrooklynText:
	text "Aww! You ruined"
	line "our big finish!"
	done

OlivineCafeTouristBrooklynGreetingText:
	text "Hiya! I'm Brooklyn"
	line "of Laurel City!"

	para "My Fairy #mon"
	line "are super cute."

	para "Wanna see how"
	line "tough they are?"
	done

OlivineCafeTouristBrooklynSeenText:
	text "Don't you dare"
	line "call us weak!"
	done

OlivineCafeTouristBrooklynAfterText:
	text "Cute AND strong,"
	line "that's my motto!"

	para "You're not so bad"
	line "yourself."
	done

OlivineCafeTouristRinjiText:
	text "The forest bows"
	line "to you."
	done

OlivineCafeTouristRinjiGreetingText:
	text "I am Rinji, from"
	line "Naljo's Heath"
	cont "Village."

	para "I tend a forest"
	line "there. Ilex Forest"
	cont "feels like home."

	para "May I test your"
	line "roots?"
	done

OlivineCafeTouristRinjiSeenText:
	text "Grow, my friends."
	done

OlivineCafeTouristRinjiAfterText:
	text "Strong trees bend"
	line "in the wind."

	para "Today, I learned"
	line "to bend."
	done

OlivineCafeTouristEdisonText:
	text "Hmph. The light"
	line "wins this time."
	done

OlivineCafeTouristEdisonGreetingText:
	text "…I'm Edison."
	line "Torenia City."

	para "My Gym is dark."
	line "So are my #mon."

	para "Are you afraid?"
	done

OlivineCafeTouristEdisonSeenText:
	text "Lights out."
	done

OlivineCafeTouristEdisonAfterText:
	text "The dark is not"
	line "evil, you know."

	para "It only hides what"
	line "you fail to see."
	done

OlivineCafeTouristAndreText:
	text "Hah! What a hit!"
	done

OlivineCafeTouristAndreGreetingText:
	text "Ho there! Andre,"
	line "of Phacelia Town!"

	para "I meditate, eat,"
	line "and fight. That's"
	cont "all I need."

	para "Care to spar?"
	done

OlivineCafeTouristAndreSeenText:
	text "Come at me with"
	line "all you've got!"
	done

OlivineCafeTouristAndreAfterText:
	text "A good fight"
	line "clears the mind."

	para "Now, where's my"
	line "second lunch?"
	done

OlivineCafeTouristAyakaText:
	text "Gone, like smoke"
	line "in the breeze…"
	done

OlivineCafeTouristAyakaGreetingText:
	text "Oh? I'm Ayaka,"
	line "from Acania Docks."

	para "My Gym is full of"
	line "gas and fog."

	para "This sea air is"
	line "far too clean."
	cont "Shall we battle?"
	done

OlivineCafeTouristAyakaSeenText:
	text "Try not to"
	line "breathe in."
	done

OlivineCafeTouristAyakaAfterText:
	text "You kept a clear"
	line "head in the haze."

	para "Not many people"
	line "can do that."
	done

OlivineCafeTouristCadenceText:
	text "You cut me off"
	line "mid-solo!"
	done

OlivineCafeTouristCadenceGreetingText:
	text "Hey, hey! I'm"
	line "Cadence!"

	para "I keep things loud"
	line "on Saxifrage"
	cont "Island, in Naljo!"

	para "Ready for some"
	line "noise?"
	done

OlivineCafeTouristCadenceSeenText:
	text "One, two, crack"
	line "that whip!"
	done

OlivineCafeTouristCadenceAfterText:
	text "What a finale!"

	para "My ears will be"
	line "ringing for days."
	done

OlivineCafeTouristBruceText:
	text "My calculations"
	line "were off!"
	done

OlivineCafeTouristBruceGreetingText:
	text "Ah, hello! Bruce,"
	line "of Spurge City."

	para "I study steel, the"
	line "perfect material."

	para "Would you help me"
	line "stress-test it?"
	done

OlivineCafeTouristBruceSeenText:
	text "Let the test"
	line "begin!"
	done

OlivineCafeTouristBruceAfterText:
	text "Even steel has a"
	line "breaking point."

	para "You found it."
	line "Most impressive!"
	done

OlivineCafeTouristAdamText:
	text "No way! I was so"
	line "close!"
	done

OlivineCafeTouristAdamGreetingText:
	text "Name's Adam. I"
	line "came from Naljo."

	para "I've got a rival"
	line "to beat back home."

	para "You look strong."
	line "Battle me!"
	done

OlivineCafeTouristAdamSeenText:
	text "I won't lose to"
	line "anyone else!"
	done

OlivineCafeTouristAdamAfterText:
	text "Tch. I've still"
	line "got work to do."

	para "Next time, you're"
	line "going down!"
	done

OlivineCafeTouristGriffinText:
	text "Fascinating! I"
	line "must note this."
	done

OlivineCafeTouristGriffinGreetingText:
	text "Good day. I'm"
	line "Griffin, a trainer"
	cont "and researcher."

	para "I revive fossils"
	line "and study #mon"
	cont "made by people."

	para "Care to be my"
	line "test subject?"
	done

OlivineCafeTouristGriffinSeenText:
	text "The experiment"
	line "begins now!"
	done

OlivineCafeTouristGriffinAfterText:
	text "My theory was"
	line "wrong. Wonderful!"

	para "That means there's"
	line "more to learn."
	done

OlivineCafeTouristKiraText:
	text "Whoa! Wiped out!"
	done

OlivineCafeTouristKiraGreetingText:
	text "Hey! I'm Kira!"

	para "I swim, I surf,"
	line "and I battle on"
	cont "every coast."

	para "Olivine has great"
	line "waves! Wanna go"
	cont "a round?"
	done

OlivineCafeTouristKiraSeenText:
	text "Here comes the"
	line "big wave!"
	done

OlivineCafeTouristKiraAfterText:
	text "You ride out any"
	line "storm, huh?"

	para "Come swim with me"
	line "sometime!"
	done

OlivineCafeTouristSimonText:
	text "Heh. You cleaned"
	line "me out, friend."
	done

OlivineCafeTouristSimonGreetingText:
	text "Name's Simon. I"
	line "travel light."

	para "One suit, one bag,"
	line "and six partners"
	cont "from the desert."

	para "How about a deal?"
	line "We battle!"
	done

OlivineCafeTouristSimonSeenText:
	text "Feel the ground"
	line "shake, friend!"
	done

OlivineCafeTouristSimonAfterText:
	text "Good deals make"
	line "good friends."

	para "See you down the"
	line "road."
	done

OlivineCafeTouristMikoText:
	text "The spirits have"
	line "spoken…"
	done

OlivineCafeTouristMikoGreetingText:
	text "Welcome. I am"
	line "Miko. I serve at"
	cont "a distant shrine."

	para "Spirits led me to"
	line "this harbor."

	para "They wish to see"
	line "you battle."
	done

OlivineCafeTouristMikoSeenText:
	text "Spirits, lend me"
	line "your strength."
	done

OlivineCafeTouristMikoAfterText:
	text "The spirits smile"
	line "on you."

	para "May your journey"
	line "be a safe one."
	done

OlivineCafeTouristRobinText:
	text "Well fought! I'm"
	line "so proud of you!"
	done

OlivineCafeTouristRobinGreetingText:
	text "Hi there! I'm"
	line "Robin."

	para "I've raised my"
	line "#mon with lots"
	cont "of love."

	para "Kind doesn't mean"
	line "weak, though."
	cont "Let's battle!"
	done

OlivineCafeTouristRobinSeenText:
	text "Okay, everyone!"
	line "Best behavior!"
	done

OlivineCafeTouristRobinAfterText:
	text "Did you eat today?"
	line "Did your #mon?"

	para "Take good care of"
	line "each other!"
	done

OlivineCafeTouristCandelaText:
	text "Your fire burns"
	line "brighter!"
	done

OlivineCafeTouristCandelaGreetingText:
	text "I'm Candela!"

	para "I came to Olivine"
	line "looking for strong"
	cont "trainers."

	para "Show me your"
	line "passion!"
	done

OlivineCafeTouristCandelaSeenText:
	text "No holding back!"
	done

OlivineCafeTouristCandelaAfterText:
	text "That's the spirit"
	line "I like to see!"

	para "Keep training, and"
	line "burn bright!"
	done

OlivineCafeTouristBlancheText:
	text "My analysis was"
	line "incomplete."
	done

OlivineCafeTouristBlancheGreetingText:
	text "I am Blanche."

	para "I am studying how"
	line "#mon evolve in"
	cont "this region."

	para "A battle would be"
	line "useful data."
	done

OlivineCafeTouristBlancheSeenText:
	text "Stay calm, and"
	line "watch closely."
	done

OlivineCafeTouristBlancheAfterText:
	text "You act with a"
	line "clear mind."

	para "Wisdom like that"
	line "is rare."
	done

OlivineCafeTouristSparkText:
	text "Ha! My instincts"
	line "failed me!"
	done

OlivineCafeTouristSparkGreetingText:
	text "Hey! The name's"
	line "Spark!"

	para "I had a feeling"
	line "I'd meet someone"
	cont "cool here."

	para "Trust your gut and"
	line "battle me!"
	done

OlivineCafeTouristSparkSeenText:
	text "Let's go with the"
	line "flow!"
	done

OlivineCafeTouristSparkAfterText:
	text "That was a blast!"

	para "My team had fun,"
	line "and so did I!"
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
