INCLUDE "data/events/traveling_trainer_rewards.asm"

; Special foreign trainers travel through the region just like the player.
; When the player walks through one of the spots in TravelerSpots, there is a
; chance that one of them walks in from just off screen, or out of the cave that
; the player is walking toward, and offers a battle.

DEF TRAVELER_OBJECT EQU NUM_OBJECTS - 1 ; no map with a spot uses its last object

DEF TRAVELER_CHANCE EQU 25 percent
; Cooldowns count down once every 8 steps.
DEF TRAVELER_MISSED_COOLDOWN    EQU 5   ; about 40 steps
DEF TRAVELER_ENCOUNTER_COOLDOWN EQU 163 ; about 1300 steps

DEF TRAVELER_SPAWN_DISTANCE       EQU 5
DEF TRAVELER_SPAWN_DISTANCE_RIGHT EQU 6 ; the screen shows one more tile there
DEF TRAVELER_SPAWN_DISTANCE_CAVE  EQU 3 ; from the spot to the cave's entrance

DEF TRAVELER_CAVE_F EQU 4 ; above the direction bits in TravelerSpots
DEF TRAVELER_CAVE   EQU 1 << TRAVELER_CAVE_F

TryTravelerEncounter::
; Runs after every counted step.
; Returns carry if a trainer shows up and TravelerScript was queued.
	ld hl, wTravelerCooldown
	ld a, [hl]
	and a
	jr z, .ready
	ld a, [wStepCount]
	and %111
	jr nz, .no
	dec [hl]
.no
	xor a
	ret

.missed
	ld a, TRAVELER_MISSED_COOLDOWN
	ld [wTravelerCooldown], a
	xor a
	ret

.ready
	; only on foot
	ld a, [wPlayerState]
	assert PLAYER_NORMAL == 0 && PLAYER_RUN == 1
	cp PLAYER_RUN + 1
	jr nc, .no
	; not while someone is walking with the player
	ld a, [wObjectFollow_Leader]
	inc a
	jr nz, .no
	; not before the first badge
	call CountTravelerBadges
	and a
	jr z, .no
	call CheckTravelerSpot
	jr nc, .no
	ld a, c
	and TRAVELER_CAVE
	ld [wTravelerFromCave], a
	call CheckFreeTravelerObjectStruct
	jr nc, .no
	call GetTravelerSpawnCoords
	jr c, .no
	push de
	call Random
	pop de
	cp TRAVELER_CHANCE
	jr nc, .missed

	call SpawnTraveler
	ld a, TRAVELER_ENCOUNTER_COOLDOWN
	ld [wTravelerCooldown], a
	ld a, BANK(TravelerScript)
	ld hl, TravelerScript
	call CallScript
	scf
	ret

CountTravelerBadges:
	ld hl, wBadges
	ld b, wBadgesEnd - wBadges
	call CountSetBits
	ld a, c
	ret

GetTravelerPlayerDirection:
; Returns the player's direction (DOWN, UP, LEFT or RIGHT) in a.
	ld a, [wPlayerDirection]
	and %1100
	rrca
	rrca
	ret

CheckTravelerSpot:
; Returns carry if the player is in a spot, facing a way a trainer can come from.
; c = the spot's directions and TRAVELER_CAVE.
	call GetTravelerPlayerDirection
	ld c, a
	; b = 1 << direction
	inc a
	ld d, a
	ld a, 1
.shift
	dec d
	jr z, .got_mask
	add a
	jr .shift
.got_mask
	ld b, a
	; d = coordinate along the path, e = coordinate across it
	ld a, [wXCoord]
	ld d, a
	ld a, [wYCoord]
	ld e, a
	ld a, c
	cp LEFT
	jr nc, .got_coords
	ld a, d
	ld d, e
	ld e, a
.got_coords
	ld hl, TravelerSpots
.loop
	ld a, [hli]
	and a
	ret z
	ld c, a
	ld a, [wMapGroup]
	cp c
	jr nz, .skip_5
	ld a, [wMapNumber]
	cp [hl]
	jr nz, .skip_5
	inc hl
	ld a, [hli]
	ld c, a
	and b
	jr z, .skip_3
	ld a, [hli]
	cp d
	jr nz, .skip_2
	ld a, e
	cp [hl]
	jr c, .skip_2
	inc hl
	ld a, [hli]
	cp e
	jr c, .loop
	scf
	ret

.skip_5
	inc hl
	inc hl
.skip_3
	inc hl
.skip_2
	inc hl
	inc hl
	jr .loop

CheckFreeTravelerObjectStruct:
; Returns carry if there is room for another object on screen.
	ld hl, wObject1MapObjectIndex
	ld de, OBJECT_LENGTH
	ld b, NUM_OBJECT_STRUCTS - 1
.loop
	ld a, [hl]
	inc a
	assert UNASSOCIATED_OBJECT == -1
	scf
	ret z
	add hl, de
	dec b
	jr nz, .loop
	and a
	ret

GetTravelerSpawnDistance:
; Returns how far from the player the trainer starts in c,
; and the player's direction in a.
	ld a, [wTravelerFromCave]
	and a
	ld c, TRAVELER_SPAWN_DISTANCE_CAVE
	jr nz, GetTravelerPlayerDirection
	call GetTravelerPlayerDirection
	ld c, TRAVELER_SPAWN_DISTANCE
	cp RIGHT
	ret nz
	ld c, TRAVELER_SPAWN_DISTANCE_RIGHT
	ret

GetTravelerSpawnCoords:
; Returns the coordinates ahead of the player where the trainer starts in de,
; or carry if another character is in the way.
	call GetTravelerSpawnDistance
	ld b, a
	ld a, [wXCoord]
	add 4
	ld d, a
	ld a, [wYCoord]
	add 4
	ld e, a
	xor a ; ignore the player's own object
	ldh [hMapObjectIndexBuffer], a
.loop
	ld a, b
	assert DOWN == 0 && UP == 1 && LEFT == 2 && RIGHT == 3
	and a
	jr z, .down
	dec a
	jr z, .up
	dec a
	jr z, .left
	inc d
	jr .moved
.down
	inc e
	jr .moved
.up
	dec e
	jr .moved
.left
	dec d
.moved
	push bc
	push de
	farcall IsNPCAtCoord
	pop de
	pop bc
	ret c
	dec c
	jr nz, .loop
	and a
	ret

SpawnTraveler:
; Picks a trainer other than the last one, and places them at de.
	push de
	ld a, NUM_TRAVELERS - 1
	call RandomRange
	ld hl, wTraveler
	cp [hl]
	sbc -1 ; a++ if not carry
	ld [hl], a

	ld a, TRAVELER_OBJECT
	call GetMapObject
	ld h, b
	ld l, c
	push hl
	call GetTravelerEntry
	assert TRAVELER_SPRITE == 1
	inc hl
	ld b, [hl]
	call GetTravelerPlayerDirection
	add LOW(.MovementFunctions)
	ld l, a
	adc HIGH(.MovementFunctions)
	sub l
	ld h, a
	ld c, [hl]
	pop hl
	pop de

	assert UNASSOCIATED_MAPOBJECT == -1
	ld a, -1
	ld [wObjectMasks + TRAVELER_OBJECT], a ; hidden until the script's appear
	ld [hli], a ; MAPOBJECT_OBJECT_STRUCT_ID
	ld a, b
	ld [hli], a ; MAPOBJECT_SPRITE
	ld a, e
	ld [hli], a ; MAPOBJECT_Y_COORD
	ld a, d
	ld [hli], a ; MAPOBJECT_X_COORD
	ld a, c
	ld [hli], a ; MAPOBJECT_MOVEMENT
	xor a
	ld [hli], a ; MAPOBJECT_RADIUS
	ld [hli], a ; MAPOBJECT_PALETTE
	ld a, (-1 << 4) & $f0 | OBJECTTYPE_SCRIPT
	ld [hli], a ; MAPOBJECT_TYPE
	xor a
	ld [hli], a ; MAPOBJECT_SIGHT_RANGE
	ld [hli], a ; MAPOBJECT_SCRIPT_POINTER
	ld [hli], a
	dec a ; -1
	ld [hli], a ; MAPOBJECT_EVENT_FLAG
	ld [hl], a
	ret

.MovementFunctions:
; the trainer faces the player
	db SPRITEMOVEDATA_STANDING_UP    ; DOWN
	db SPRITEMOVEDATA_STANDING_DOWN  ; UP
	db SPRITEMOVEDATA_STANDING_RIGHT ; LEFT
	db SPRITEMOVEDATA_STANDING_LEFT  ; RIGHT

TravelerScript:
	showemote EMOTE_SHOCK, PLAYER, 15
	special Special_FadeOutMusic
	pause 15
	callasm TravelerCaveSoundAsm
	appear TRAVELER_OBJECT
	waitsfx
	callasm TravelerEncounterMusicAsm
	setlasttalked TRAVELER_OBJECT
	callasm TrainerWalkToPlayer
	applymovementlasttalked wMovementBuffer
	writeobjectxy LAST_TALKED
	faceobject PLAYER, LAST_TALKED
	opentext
	callasm TravelerGreetingAsm
	yesorno
	iffalsefwd .Refused
	callasm TravelerSeenAsm
	waitbutton
	closetext
	callasm LoadTravelerAsm
	startbattle
	callasm RestoreMapScriptsBankAsm
	dontrestartmapmusic
	reloadmapafterbattle
	special DeleteSavedMusic
	callasm TravelerEncounterMusicAsm
	opentext
	callasm TravelerAfterAsm
	callasm RollTravelerRewardAsm
	iffalsefwd .Leave
	promptbutton
	writetext TravelerRewardText
	promptbutton
	; RollTravelerRewardAsm left the quantity in wStringBuffer2
	verbosegiveitemvar ITEM_FROM_MEM, VAR_STRINGBUFFER2, iffalsefwd .GaveReward
.GaveReward:
	closetext
	sjumpfwd .WalkAway

.Refused:
	writetext TravelerRefusedText
.Leave:
	waitbutton
	closetext
.WalkAway:
	setlasttalked TRAVELER_OBJECT
	callasm TravelerLeaveMovementAsm
	applymovementlasttalked wMovementBuffer
	callasm TravelerCaveSoundAsm
	disappear TRAVELER_OBJECT
	waitsfx
	callasm RemoveTravelerAsm
	playmapmusic
	end

RollTravelerRewardAsm:
; Picks an entry from TravelerRewards after beating a trainer.
; Returns the item in hScriptVar (0 if none) and its quantity in wStringBuffer2.
	xor a
	ldh [hScriptVar], a

	assert WIN == 0
	ld a, [wBattleResult]
	and a
	ret nz

	ld a, TRAVELER_REWARDS_TOTAL
	call RandomRange
	ld hl, TravelerRewards
	ld bc, TRAVELER_REWARD_LENGTH
.loop
	sub [hl]
	jr c, .got_entry
	add hl, bc
	jr .loop

.got_entry
	inc hl
	ld a, [hli]
	ldh [hScriptVar], a
	ld a, [hli] ; minimum quantity
	ld b, a
	ld a, [hl] ; range size
	call RandomRange
	add b
	ld [wStringBuffer2], a
	ret

TravelerRewardText:
	text "That was a great"
	line "battle! Take this!"
	done

TravelerCaveSoundAsm:
; Caves sound the same both ways, see Script_warpsound.
	ld de, SFX_EXIT_BUILDING
	ld a, [wTravelerFromCave]
	and a
	ret z
	jmp PlaySFX

TravelerEncounterMusicAsm:
	ld e, MUSIC_NONE
	call PlayMusic
	xor a
	ld [wMusicFade], a
	call MaxVolume
	ld e, MUSIC_JESSIE_JAMES_ENCOUNTER
	jmp PlayMusic

TravelerLeaveMovementAsm:
; Walk back the way they came, until off screen or at the cave's entrance.
	ld a, TRAVELER_OBJECT
	call InitMovementBuffer
	call GetTravelerSpawnDistance
	dec c ; they are already one step away
	add LOW(.Steps)
	ld l, a
	adc HIGH(.Steps)
	sub l
	ld h, a
	ld a, [hl]
	call AppendToMovementBufferNTimes
	ld a, movement_step_end
	jmp AppendToMovementBuffer

.Steps:
	step_down
	step_up
	step_left
	step_right

RemoveTravelerAsm:
	ld a, TRAVELER_OBJECT
	call GetMapObject
	ld hl, MAPOBJECT_SPRITE
	add hl, bc
	xor a
	ld [hl], a
	; Without a battle, the map's music still counts as playing,
	; so playmapmusic would leave the encounter music on.
	assert MUSIC_NONE == 0
	ld [wMapMusic], a
	ret

RestoreMapScriptsBankAsm:
	ld a, [wTravelerMapScriptsBank]
	ld [wMapScriptsBank], a
	ret

IsTravelerBattle::
; Returns carry if the opponent is a travelling trainer with one of their
; travelling parties, not the same trainer met elsewhere.
	ld a, [wInBattleTowerBattle]
	and a
	ret nz
	ld a, [wOtherTrainerClass]
	ld hl, Travelers
	ld de, TRAVELER_ENTRY_SIZE
	ld b, NUM_TRAVELERS
.loop
	cp [hl]
	jr z, .found
	add hl, de
	dec b
	jr nz, .loop
	and a
	ret

.found
	; the travelling parties are the last ones of their class
	ld de, TRAVELER_PARTY
	add hl, de
	ld a, [wOtherTrainerID]
	cp [hl]
	ccf
	ret

GetTravelerEntry:
; returns hl = the current trainer's entry in Travelers
	ld a, [wTraveler]
	ld hl, Travelers
	ld bc, TRAVELER_ENTRY_SIZE
	rst AddNTimes
	ret

GetTravelerEntryMember:
; returns hl = offset de in the current trainer's entry
	push de
	call GetTravelerEntry
	pop de
	add hl, de
	ret

RollTravelerTeams:
; Called for New Game and New Game+.
	ld hl, wTravelerTeamRolls
	assert NUM_TRAVELERS == 4 * 4 ; 4 bytes with 4 rolls each
	assert NUM_TRAVELER_TEAMS <= %111
	ld b, 4
.byte
	ld c, 4
	ld de, 0 ; d = low bits, e = high bits
.roll
	push hl
	push de
	push bc
	ld a, NUM_TRAVELER_TEAMS
	call RandomRange
	pop bc
	pop de
	pop hl
	inc a
	sla e
	bit 2, a
	jr z, .got_high_bit
	inc e
.got_high_bit
	and %11
	sla d
	sla d
	or d
	ld d, a
	dec c
	jr nz, .roll
	push hl
	ld [hl], d
	push bc
	ld bc, wTravelerTeamHighRolls - wTravelerTeamRolls
	add hl, bc
	pop bc
	ld [hl], e
	pop hl
	inc hl
	dec b
	jr nz, .byte
	ret

GetTravelerTeam:
; returns a = which of their NUM_TRAVELER_TEAMS teams the current trainer uses
	ld a, [wTraveler]
	ld b, a
	and %11
	ld c, a
	ld a, b
	srl a
	srl a
	add LOW(wTravelerTeamRolls)
	ld l, a
	adc HIGH(wTravelerTeamRolls)
	sub l
	ld h, a
	ld e, [hl]
	push bc
	ld bc, wTravelerTeamHighRolls - wTravelerTeamRolls
	add hl, bc
	pop bc
	ld d, [hl]
	inc c
	jr .handle_loop
.loop
	srl e
	srl e
	srl d
.handle_loop
	dec c
	jr nz, .loop
	ld a, d
	and %1
	add a
	add a
	ld d, a
	ld a, e
	and %11
	or d
	jr z, .not_rolled
	dec a
	ret
.not_rolled
	; a save from before the rolls existed
	call RollTravelerTeams
	jr GetTravelerTeam

GetTravelerPartyStage:
; returns a = which of the NUM_TRAVELER_STAGES stages the trainers' teams are at
	eventflagcheck EVENT_BEAT_ELITE_FOUR
	ld a, NUM_TRAVELER_STAGES - 1
	ret nz
	call CountTravelerBadges
	; 1-2, 3-4, 5-6 or 7-8 badges
	dec a
	srl a
	cp NUM_TRAVELER_STAGES - 1
	ret c
	ld a, NUM_TRAVELER_STAGES - 2
	ret

GetTravelerStage:
; returns a = how far the trainers' own journeys are, for their greetings
	eventflagcheck EVENT_BEAT_ELITE_FOUR
	ld a, 3
	ret nz
	call CountTravelerBadges
	cp 8
	ld a, 2
	ret nc
	ld a, c
	cp 4
	ld a, 1
	ret nc
	xor a
	ret

TravelerGreetingAsm:
	call GetTravelerStage
	add a
	add TRAVELER_GREETINGS
	ld e, a
	ld d, 0
	jr PrintTravelerText

TravelerSeenAsm:
	ld de, TRAVELER_SEEN_TEXT
	jr PrintTravelerText

TravelerAfterAsm:
	ld de, TRAVELER_AFTER_TEXT
PrintTravelerText:
	call GetTravelerEntryMember
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld b, BANK(TravelerScript)
	jmp MapTextbox

LoadTravelerAsm:
	; the battle reads the win text from the map's script bank
	ld a, [wMapScriptsBank]
	ld [wTravelerMapScriptsBank], a
	ld a, BANK(TravelerScript)
	ld [wMapScriptsBank], a

	ld a, (1 << 7) | 1
	ld [wBattleScriptFlags], a
	; party id = first id + team * NUM_TRAVELER_STAGES + stage
	call GetTravelerTeam
	assert NUM_TRAVELER_STAGES == 5
	ld b, a
	add a
	add a
	add b
	push af
	call GetTravelerPartyStage
	pop bc
	add b
	push af
	ld de, TRAVELER_PARTY
	call GetTravelerEntryMember
	pop af
	add [hl]
	ld [wOtherTrainerID], a
	call GetTravelerEntry
	assert TRAVELER_CLASS == 0
	ld a, [hl]
	ld [wOtherTrainerClass], a
	ld de, TRAVELER_WIN_TEXT
	add hl, de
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

INCLUDE "data/events/traveling_trainers.asm"
INCLUDE "data/events/traveling_trainer_spots.asm"
