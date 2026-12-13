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
	iftrue_jumpopenedtext OlivineCafeTouristAfterText
	callasm OlivineCafeLoadTouristAsm
	writetext OlivineCafeTouristGreetingText
	yesorno
	iffalse_jumpopenedtext OlivineCafeTouristRefusedText
	writetext OlivineCafeTouristSeenText
	waitbutton
	closetext
	startbattle
	reloadmapafterbattle
	callasm OlivineCafeSetBattledTouristAsm
	jumptext OlivineCafeTouristAfterText

; entries: trainer class, trainer id, overworld sprite, beaten text
MACRO cafe_tourist
	db \1, \2, \3
	dw \4
ENDM

OlivineCafeTourists:
; Sightseers
	cafe_tourist SIGHTSEERM, VOLKAN1, SPRITE_SIGHTSEER_M, OlivineCafeTouristVolkanText
	cafe_tourist SIGHTSEERF, MAI1, SPRITE_LADY, OlivineCafeTouristMaiText
	cafe_tourist SIGHTSEERS, ANAANDLEO1, SPRITE_SIGHTSEER_M, OlivineCafeTouristAnaAndLeoText
; Backpackers and Cyclists
	cafe_tourist BACKPACKER_M, ALISTAIR1, SPRITE_NOMAD_M, OlivineCafeTouristAlistairText
	cafe_tourist BACKPACKER_F, AUREA1, SPRITE_NOMAD_F, OlivineCafeTouristAureaText
	cafe_tourist CYCLIST_M, MATEO1, SPRITE_CYCLIST_M, OlivineCafeTouristMateoText
	cafe_tourist CYCLIST_F, LEILANI1, SPRITE_CYCLIST_F, OlivineCafeTouristLeilaniText
; Dancer, Parasol Lady, Socialite
	cafe_tourist DANCER, RICO1, SPRITE_COOL_DUDE, OlivineCafeTouristRicoText
	cafe_tourist PARASOL_LADY, HANA1, SPRITE_LADY, OlivineCafeTouristHanaText
	cafe_tourist SOCIALITE, VIVIENNE1, SPRITE_SOCIALITE, OlivineCafeTouristVivienneText
; Hoopster, Linebacker, Guitarist, Musician, Smasher
	cafe_tourist HOOPSTER, DWAYNE_U1, SPRITE_COOL_DUDE, OlivineCafeTouristDwayneText
	cafe_tourist LINEBACKER, TANK1, SPRITE_LINEBACKER, OlivineCafeTouristTankText
	cafe_tourist GUITARIST_U, JOAN1, SPRITE_ROCKER, OlivineCafeTouristJoanText
	cafe_tourist MUSICIAN, ELIO1, SPRITE_MUSICIAN, OlivineCafeTouristElioText
	cafe_tourist SMASHER, STEFFI1, SPRITE_BEACH_GIRL, OlivineCafeTouristSteffiText
; Breeders, Scientist, Maid
	cafe_tourist BREEDER_M, TOBIAS1, SPRITE_POKEFAN_M, OlivineCafeTouristTobiasText
	cafe_tourist BREEDER_F, PETRA1, SPRITE_BREEDER, OlivineCafeTouristPetraText
	cafe_tourist SCIENTIST_F, INGRID1, SPRITE_SCIENTIST_F, OlivineCafeTouristIngridText
	cafe_tourist MAID, BELLA1, SPRITE_WAITRESS, OlivineCafeTouristBellaText
; Ace Trainers
	cafe_tourist ACE_TRAINER_U_M, CEDRIC1, SPRITE_ACE_TRAINER_M, OlivineCafeTouristCedricText
	cafe_tourist ACE_TRAINER_U_M_D, MARCUS1, SPRITE_ACE_TRAINER_M, OlivineCafeTouristMarcusText
	cafe_tourist ACE_TRAINER_U_F, ELENA1, SPRITE_ACE_TRAINER_F, OlivineCafeTouristElenaText
	cafe_tourist ACE_TRAINER_U_F_D, NIA1, SPRITE_ACE_TRAINER_F, OlivineCafeTouristNiaText
DEF NUM_OLIVINE_CAFE_TOURISTS EQU (@ - OlivineCafeTourists) / 5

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
	ld bc, 5
	rst AddNTimes
	ret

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

OlivineCafeTouristGreetingText:
	text "Hello there! I'm"
	line "@"
	text_ram wStringBuffer3
	text ", a"
	cont "@"
	text_ram wStringBuffer4
	text "."

	para "I'm visiting Johto"
	line "from far away."

	para "Will you battle a"
	line "tourist like me?"
	done

OlivineCafeTouristRefusedText:
	text "Oh, that's a pity."
	line "I'll be here a"
	cont "while if you"
	cont "change your mind!"
	done

OlivineCafeTouristSeenText:
	text "Let me show you"
	line "#mon from my"
	cont "home region!"
	done

OlivineCafeTouristAfterText:
	text "What a battle!"
	line "Johto trainers"
	cont "are tough."

	para "I'll be heading"
	line "off soon."
	done

OlivineCafeTouristVolkanText:
	text "That was a cold"
	line "shower!"
	done

OlivineCafeTouristMaiText:
	text "Hoenn's sea is"
	line "calmer than you!"
	done

OlivineCafeTouristAnaAndLeoText:
	text "Ana: Magnifique!"
	line "Leo: Bravo!"
	done

OlivineCafeTouristAlistairText:
	text "Brilliant! Simply"
	line "brilliant!"
	done

OlivineCafeTouristAureaText:
	text "You saw through"
	line "my illusions!"
	done

OlivineCafeTouristMateoText:
	text "¡Increíble!"
	line "What a ride!"
	done

OlivineCafeTouristLeilaniText:
	text "Cheehoo! You're"
	line "pretty good!"
	done

OlivineCafeTouristRicoText:
	text "You stepped on"
	line "my rhythm!"
	done

OlivineCafeTouristHanaText:
	text "Looks like rain"
	line "on my parade…"
	done

OlivineCafeTouristVivienneText:
	text "How terribly"
	line "unrefined of me."
	done

OlivineCafeTouristDwayneText:
	text "Blocked at the"
	line "buzzer!"
	done

OlivineCafeTouristTankText:
	text "I got sacked!"
	done

OlivineCafeTouristJoanText:
	text "You broke all"
	line "my strings!"
	done

OlivineCafeTouristElioText:
	text "My song ended on"
	line "a sour note."
	done

OlivineCafeTouristSteffiText:
	text "Game, set and"
	line "match to you!"
	done

OlivineCafeTouristTobiasText:
	text "My #mon need"
	line "more training!"
	done

OlivineCafeTouristPetraText:
	text "My babies did"
	line "their best!"
	done

OlivineCafeTouristIngridText:
	text "My hypothesis was"
	line "wrong!"
	done

OlivineCafeTouristBellaText:
	text "Oh dear, what a"
	line "mess I've made."
	done

OlivineCafeTouristCedricText:
	text "An Ace from Unova"
	line "beaten? Amazing!"
	done

OlivineCafeTouristMarcusText:
	text "You hit harder"
	line "than I thought!"
	done

OlivineCafeTouristElenaText:
	text "Elegant and"
	line "strong. Well done!"
	done

OlivineCafeTouristNiaText:
	text "You're the real"
	line "Ace here!"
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
