; Here rather than with the other move effects because the Effect Commands bank
; is full.

MagicCircleEffect:
; Draw a magic circle around the user and heal 1/3 of its max HP. The circle stays
; until the user leaves the field (see HandleMagicCircle). Using the move again
; only heals: a circle can't raise the user's stats twice.
	call GetMagicCircleAddr
	ld a, [hl]
	and WISH_MAGIC_CIRCLE
	jr nz, .already_drawn
	ld a, [hl]
	or MAGIC_CIRCLE_DRAWN
	ld [hl], a
	farcall AnimateCurrentMove
	ld hl, MagicCircleText
	call StdBattleTextbox
	farcall CheckFullHP
	ret z
	jr .heal

.already_drawn
	farcall CheckFullHP
	jr z, .full
	farcall AnimateCurrentMove
.heal
	call GetThirdMaxHP
	farcall RestoreHP
	call UpdateUserInParty
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

.full
	farcall AnimateFailedMove
	ld hl, HPIsFullText
	jmp StdBattleTextbox

HandleMagicCircle:
; At the end of each turn after the one it was drawn, a magic circle heals 1/16 of
; its user's max HP. The first time, it also raises all of its stats.
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	call GetMagicCircleAddr
	ld a, [hl]
	and WISH_MAGIC_CIRCLE
	ret z
	cp MAGIC_CIRCLE_SPENT
	jr z, .heal
	; DRAWN becomes READY, READY becomes SPENT
	ld b, a
	ld a, [hl]
	add MAGIC_CIRCLE_DRAWN
	ld [hl], a
	ld a, b
	cp MAGIC_CIRCLE_DRAWN
	ret z

	; don't show a Pokemon that is out of sight
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	and SEMI_INVULNERABLE_MASK
	jr nz, .anim_done
	xor a
	ld [wNumHits], a
	ld [wBattleAnimParam], a
	ld de, ANIM_MAGIC_CIRCLE_BOOST
	farcall PlayBattleAnimDE
.anim_done
	ld hl, MagicCircleBoostText
	call StdBattleTextbox
	; don't replay the last move's animation for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, DEFENSE
	farcall ForceRaiseStat
	ld b, SPEED
	farcall ForceRaiseStat
	ld b, SP_ATTACK
	farcall ForceRaiseStat
	ld b, SP_DEFENSE
	farcall ForceRaiseStat
	xor a
	ld [wAlreadyExecuted], a

.heal
	farcall CheckFullHP
	ret z
	call GetSixteenthMaxHP
	farcall RestoreHP
	ld hl, MagicCircleHealText
	jmp StdBattleTextbox

ClearMagicCircle:
; The user is being replaced, so its circle is gone, even with Baton Pass.
	call GetMagicCircleAddr
	ld a, [hl]
	and ~WISH_MAGIC_CIRCLE
	ld [hl], a
	ret

GetMagicCircleAddr:
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerWishCount
	ret z
	ld hl, wEnemyWishCount
	ret
