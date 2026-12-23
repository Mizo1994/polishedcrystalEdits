CoachingEffect:
; Switch out. BoostSwitchedInMon raises the replacement's stats once it is out.
	farcall CheckAnyOtherAliveMons
	jr z, .failed
	farcall AnimateCurrentMove
	farjp BattleCommand_switchout

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

CheckLeavingWithBoost:
; Carry if the user is being switched out by its own Coaching (a = nonzero) or
; Teleport (a = 0), which boost the replacement.
	; other kinds of switches have more or different flags
	ld a, [wDeferredSwitch]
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
	xor a
	scf
	ret

BoostSwitchedInMon:
; Raise the stats of the Pokemon that replaced a Coaching user (b = nonzero: Attack
; and Sp. Atk) or a Teleport user (b = 0: Speed).
	push bc
	; entry hazards may have knocked it out
	call HasUserFainted
	pop bc
	ret z

	; don't replay the last move's animation for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	ld a, b
	and a
	ld b, SPEED
	jr z, .last_stat
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, SP_ATTACK
.last_stat
	farcall ForceRaiseStat
	xor a
	ld [wAlreadyExecuted], a
	farjp CheckMirrorHerb
