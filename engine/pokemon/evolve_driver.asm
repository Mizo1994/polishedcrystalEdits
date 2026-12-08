; Evolution flow that does not read EvosAttacks directly, so it can live
; outside bank 6 (FillMoves etc. in evolve.asm must share the data bank).

EvolvePokemon:
	ld hl, wEvolvableFlags
	xor a
	ld [hl], a
	ld a, [wCurPartyMon]
	ld c, a
	ld b, SET_FLAG
	farcall EvoFlagAction
EvolveAfterBattle:
	xor a
	ld [wMonTriedToEvolve], a
	dec a
	ld [wCurPartyMon], a
	push hl
	push bc
	push de
	ld a, [wPartyCount]
	and a
	jr z, EvolveAfterBattle_ReturnToMap
	push af
EvolveAfterBattle_MasterLoop:
	ld hl, wCurPartyMon
	inc [hl]

	pop af
	cp [hl]
	jr z, EvolveAfterBattle_ReturnToMap

	push af
	ld a, MON_SPECIES
	call GetPartyParamLocationAndValue
	ld [wEvolutionOldSpecies], a
	ld bc, MON_FORM - MON_SPECIES
	add hl, bc
	ld a, [hl]
	ld [wEvolutionOldForm], a

	ld a, [wCurPartyMon]
	ld c, a
	ld hl, wEvolvableFlags
	ld b, CHECK_FLAG
	farcall EvoFlagAction
	ld a, c
	and a
	jr z, EvolveAfterBattle_MasterLoop

	farcall CheckHowToEvolve
	jr z, EvolveAfterBattle_MasterLoop

	ld a, $1
	ld [wMonTriedToEvolve], a

	call TryToEvolve
	call c, CancelEvolution

	jr EvolveAfterBattle_MasterLoop

EvolveAfterBattle_ReturnToMap:
	pop de
	pop bc
	pop hl
	ld a, [wLinkMode]
	and a
	ret nz
	ld a, [wBattleMode]
	and a
	ret nz
	ld a, [wMonTriedToEvolve]
	and a
	call nz, RestartMapMusic
	ret

TryToEvolve:
	ld hl, Text_WhatEvolving
	call PrintText

	ld c, 50
	call DelayFrames

	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 0, 0
	lb bc, 12, 20
	call ClearBox

	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call ClearSprites

	farcall EvolutionAnimation

	push af
	call ClearSprites
	pop af
	ret c

	ld hl, Text_CongratulationsYourPokemon
	call PrintText

	ld hl, wEvolutionNewSpecies
	ld a, [hli]
	ld [wCurSpecies], a
	ld [wTempMonSpecies], a
	ld [wNamedObjectIndex], a

	ld a, [hl]
	ld [wCurForm], a
	ld [wTempMonForm], a
	ld [wNamedObjectIndex+1], a

	call GetPokemonName
	ld hl, Text_EvolvedIntoPKMN
	call PrintTextboxText

	ld e, MUSIC_NONE
	call PlayMusic
	ld de, SFX_CAUGHT_MON
	call PlayWaitSFX

	ld c, 40
	call DelayFrames

	call ClearScreen
	call ApplyAttrAndTilemapInVBlank
	farcall UpdateSpeciesNameIfNotNicknamed
	call GetBaseData

	ld hl, wTempMonEVs - 1
	ld de, wTempMonMaxHP
	farcall GetHyperTraining
	inc a ; factor in EVs
	ld b, a
	farcall CalcPkmnStats

	ld a, [wCurPartyMon]
	ld hl, wPartyMons
	ld bc, PARTYMON_STRUCT_LENGTH
	rst AddNTimes
	ld e, l
	ld d, h
	ld bc, MON_MAXHP
	add hl, bc
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld hl, wTempMonMaxHP + 1
	ld a, [hld]
	sub c
	ld c, a
	ld a, [hl]
	sbc b
	ld b, a
	ld hl, wTempMonHP + 1
	ld a, [hl]
	add c
	ld [hld], a
	ld a, [hl]
	adc b
	ld [hl], a

	ld hl, wTempMonSpecies
	ld bc, PARTYMON_STRUCT_LENGTH
	rst CopyBytes

	xor a
	ld [wMonType], a
	ld a, [wCurSpecies]
	ld [wTempSpecies], a
	ld c, a
	ld a, [wCurForm]
	ld b, a
	call SetSeenAndCaughtMon

	farcall LearnEvolutionMove
	farcall LearnLevelMoves

	and a
	ret

CancelEvolution:
	ld hl, Text_StoppedEvolving
	call PrintText
	jmp ClearTileMap

Text_CongratulationsYourPokemon:
	; Congratulations! Your @ @
	text_farend _CongratulationsYourPokemonText
Text_EvolvedIntoPKMN:
	; evolved into @ !
	text_farend _EvolvedIntoText
Text_StoppedEvolving:
	; Huh? @ stopped evolving!
	text_farend _StoppedEvolvingText
Text_WhatEvolving:
	; What? @ is evolving!
	text_farend _EvolvingText
