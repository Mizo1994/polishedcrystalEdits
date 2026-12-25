BattleCommand_quiverdance:
; Quiver Dance raises Sp.Atk, Sp.Def and Speed. Its slot is Victory Dance for
; VictoryDanceUsers, which raises Attack, Defense and Speed instead. It is No
; Retreat (Fighting) for NoRetreatUsers, which raises all five stats and then
; stops the user from switching out or fleeing. It is Wyvern Cry (Dragon) for
; WyvernCryUsers, which raises Attack, Sp.Atk and Speed, then takes away the
; Flying type's weaknesses on the user's side for WYVERN_CRY_TURNS turns (see
; _CheckTypeMatchup). It is Dragon Cheer (Dragon) for DragonCheerUsers:
; for 1/4 of the user's max HP, it raises a random stat of the user, then
; whichever Pokemon is in on the user's side gets another random stat raise at
; the end of each of the next DRAGON_CHEER_TURNS turns. It is Shift Gear (Steel)
; for ShiftGearUsers, which raises Attack by one stage and Speed by two. It is
; Clangorous Soul (Dragon) for ClangorousSoulUsers: see ClangorousSoulEffect.
	farcall CheckUserIsClangorousSoulUser
	jr c, .clangorous_soul
	farcall CheckUserIsDragonCheerUser
	jr c, .dragon_cheer
	farcall CheckUserIsNoRetreatUser
	jr c, .no_retreat
	farcall CheckUserIsWyvernCryUser
	jr c, .wyvern_cry
	farcall CheckUserIsShiftGearUser
	jr c, .shift_gear
	farcall CheckUserIsVictoryDanceUser
	lb bc, SP_ATTACK, SP_DEFENSE
	jr nc, .got_stats_to_raise
	lb bc, ATTACK, DEFENSE
.got_stats_to_raise
	call RaiseTwoStats
	ld b, SPEED
	jmp ForceRaiseStat

.shift_gear
	lb bc, ATTACK, ($10 | SPEED)
	jmp RaiseTwoStats

.wyvern_cry
	farjp StartWyvernCry

.clangorous_soul
	farjp ClangorousSoulEffect

.no_retreat
	; No Retreat fails if the user is already under its effect.
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	bit SUBSTATUS_NO_RETREAT, [hl]
	jr nz, .failed
	call .RaiseAllStats
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVarAddr
	set SUBSTATUS_NO_RETREAT, [hl]
	ld hl, NoRetreatTrappedText
	jmp StdBattleTextbox

.failed
	jmp AnimateAndPrintFailedMove

.RaiseAllStats:
	ld b, ATTACK
	call ForceRaiseStat
	ld b, DEFENSE
	call ForceRaiseStat
	ld b, SP_ATTACK
	call ForceRaiseStat
	ld b, SP_DEFENSE
	call ForceRaiseStat
	ld b, SPEED
	jmp ForceRaiseStat

.dragon_cheer
	; Dragon Cheer fails if it is already cheering on the user's side.
	call GetDragonCheerCountAddr
	ld a, [hl]
	and HAZARDS_DRAGON_CHEER
	jr nz, .failed
	; It costs 1/4 of the user's max HP, so it fails if the user has that
	; much HP or less.
	push hl
	call GetQuarterMaxHP
	call CompareHP
	pop hl
	jr c, .failed
	jr z, .failed
	; Count the turn it's used plus the 3 turns after it: the side gets a
	; random stat boost at the end of each of those 3 turns.
	assert DRAGON_CHEER_TURNS + 1 <= HAZARDS_DRAGON_CHEER
	ld a, [hl]
	or DRAGON_CHEER_TURNS + 1
	ld [hl], a
	call AnimateCurrentMove
	; the move's animation has played: don't replay it for the stat raise
	ld a, 1
	ld [wAlreadyExecuted], a
	call GetQuarterMaxHP
	farcall SubtractHPFromUser_NotDamage
	call UpdateUserInParty
	ld hl, DragonCheerText
	call StdBattleTextbox
	; fallthrough

DragonCheerRaiseRandomStat:
; Raise a random one of the user's Attack, Defense, Speed, Sp.Atk and Sp.Def
; that isn't already maxed by one stage. Does nothing if all five are maxed.
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_stat_levels
	ld hl, wEnemyStatLevels
.got_stat_levels
	; are all five maxed?
	push hl
	ld b, SP_DEFENSE + 1
.check_maxed
	ld a, [hli]
	cp MAX_STAT_LEVEL
	jr c, .not_all_maxed
	dec b
	jr nz, .check_maxed
	pop hl
	ret

.not_all_maxed
	pop hl
.pick
	ld a, SP_DEFENSE + 1
	call BattleRandomRange
	ld c, a
	ld b, 0
	push hl
	add hl, bc
	ld a, [hl]
	pop hl
	cp MAX_STAT_LEVEL
	jr nc, .pick
	ld b, c
	jmp ForceRaiseStat

GetDragonCheerCountAddr::
; hl = the user's side's hazards byte, whose HAZARDS_DRAGON_CHEER bits count
; the turns of Dragon Cheer left on that side
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerHazards
	ret z
	ld hl, wEnemyHazards
	ret
