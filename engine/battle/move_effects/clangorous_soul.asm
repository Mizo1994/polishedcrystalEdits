; Here rather than with the other move effects because the Effect Commands bank
; is full.

ClangorousSoulEffect:
; Quiver Dance's slot used as Clangorous Soul: raise all five stats for 1/3 of the
; user's max HP.
	call CheckClangorousSoulFails
	jr c, .failed
	farcall AnimateCurrentMove
	; the move's animation has played: don't replay it for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	call GetThirdMaxHP
	farcall SubtractHPFromUser_NotDamage
	call UpdateUserInParty
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, DEFENSE
	farcall ForceRaiseStat
	ld b, SP_ATTACK
	farcall ForceRaiseStat
	ld b, SP_DEFENSE
	farcall ForceRaiseStat
	ld b, SPEED
	farjp ForceRaiseStat

.failed
	farjp AnimateAndPrintFailedMove

CheckClangorousSoulFails:
; Carry if the user can't pay 1/3 of its max HP without fainting, or if none of its
; stats can go any higher.
	call GetThirdMaxHP
	call CompareHP
	ret c
	scf
	ret z
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_stat_levels
	ld hl, wEnemyStatLevels
.got_stat_levels
	ld b, SP_DEFENSE + 1
.next
	ld a, [hli]
	cp MAX_STAT_LEVEL
	ccf
	ret nc
	dec b
	jr nz, .next
	scf
	ret
