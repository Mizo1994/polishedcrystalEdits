Special_ElemFangTutor:
; Special_MoveTutor for an elemental punch/fang slot, only for ElemFangUsers
	ld a, ELEM_TUTOR_FANGS
	jr _ElemTutor

Special_ElemPunchTutor:
; Special_MoveTutor for an elemental punch/fang slot, except for ElemFangUsers
	ld a, ELEM_TUTOR_PUNCHES
	; fallthrough
_ElemTutor:
	ld [wElemTutorFilter], a
	call Special_MoveTutor
	xor a
	ld [wElemTutorFilter], a
	ret

Special_MoveTutor:
	call FadeToMenu
	call ClearBGPalettes
	call ClearScreen
	call DelayFrame
	ld a, CGB_PACKPALS
	call GetCGBLayout
	xor a
	ld [wItemAttributeParamBuffer], a
	ldh a, [hScriptVar]
	and a
	ld [wPutativeTMHMMove], a
	jr z, .relearner
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1
	ld a, [wElemTutorFilter]
	cp ELEM_TUTOR_FANGS
	jr nz, .relearner
	; show the fang's name, as any ElemFangUsers member would see it
	assert !HIGH(EKANS)
	lb bc, PLAIN_FORM, EKANS
	ld de, wStringBuffer2
	farcall AdjustMoveNameForSpecies
.relearner
	farcall ChooseMonToLearnTMHM
	jr c, .cancel
	jr .enter_loop

.loop
	farcall ChooseMonToLearnTMHM_NoRefresh
	jr c, .cancel
.enter_loop
	call CheckCanLearnMoveTutorMove
	jr nc, .loop
	xor a
	jr .quit

.cancel
	ld a, -1
.quit
	ldh [hScriptVar], a
	jmp CloseSubmenu

CheckCanLearnMoveTutorMove:
	ld hl, .MenuDataHeader
	call LoadMenuHeader

	ld a, MON_FORM
	call GetPartyParamLocationAndValue
	and SPECIESFORM_MASK
	ld [wCurForm], a

	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname

	ld a, [wPutativeTMHMMove]
	and a
	jr z, .reminder

	farcall CanLearnTMHMMove
	ld a, c
	and a
	jr nz, .can_learn
	push de
	ld de, SFX_WRONG
	call PlaySFX
	pop de
	ld a, BANK(Text_TMHMNotCompatible)
	ld hl, Text_TMHMNotCompatible
	call FarPrintText
	jr .didnt_learn

.can_learn
	farcall KnowsMove
	jr c, .didnt_learn

	farcall LearnMove
.perform_move_learn
	ld a, b
	and a
	jr z, .didnt_learn

	ld c, HAPPINESS_LEARNMOVE
	farcall ChangeHappiness
	jr .learned

.reminder
	farcall ChooseMoveToRelearn
	jr nc, .can_remind
	push de
	ld de, SFX_WRONG
	call PlaySFX
	pop de
	ld a, BANK(MoveReminderNoMovesText)
	ld hl, MoveReminderNoMovesText
	call FarPrintText
	jr .didnt_learn

.can_remind
	jr z, .didnt_learn
	ld a, [wMoveScreenSelectedMove]
	ld [wPutativeTMHMMove], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1
	farcall LearnMove
	xor a
	ld [wPutativeTMHMMove], a
	jr .perform_move_learn

.didnt_learn
	call ExitMenu
	and a
	ret

.learned
	call ExitMenu
	scf
	ret

.MenuDataHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 12, 19, 17
