CoachingEffect:
; Switch out. BoostSwitchedInMon raises the replacement's stats once it is out.
; Chilly Reception gets here too, since the Effect Commands bank has no room for a
; command of its own.
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_CHILLY_RECEPTION
	jr nz, .switch
	; if it's already hailing, it only switches
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	jr nz, ChillyReceptionEffect
.switch
	farcall CheckAnyOtherAliveMons
	jr z, .failed
	farcall AnimateCurrentMove
	farjp BattleCommand_switchout

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

CheckLeavingWithBoost:
; Carry if the user is being switched out by its own Coaching, Teleport or Baton
; Pass, which boost the replacement. Returns that move's effect in a.
	; other kinds of switches have more or different flags
	ld a, [wDeferredSwitch]
	bit SWITCH_BATON_PASS, a
	jr nz, .baton_pass
	cp 1 << SWITCH_DEFERRED ; only set exactly by Teleport
	jr z, .teleport
	cp 1 << SWITCH_DEFERRED | 1 << SWITCH_PURSUIT
	jr nz, .no
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_COACHING
	scf
	ret z
.no
	and a
	ret
.teleport
	ld a, EFFECT_TELEPORT
	scf
	ret
.baton_pass
	ld a, EFFECT_BATON_PASS
	scf
	ret

BoostSwitchedInMon:
; Raise the stats of the Pokemon that replaced the user of a move with effect b:
; Attack and Sp. Atk for Coaching, Speed for Teleport, or a random one of its first
; five stats that isn't maxed for Baton Pass.
	push bc
	; entry hazards may have knocked it out
	call HasUserFainted
	pop bc
	ret z

	; don't replay the last move's animation for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	ld a, b
	cp EFFECT_BATON_PASS
	jr z, .random_stat
	cp EFFECT_TELEPORT
	ld b, SPEED
	jr z, .last_stat
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, SP_ATTACK
.last_stat
	farcall ForceRaiseStat
	jr .done
.random_stat
	farcall DragonCheerRaiseRandomStat
.done
	xor a
	ld [wAlreadyExecuted], a
	farjp CheckMirrorHerb
