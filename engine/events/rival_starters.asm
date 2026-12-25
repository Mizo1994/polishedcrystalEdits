; The rival and Lyra each take one of the three types of starter in Elm's Lab.
; Which of that type's starters they get, and which of their
; NUM_RIVAL_TEAMS teams they use with it, are four separate rolls.

INCLUDE "data/pokemon/lyra_nicknames.asm"

RollRivalTeams:
; Called for New Game and New Game+.
	ld hl, wRivalStarterRoll
	ld a, NUM_TYPE_STARTER_CHOICES
	call .Roll
	assert wRivalStarterRoll + 1 == wRivalTeamRoll
	ld a, NUM_RIVAL_TEAMS
	call .Roll
	assert wRivalTeamRoll + 1 == wLyraStarterRoll
	ld a, NUM_TYPE_STARTER_CHOICES
	call .Roll
	assert wLyraStarterRoll + 1 == wLyraTeamRoll
	ld a, NUM_RIVAL_TEAMS
	; fallthrough
.Roll:
; [hli] = random number from 1 to a
	push af
	call DelayFrame
	pop af
	call RandomRange
	inc a
	ld [hli], a
	ret

GetRivalStarter:
; Put the rival's starter in hScriptVar for USE_SCRIPT_VAR,
; and its name in wStringBuffer3.
	ld de, EVENT_RIVAL_GOT_CYNDAQUIL
	call CheckStarterEvent
	ld c, STARTERS_FIRE
	jr nz, .got_type
	ld de, EVENT_RIVAL_GOT_CHIKORITA
	call CheckStarterEvent
	ld c, STARTERS_GRASS
	jr nz, .got_type
	ld c, STARTERS_WATER
.got_type
	ld a, [wRivalStarterRoll]
	call GetStarterIndex
	jr LoadRivalStarter

GetLyraStarter:
; Put Lyra's starter in hScriptVar for USE_SCRIPT_VAR, its name in
; wStringBuffer3, and Lyra's nickname for it in wStringBuffer4.
	ld de, EVENT_LYRA_GOT_CYNDAQUIL
	call CheckStarterEvent
	ld c, STARTERS_FIRE
	jr nz, .got_type
	ld de, EVENT_LYRA_GOT_TOTODILE
	call CheckStarterEvent
	ld c, STARTERS_WATER
	jr nz, .got_type
	ld c, STARTERS_GRASS
.got_type
	ld a, [wLyraStarterRoll]
	call GetStarterIndex
	push af
	ld hl, LyraStarterNicknames
	call GetNthString
	ld d, h
	ld e, l
	ld hl, wStringBuffer4
	call CopyName2
	pop af
	; fallthrough
LoadRivalStarter:
; a = index into TypeStarterMons
	assert TypeStarterMons == ExtraStarterMons.End
	add NUM_EXTRA_STARTER_MONS
	call ExtraStarter_GetMon
	ld a, b
	ldh [hScriptVar], a
	ld a, c
	ldh [hScriptVar+1], a
	call ExtraStarter_GetName
	ld hl, wStringBuffer3
	jmp CopyName2

CheckStarterEvent:
; Return nz if event de is set.
	ld b, CHECK_FLAG
	jmp EventFlagAction

GetStarterIndex:
; Return a = index into TypeStarterMons for roll a and STARTERS_* type c.
; Treat an invalid roll as the classic starter.
	dec a
	cp NUM_TYPE_STARTER_CHOICES
	jr c, .valid
	ld a, CLASSIC_STARTER_ROLL - 1
.valid
	dec c
	ret z
	add NUM_TYPE_STARTER_CHOICES
	jr .valid
