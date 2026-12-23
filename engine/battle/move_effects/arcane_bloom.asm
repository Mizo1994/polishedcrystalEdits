; Here rather than with the other move effects because the Effect Commands bank
; is full.

ArcaneBloomEffect:
; Plant a magic flower on the user and heal half of its max HP. The flower stays
; until the user leaves the field (see HandleArcaneBloom). Using the move again
; only heals: a flower can't raise the user's stats twice.
	call GetArcaneBloomAddr
	ld a, [hl]
	and WISH_ARCANE_BLOOM
	jr nz, .already_planted
	ld a, [hl]
	or ARCANE_BLOOM_PLANTED
	ld [hl], a
	farcall AnimateCurrentMove
	ld hl, ArcaneBloomText
	call StdBattleTextbox
	farcall CheckFullHP
	ret z
	jr .heal

.already_planted
	farcall CheckFullHP
	jr z, .full
	farcall AnimateCurrentMove
.heal
	call GetHalfMaxHP
	farcall RestoreHP
	call UpdateUserInParty
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

.full
	farcall AnimateFailedMove
	ld hl, HPIsFullText
	jmp StdBattleTextbox

HandleArcaneBloom:
; At the end of the second turn after the one it was planted, the flower blooms and
; raises all of its user's stats, once.
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	call GetArcaneBloomAddr
	ld a, [hl]
	and WISH_ARCANE_BLOOM
	ret z
	cp ARCANE_BLOOM_SPENT
	ret z
	; move on to the next state
	ld b, a
	ld a, [hl]
	add ARCANE_BLOOM_PLANTED
	ld [hl], a
	ld a, b
	cp ARCANE_BLOOM_READY
	ret nz

	; don't show a Pokemon that is out of sight
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	and SEMI_INVULNERABLE_MASK
	jr nz, .anim_done
	xor a
	ld [wNumHits], a
	ld [wBattleAnimParam], a
	ld de, ANIM_ARCANE_BLOOM_BOOST
	farcall PlayBattleAnimDE
.anim_done
	ld hl, ArcaneBloomBoostText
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
	ret

ClearArcaneBloom:
; The user is being replaced, so its flower is gone, even with Baton Pass.
	call GetArcaneBloomAddr
	ld a, [hl]
	and ~WISH_ARCANE_BLOOM
	ld [hl], a
	ret

GetArcaneBloomAddr:
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerWishCount
	ret z
	ld hl, wEnemyWishCount
	ret
