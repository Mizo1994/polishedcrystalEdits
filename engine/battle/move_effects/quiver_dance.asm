BattleCommand_quiverdance:
; Quiver Dance raises Sp.Atk, Sp.Def and Speed. Its slot is Victory Dance for
; VictoryDanceUsers, which raises Attack, Defense and Speed instead. It is No
; Retreat (Fighting) for NoRetreatUsers and Wyvern Cry (Dragon) for
; WyvernCryUsers: both raise all five stats and then stop the user from
; switching out or fleeing.
	farcall CheckUserIsNoRetreatUser
	jr c, .no_retreat
	farcall CheckUserIsVictoryDanceUser
	lb bc, SP_ATTACK, SP_DEFENSE
	jr nc, .got_stats_to_raise
	lb bc, ATTACK, DEFENSE
.got_stats_to_raise
	push bc
	call ForceRaiseStat
	pop bc
	ld b, c
	call ForceRaiseStat
	ld b, SPEED
	jmp ForceRaiseStat

.no_retreat
	; No Retreat/Wyvern Cry fails if the user is already under its effect.
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	bit SUBSTATUS_NO_RETREAT, [hl]
	jr nz, .failed
	; Wyvern Cry is a sound move: Soundproof on the foe blocks it.
	farcall CheckUserIsWyvernCryUser
	jr nc, .not_blocked
	call GetOpponentIgnorableAbility
	cp SOUNDPROOF
	jr nz, .not_blocked
	call AnimateFailedMove
	farjp RunEnemyNullificationAbilities

.not_blocked
	ld b, ATTACK
	call ForceRaiseStat
	ld b, DEFENSE
	call ForceRaiseStat
	ld b, SP_ATTACK
	call ForceRaiseStat
	ld b, SP_DEFENSE
	call ForceRaiseStat
	ld b, SPEED
	call ForceRaiseStat
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	set SUBSTATUS_NO_RETREAT, [hl]
	ld hl, NoRetreatTrappedText
	jmp StdBattleTextbox

.failed
	call AnimateFailedMove
	jmp PrintButItFailed
