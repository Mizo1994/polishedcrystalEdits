CoachingEffect:
; Switch out. CoachSwitchedInMon raises the replacement's stats once it is out.
	farcall CheckAnyOtherAliveMons
	jr z, .failed
	farcall AnimateCurrentMove
	farjp BattleCommand_switchout

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

CheckLeavingWithCoaching:
; Carry if the user is being switched out by its own Coaching.
	; other kinds of switches have more or different flags
	ld a, [wDeferredSwitch]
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

CoachSwitchedInMon:
; Raise the Attack and Sp. Atk of the Pokemon that replaced a Coaching user.
	; entry hazards may have knocked it out
	call HasUserFainted
	ret z

	; don't replay the last move's animation for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, SP_ATTACK
	farcall ForceRaiseStat
	xor a
	ld [wAlreadyExecuted], a
	farjp CheckMirrorHerb
