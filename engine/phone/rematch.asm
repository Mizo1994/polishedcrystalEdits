; Shared trainer rematch engine.
;
; Every rematch trainer has one row in RematchTrainers (data/phone/rematches.asm).
; Map scripts use the rematchbattle macro, phone scripts use the
; RematchPlayerCall and RematchIncomingCall specials. All of them take the
; trainer's REMATCH_* index in hScriptVar.
;
; The team used is the strongest one the player's badge count has unlocked,
; however many times the trainer has been fought before.

GetRematchData:
; Return hl = RematchTrainers row for index a.
	ld hl, RematchTrainers
	ld bc, REMATCH_DATA_SIZE
	rst AddNTimes
	ret

RematchReadyFlagAction:
; Do action b on the "ready for rematch" flag of index c.
; For CHECK_FLAG, returns nz if set.
	ld hl, wDailyRematchFlags
	jr RematchFlagAction

RematchDoneFlagAction:
; Do action b on the "fought a rematch today" flag of index c.
	ld hl, wDailyRematchDoneFlags
	; fallthrough
RematchFlagAction:
	push bc
	ld d, 0
	ld e, c
	call FlagAction
	pop bc
	and a
	ret

GetRematchTier:
; Return a = rematch team (0 = first team, 1-4 = rematch teams)
; unlocked by the player's badges, for index a.
	call GetRematchData
	ld de, REMATCH_TIER_BADGES
	add hl, de
	push hl
	ld hl, wBadges
	ld b, wBadgesEnd - wBadges
	call CountSetBits
	pop hl
	ld b, a
	ld c, 0
	ld e, NUM_REMATCH_TIERS
.loop
	ld a, b
	cp [hl]
	jr c, .done
	inc c
	inc hl
	dec e
	jr nz, .loop
.done
	ld a, c
	ret

LoadRematchTrainer:
; Load the right team for index [hScriptVar] like loadtrainer does.
; Returns the team (0-4) in [hScriptVar].
	ldh a, [hScriptVar]
	push af
	call GetRematchTier
	ld e, a
	pop af
	push de
	call GetRematchData
	pop de
	inc hl ; REMATCH_TRAINER_CLASS
	ld a, [hli]
	ld [wOtherTrainerClass], a
	ld a, [hl] ; REMATCH_FIRST_PARTY
	add e
	ld [wOtherTrainerID], a
	ld a, (1 << 7) | 1
	ld [wBattleScriptFlags], a
	xor a ; TRAINERPAL_NONE
	ld [wTrainerPal], a
	ld a, e
	ldh [hScriptVar], a
	ret

FinishRematch:
; After a rematch with index [hScriptVar]: clear the ready flag and mark
; the trainer as fought today. Returns the team fought (0-4) in [hScriptVar].
	ldh a, [hScriptVar]
	ld c, a
	ld b, RESET_FLAG
	call RematchReadyFlagAction
	ld b, SET_FLAG
	call RematchDoneFlagAction
	ld a, c
	call GetRematchTier
	ldh [hScriptVar], a
	ret

RematchPlayerCall:
; The player called rematch trainer [hScriptVar].
; Returns a REMATCHCALL_* value in [hScriptVar].
	call RematchCallCommonChecks
	ret z
	; More likely on one of the trainer's two preferred days.
	push bc
	ld a, c
	call GetRematchData
	pop bc
	ld de, REMATCH_PREFERRED_DAYS
	add hl, de
	call GetWeekday
	cp [hl]
	jr z, .preferred
	inc hl
	cp [hl]
	jr z, .preferred
	ld b, REMATCH_OTHER_DAY_CHANCE
	jr RematchRollCall

.preferred
	ld b, REMATCH_PREFERRED_DAY_CHANCE
	jr RematchRollCall

RematchIncomingCall:
; Rematch trainer [hScriptVar] is calling the player.
; Returns a REMATCHCALL_* value in [hScriptVar].
	call RematchCallCommonChecks
	ret z
	ld b, REMATCH_INCOMING_CHANCE
	; fallthrough
RematchRollCall:
; Set up a rematch with index c with chance b.
	call Random
	cp b
	jr nc, RematchCallNone
	ld b, SET_FLAG
	call RematchReadyFlagAction
	ld a, REMATCHCALL_WANTS_BATTLE
	ldh [hScriptVar], a
	ret

RematchCallCommonChecks:
; Returns z if the call's result is already decided (and in [hScriptVar]),
; otherwise nz with c = index.
	ldh a, [hScriptVar]
	ld c, a
	ld b, CHECK_FLAG
	call RematchReadyFlagAction
	jr nz, .ready
	ld b, CHECK_FLAG
	call RematchDoneFlagAction
	jr nz, .none
	; still undecided
	or 1
	ret

.ready
	ld a, REMATCHCALL_READY
	ldh [hScriptVar], a
	xor a
	ret

.none
	call RematchCallNone
	xor a
	ret

RematchCallNone:
	xor a ; REMATCHCALL_NONE
	ldh [hScriptVar], a
	ret

PlacePhoneContactRematchMark::
; Write the Pokégear phone list mark for phone contact a to [hl]:
; "!" if the trainer is ready for a rematch, "★" if today is one of their
; preferred days to be called, or nothing otherwise.
	push hl
	call .GetMark
	pop hl
	ld [hl], a
	ret

.GetMark:
	ld e, a
	ld hl, RematchTrainers
	ld c, 0
.find
	ld a, [hl]
	cp e
	jr z, .found
	ld a, REMATCH_DATA_SIZE
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	inc c
	ld a, c
	cp NUM_REMATCH_TRAINERS
	jr c, .find
	; not a rematch trainer; maybe a gift caller (Beverly, Derek)
	ld hl, GiftCallerDays
.find_gift
	ld a, [hli]
	cp -1
	jr z, .blank
	cp e
	jr z, .found_gift
	inc hl
	inc hl
	inc hl
	inc hl
	jr .find_gift

.blank
	ld a, ' '
	ret

.found_gift
	push hl
	inc hl
	inc hl
	ld c, [hl] ; "has an item" flag
	ld b, CHECK_FLAG
	call GiftCallerFlagAction
	pop hl
	ld a, '!'
	ret nz
	push hl
	inc hl
	inc hl
	inc hl
	ld c, [hl] ; "found an item on a gift-day call today" flag
	ld b, CHECK_FLAG
	call GiftCallerFlagAction
	pop hl
	jr nz, .blank
	call GetWeekday
	cp [hl]
	jr z, .preferred
	inc hl
	cp [hl]
	jr nz, .blank
	jr .preferred

.found
	push hl
	ld b, CHECK_FLAG
	call RematchReadyFlagAction
	pop hl
	ld a, '!'
	ret nz
	push hl
	ld b, CHECK_FLAG
	call RematchDoneFlagAction
	pop hl
	jr nz, .blank
	ld de, REMATCH_PREFERRED_DAYS
	add hl, de
	call GetWeekday
	cp [hl]
	jr z, .preferred
	inc hl
	cp [hl]
	jr nz, .blank
.preferred
	ld a, '★'
	ret

GiftCallerFlagAction:
	ld hl, wDailyPhoneItemFlags
	jp RematchFlagAction

GiftCallerDays:
; phone contact, gift days x2, wDailyPhoneItemFlags bits for "has an item"
; and "found an item on a gift-day call today".
; Keep the days in step with engine/phone/scripts/beverly.asm and derek.asm.
	db PHONE_POKEFAN_BEVERLY, TUESDAY, SATURDAY, 0, 12
	db PHONE_POKEFANM_DEREK,  MONDAY,  THURSDAY, 6, 13
	db -1

INCLUDE "data/phone/rematches.asm"
