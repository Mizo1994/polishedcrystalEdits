CheckFaint:
; Returns carry if the battle is over.
	farcall ResolveFaints
	ret c
	farjp HandleEmergencyExits

HandleBetweenTurnEffects:
; Things handled at endturn. Things commented out are currently not in Polished.
	call CheckFaint
	ret c
	call HandleWeather
	call CheckFaint
	ret c
	call HandleAffectionSelfCure
	call HandleFutureSight
	call CheckFaint
	ret c
	call HandleWish
	call CheckFaint
	ret c
	call HandleEndturnBlockA
	call CheckFaint
	ret c
	farcall HandleArcaneBloom
	; aqua ring
	; ingrain
	call HandleLeechSeed
	call CheckFaint
	ret c
	call HandleSeance
	call CheckFaint
	ret c
	farcall HandleMyceliumTrap
	call CheckFaint
	ret c
	call HandlePoison
	call CheckFaint
	ret c
	call HandleBurn
	call CheckFaint
	ret c
	call HandleFreeze
	call CheckFaint
	ret c
	; nightmare
	call HandleCurse
	call CheckFaint
	ret c
	farcall HandleGrudge
	call HandleWrap
	call CheckFaint
	ret c
	; taunt
	call HandleEncore
	call HandleDisable
	call HandleTaunt
	call HandleThroatChop
	; telekinesis
	; heal block
	; embargo
	; yawn
	call HandlePerishSong
	call CheckFaint
	ret c
	call HandleRoost
	call HandleReflect
	call HandleLightScreen
	call HandleAuroraVeil
	call HandleSpellWard
	call HandleSafeguard
	call HandleMist
	call HandleDragonCheer
	call HandleTailwind
	call HandleWyvernCry
	call HandleMagnetRise
	; lucky chant
	; rainbow dissipating (water+fire pledge)
	; sea of fire dissipating (grass+fire pledge)
	; swamp dissipating (water+grass pledge)
	call HandleTrickRoom
	; water sport
	; mud sport
	; wonder room
	; magic room
	; gravity
	; terrain (dissipating, grass terrain recovery is elsewhere)
	call HandleEndturnBlockB
	call CheckFaint ; handle Moody -> Eject Pack -> switch -> hazard faint
	ret c
	; Things below do not exist in 7gen -- it's here to avoid some quirks
	call HandleLeppaBerry
	call HandleHealingItems

	; these run even if the user switched at endturn
	ld hl, wPlayerSubStatus4
	res SUBSTATUS_FLINCHED, [hl]
	ld hl, wEnemySubStatus4
	res SUBSTATUS_FLINCHED, [hl]

	call UpdateBattleMonInParty
	call UpdateEnemyMonInParty

.endturn_loop
	; Resolve faints, just in case
	call CheckFaint
	ret c
	call LoadTileMapToTempTileMap

	; If player is fainted in wild battle, maybe try flee
	call HasPlayerFainted
	jr nz, .player_not_fleeing

	farcall AskUseNextPokemon
	jr nc, .player_not_fleeing
	ld a, 1
	ld [wBattleEnded], a
	ret

.player_not_fleeing
	; figure out which Pokémon fainted
	ld e, 0
	call HasPlayerFainted
	jr nz, .player_not_fainted
	set 0, e
.player_not_fainted
	call HasEnemyFainted
	jr nz, .enemy_not_fainted
	set 1, e
.enemy_not_fainted
	ld a, e
	and a
	ret z
	push de
	cp 3
	jr nz, .not_both
	farcall GetBothSwitchTarget
	jr .got_target
.not_both
	call SetPlayerTurn
	bit 1, e
	call nz, SetEnemyTurn
	farcall GetUserSwitchTarget

.got_target
	; If enemy has fainted, display enemy trainer mons left (pokéballs)
	call HasEnemyFainted
	jr nz, .skip_trainerhud
	farcall EnemySwitch_TrainerHud
.skip_trainerhud
	; If player has a switch target, continue as if we're in "Set" mode
	ld a, [wPlayerSwitchTarget]
	and a
	jr nz, .player_set_mode

	; Enemy, but not player, has chosen a switch-in. Maybe prompt a switch
	farcall CheckAnyOtherAlivePartyMons
	jr z, .player_set_mode

	; In Battle Tower or Link mode, always use "Set" mode.
	ld a, [wLinkMode]
	and a
	jr nz, .player_set_mode
	ld a, [wInBattleTowerBattle]
	and a
	jr nz, .player_set_mode

	; Obviously, if we're playing in Set mode, assume Set mode...
	ld a, [wOptions2]
	and 1 << BATTLE_SWITCH | 1 << BATTLE_PREDICT
	jr z, .player_set_mode
	farcall OfferSwitch

.player_set_mode
	ld a, [wPlayerSwitchTarget]
	and a
	jr z, .enemy_only

	; Mark the need to run Spikes+Abilities for players using Switch/Predict
	pop de
	set 0, e
	push de

	ld a, [wEnemySwitchTarget]
	and a
	jr z, .player_only

	call SetFastestTurn
.got_first_switchin
	farcall SendInUserPkmn
	call SwitchTurn
	farcall SendInUserPkmn
	jr .finish_sendin
.player_only
	call SetPlayerTurn
	farcall SendInUserPkmn
	jr .finish_sendin
.enemy_only
	call SetEnemyTurn
	farcall SendInUserPkmn

.finish_sendin
	pop de

	; Run Spikes and entry abilities depending on which mons are alive
	ld a, e
	cp 3
	jr nz, .not_both2

	farcall SpikesDamageBoth
	farcall RunBothEntryAbilities
	jmp .endturn_loop
.not_both2
	call SetEnemyTurn
	dec e
	call z, SetPlayerTurn
	farcall SpikesDamage
	farcall RunEntryAbilities
	jmp .endturn_loop

HandleEndturnBlockA:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	; sea of fire
	; Grassy Terrain recovery
	call HasUserFainted
	ret z
	farcall EndturnAbilitiesA
	jmp HandleLeftovers
	; healer

HandleEndturnBlockB:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	; uproar
	farcall EndturnAbilitiesB ; and pickup/harvest (no need to move below orbs)
	call SwitchTurn
	call HandleStatusOrbs
	jmp SwitchTurn

HandleWeather:
	ld a, [wBattleWeather]
	and a ; cp WEATHER_NONE
	ret z

	; Freeze the timer at 255 for permaweather (overworld weather)
	ld hl, wWeatherCount
	inc [hl]
	jr z, .infinite_weather
	dec [hl]
.infinite_weather
	dec [hl]
	jr nz, .ongoing

	ld hl, WeatherEndedMessages
	ld a, [wBattleWeather]
	dec a
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call StdBattleTextbox
	xor a
	ld [wBattleWeather], a
	ret

.ongoing
	; the above needs actual [wBattleWeather] to be
	; able to time it out, but otherwise check
	; Cloud Nine
	call GetWeatherAfterCloudNine
	and a ; cp WEATHER_NONE
	ret z

	; sandstorm/hail damage, abilities like rain dish, etc.
	xor a
	ld [wAlreadySawWeather], a
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	farcall GetUserItemAfterUnnerve
	ld a, b
	cp HELD_SAFETY_GOGGLES
	jr z, .run_weather_abilities
	call GetWeatherAfterUserUmbrella
	cp WEATHER_HAIL
	call z, .HandleHail

	; Avoid chained weather damage. This can happen if the user faints from Hail
	; and has Neutralizing Gas, triggering foe's Sand Stream after faint.
	call HasUserFainted
	ret z
	call GetWeatherAfterUserUmbrella
	cp WEATHER_SANDSTORM
	call z, .HandleSandstorm
.run_weather_abilities
	farjp RunWeatherAbilities

.HandleSandstorm
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	bit SUBSTATUS_UNDERGROUND, a
	ret nz
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	ret z
	cp OVERCOAT
	ret z
	cp SAND_FORCE
	ret z
	cp SAND_RUSH
	ret z
	cp SAND_VEIL
	ret z

	call CheckIfUserIsGroundType
	ret z
	call CheckIfUserIsRockType
	ret z
	call CheckIfUserIsSteelType
	ret z

	ld a, [wAlreadySawWeather]
	and a
	jr nz, .saw_sandstorm
	ld de, ANIM_IN_SANDSTORM
	xor a
	ld [wNumHits], a
	inc a
	ld [wBattleAnimParam], a
	ld [wAlreadySawWeather], a
	farcall PlayBattleAnimDE
.saw_sandstorm

	ld hl, SandstormHitsText
	call StdBattleTextbox
	call GetSixteenthMaxHP
	farjp SubtractHPFromUser

.HandleHail
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	bit SUBSTATUS_UNDERGROUND, a
	ret nz
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	ret z
	cp OVERCOAT
	ret z
	cp SNOW_CLOAK
	ret z
	cp ICE_BODY
	ret z
if !DEF(FAITHFUL) ; Slush Rush is an exception in vanilla for some reason
	cp SLUSH_RUSH
	ret z
endc

	call CheckIfUserIsIceType
	ret z

	ld a, [wAlreadySawWeather]
	and a
	jr nz, .saw_hail
	ld de, ANIM_IN_HAIL
	xor a
	ld [wNumHits], a
	inc a
	ld [wBattleAnimParam], a
	ld [wAlreadySawWeather], a
	farcall PlayBattleAnimDE
.saw_hail

	ld hl, HailHitsText
	call StdBattleTextbox
	call GetSixteenthMaxHP
	farjp SubtractHPFromUser

WeatherEndedMessages:
	farbank BattleText
	fardw BattleText_TheRainStopped
	fardw BattleText_TheSunlightFaded
	fardw BattleText_TheSandstormSubsided
	fardw BattleText_TheHailStopped
	fardw BattleText_TheTwilightFaded

HandleAffectionSelfCure:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	farcall CheckAffection
	cp AFFECTION_LEVEL_2
	ret c

	; 20% to heal a status problem.
	ld a, 5
	call BattleRandomRange
	and a
	ret nz

	; Do we actually have a status problem to heal?
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld a, [hl]
	and a
	ret z

	ld [hl], 0
	ld hl, PlayerAffectionSelfCureText
	ld de, EnemyAffectionSelfCureText
	farcall AffectionText
	call UpdateBattleMonInParty
	jmp UpdateEnemyMonInParty

HandleFutureSight:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerFutureSightCount
	jr z, .got_future
	ld hl, wEnemyFutureSightCount
.got_future
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ld a, [hl]
	and $f
	ret nz

	push hl
	call HasOpponentFainted
	pop hl
	jr nz, .do_future_sight

	; Future Sight misses automatically
	xor a
	ld [hl], a
	farcall CheckUserIsMeteorShowerUser
	ld hl, BattleText_UsersFutureSightMissed
	jr nc, .missed_text
	ld hl, BattleText_UsersMeteorShowerMissed
.missed_text
	jmp StdBattleTextbox

.do_future_sight
	push hl
	farcall CheckUserIsMeteorShowerUser
	ld hl, BattleText_TargetWasHitByFutureSight
	jr nc, .hit_text
	ld hl, BattleText_TargetWasHitByMeteorShower
.hit_text
	call StdBattleTextbox

	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	push af
	ld [hl], FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	farcall UpdateMoveData

	xor a
	ld [wAttackMissed], a
	ld [wAlreadyDisobeyed], a
	ld a, EFFECTIVE
	ld [wTypeModifier], a
	farcall DoMove

	; Future moves shouldn't trigger ability ignorance, but just in case.
	farcall ResetAbilityIgnorance
	xor a
	ld [wCurDamage], a
	ld [wCurDamage + 1], a

	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	pop af
	ld [hl], a
	farcall UpdateMoveData
	pop hl
	ld [hl], 0
	call UpdateBattleMonInParty
	jmp UpdateEnemyMonInParty

HandleWish:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerWishCount
	ld de, wPlayerWishHP
	jr z, .got_wish
	ld hl, wEnemyWishCount
	ld de, wEnemyWishHP
.got_wish
	ld a, [hl]
	and WISH_TURNS
	ret z
	dec [hl]
	dec a
	ret nz
	call HasUserFainted
	ret z
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld b, a
	push bc
	ld hl, WishCameTrueText
	call StdBattleTextbox
	farcall CheckFullHP
	pop bc
	ret z
	push bc
	ld de, ANIM_WISH_HEAL
	farcall PlayBattleAnimDE
	pop bc
	farcall RestoreHP
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

HandleLeftovers:
	call HasUserFainted
	ret z
	farcall GetUserItemAfterUnnerve
	call GetCurItemName
	ld a, b
	cp HELD_LEFTOVERS
	jr z, .leftovers
	cp HELD_BLACK_SLUDGE
	ret nz
	call CheckIfUserIsPoisonType
	jr z, .leftovers

	; damage instead
	call GetEighthMaxHP
	farcall SubtractHPFromUser
	ld hl, BattleText_UserHurtByItem
	jr .print
.leftovers
	farcall CheckFullHP
	ret z
	call GetSixteenthMaxHP
	farcall RestoreHP
	ld hl, BattleText_UserRecoveredWithItem
.print
	jmp StdBattleTextbox

PreventEndturnDamage:
; returns z if residual damage at endturn is prevented
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	call nz, HasUserFainted
	ret

HandleLeechSeed:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVarAddr
	bit SUBSTATUS_LEECH_SEED, [hl]
	call nz, PreventEndturnDamage
	call nz, HasOpponentFainted
	ret z

	ld de, ANIM_SAP
	ld hl, LeechSeedSapsText
	; fallthrough

SapUser:
; Drains 1/8 of the user's max HP to heal the opponent, with animation de and text hl.
	push hl
	call SwitchTurn
	xor a
	ld [wNumHits], a
	ld a, BATTLE_VARS_SUBSTATUS3_OPP
	call GetBattleVar
	and 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND
	jr nz, .no_anim
	farcall PlayBattleAnimDE_OnlyIfVisible
.no_anim
	call SwitchTurn

	call GetEighthMaxHP
	push bc
	farcall SubtractHPFromUser
	pop bc
	pop hl
	push bc
	call StdBattleTextbox
	pop bc
	call SwitchTurn
	farcall GetHPAbsorption
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call GetOpponentIgnorableAbility
	cp LIQUID_OOZE
	jr z, .hurt
	farcall RestoreHP
	jr .done
.hurt
	farcall BeginAndShowOpponentAbility
	farcall SubtractHPFromUser
	ld hl, SuckedUpOozeText
	call StdBattleTextbox
	farcall EndAbility
.done
	jmp SwitchTurn

HandleSeance:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
; Like Curse, it's on the side: it ticks down no matter which Pokemon is out.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSeanceCount
	jr z, .got_side
	ld hl, wEnemySeanceCount
.got_side
	ld a, [hl]
	and SIDE_SEANCE
	ret z
	dec [hl]
	push af
	call PreventEndturnDamage
	call nz, HasOpponentFainted
	ld de, ANIM_SEANCE_DRAIN
	ld hl, SeanceDrainsText
	call nz, SapUser
	pop af
	dec a
	ret nz
	call GetTurnAndPlacePrefix
	ld hl, BattleText_SeanceEnded
	jmp StdBattleTextbox

HandlePoison:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and 1 << PSN
	ld hl, HurtByPoisonText
	ld de, ANIM_PSN
	jmp z, TakeFirstPoisonTick ; cured before it could hurt
	call GetTrueUserIgnorableAbility
	cp POISON_HEAL
	jr nz, DoPoisonBurnDamage

	; Toxic counter should still increase.
	call IncrementToxic
	call TakeFirstPoisonTick ; only damage is raised, not healing

	; check if we are at full HP
	farcall CheckFullHP
	ret z
	farcall BeginAndShowUserAbility
	ld hl, RegainedHealthText
	call DoPoisonBurnDamageAnim
	farcall RestoreHP
	farjp EndAbility

HandleBurn:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and 1 << BRN
	ld hl, HurtByBurnText
	ld de, ANIM_BRN
	ret z
	jr DoPoisonBurnDamage

HandleFreeze:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and 1 << FRZ
	ld hl, HurtByFreezeText
	ld de, ANIM_FRZ
	ret z
	; fallthrough
DoPoisonBurnDamage:
	push hl
	push de
	call PreventEndturnDamage
	pop de
	pop hl
	jr z, TakeFirstPoisonTick

	call DoPoisonBurnDamageAnim
	call TakeFirstPoisonTick
	jr nz, .not_first_tick
	call GetQuarterMaxHP
	jr .did_toxic

.not_first_tick
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and 1 << BRN | 1 << FRZ
	; Burn and Freeze do 1/16 damage
	call nz, GetSixteenthMaxHP

	call IncrementToxic
	jr z, .did_toxic

	; Toxic starts at 1/12 damage, and goes up by 1/12 each turn
	push hl
	call GetSixthMaxHP
	call HalveBC
	pop hl
	ld a, [hl]
	ld hl, 0
.add
	add hl, bc
	dec a
	jr nz, .add
	ld b, h
	ld c, l
.did_toxic
	farjp SubtractHPFromUser

SetOpponentFirstPoisonTick::
	ld c, FIRST_POISON_TICK
	jr SetOpponentToxicCount
ResetOpponentToxicCount::
	ld c, 0
SetOpponentToxicCount:
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyToxicCount
	jr z, .got_toxic_count
	ld hl, wPlayerToxicCount
.got_toxic_count
	ld [hl], c
	ret

TakeFirstPoisonTick:
; Returns z if the user was just poisoned by PoisonPowder, Poison Gas or Toxic
; Thread, whose first tick does 1/4 damage, and clears that state. Preserves bc and de.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerToxicCount
	jr z, .got_toxic_count
	ld hl, wEnemyToxicCount
.got_toxic_count
	ld a, [hl]
	inc a
	assert FIRST_POISON_TICK == $ff
	ret nz
	ld [hl], a
	ret

IncrementToxic:
; Returns nz if we are badly poisoned, and sets hl to the current toxic counter.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerToxicCount
	jr z, .got_toxic_count
	ld hl, wEnemyToxicCount
.got_toxic_count
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	bit TOX, a
	ret z

	; Cap toxic counter at 15. Do not return z.
	inc [hl]
	ld a, [hl]
	cp 16
	ret c
	dec [hl]
	ret

DoPoisonBurnDamageAnim:
	push de
	call StdBattleTextbox
	pop de
	xor a
	ld [wNumHits], a
	farcall PlayBattleAnimDE_OnlyIfVisible
	jmp GetEighthMaxHP

HandleCurse:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
; The curse is on the side, so the count ticks down even if the Pokemon that is
; out takes no damage from it.
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSideStatus
	jr z, .got_side
	ld hl, wEnemySideStatus
.got_side
	ld a, [hl]
	and SIDE_CURSE
	ret z
	dec [hl]
	dec a
	push af
	call PreventEndturnDamage
	call nz, .damage
	pop af
	ret nz
	call GetTurnAndPlacePrefix
	ld hl, BattleText_CurseEnded
	jmp StdBattleTextbox

.damage
	xor a
	ld [wNumHits], a
	ld de, ANIM_UNDER_CURSE
	farcall PlayBattleAnimDE_OnlyIfVisible
	call GetFifthMaxHP
	farcall SubtractHPFromUser
	ld hl, HurtByCurseText
	jmp StdBattleTextbox

GetFifthMaxHP:
; output: bc = max(1, max HP / 5), assuming HP < 1280
	call GetMaxHP
	ld h, b
	ld l, c
	ld de, -5
	lb bc, 0, -1
.divide
	inc c
	add hl, de
	jr c, .divide
	jmp FloorBC

HandleWrap:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call PreventEndturnDamage
	ret z

	ld hl, wPlayerWrapCount
	ld de, wPlayerTrappingMove
	ldh a, [hBattleTurn]
	and a
	jr z, .got_addrs
	ld hl, wEnemyWrapCount
	ld de, wEnemyTrappingMove

.got_addrs
	ld a, [hl]
	and a
	ret z

	push de
	ld a, [de]
	ld [wFXAnimIDLo], a
	dec [hl]
	ld a, [hl]
	and %111
	jr nz, .still_wrapped

	ld [hl], a
	ld hl, BattleText_UserWasReleasedFromStringBuffer1
	ld a, [de]
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .print_text
	; Shackle Shot stops hurting, but still holds the target
	ld hl, BattleText_ChainsStoppedHurtingUser
	jr .print_text

.still_wrapped
	push hl
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	and 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND
	jr nz, .skip_anim
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .skip_anim

	call SwitchTurn
	xor a
	ld [wNumHits], a
	ld [wFXAnimIDHi], a
	ld a, [wFXAnimIDLo]
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .play_anim
	; Shackle Shot: only the chains, not the whole move
	ld a, LOW(ANIM_SHACKLE_SHOT_HURT)
	ld [wFXAnimIDLo], a
	ld a, HIGH(ANIM_SHACKLE_SHOT_HURT)
	ld [wFXAnimIDHi], a
.play_anim
	farcall PlayBattleAnim
	call SwitchTurn

.skip_anim
	pop hl
	bit 3, [hl]
	jr z, .no_binding_band
	call GetSixthMaxHP
	jr .subtract_hp
.no_binding_band
	call GetEighthMaxHP
.subtract_hp
	farcall SubtractHPFromUser
	ld hl, BattleText_UsersHurtByStringBuffer1

.print_text
	pop de
	ld a, [de]
	ld [wNamedObjectIndex], a
	call GetMoveName
	; show the trapping move under the trapper's variant name (e.g. Fire Spin
	; is Infestation for InfestationUsers)
	push hl
	call SwitchTurn
	call GetMoveUserSpeciesForm
	ld de, wStringBuffer1
	farcall AdjustMoveNameForSpecies
	call SwitchTurn
	pop hl
	jmp StdBattleTextbox

HandleEncore:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerEncoreCount
	jr z, .got_encore_count
	ld hl, wEnemyEncoreCount
.got_encore_count
	; We don't want to delete the move index, which is used for Choice-locking
	ld a, [hl]
	and a
	ret z ; no move used yet, and no encore
	ld b, a

	push bc
	push hl
	call .do_encore
	pop hl
	pop bc
	ld a, [hl]
	and a
	ret nz ; encore not yet finished
	ld a, b
	and $f0
	ld [hl], a
	ret

.do_encore
	ld a, [hl]
	and $f
	ret z
	push hl
	ld a, [hl]
	swap a
	and $f
	dec a
	ld c, a
	ld b, 0
	ld hl, wBattleMonPP
	call GetUserMonAttr
	add hl, bc
	ld a, [hl]
	and $3f
	pop hl
	ld de, BattleText_UserEncoreEnded
	jr z, EndturnEncoreDisable_End
EndturnEncoreDisable:
	call TickFreshEncoreDisable
	ret c
	ld a, [hl]
	and $f
	ret z
	dec [hl]
	ld a, [hl]
	and $f
	ret nz
EndturnEncoreDisable_End:
	ld [hl], 0
	ld h, d
	ld l, e
	jmp StdBattleTextbox

TickDisableAndEncoreAfterMove:
; If Disable or Encore was inflicted before we moved this turn, this turn counts
; towards its duration.
	call HasUserFainted
	ret z
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerDisableCount
	ld de, wPlayerEncoreCount
	jr z, .got_count
	ld hl, wEnemyDisableCount
	ld de, wEnemyEncoreCount
.got_count
	call TickFreshEncoreDisable
	ld h, d
	ld l, e
	; fallthrough

TickFreshEncoreDisable:
; If the Disable/Encore count in [hl] is fresh, make it a regular turn count and
; return carry. Otherwise, leave it alone and return nc.
	ld a, [hl]
	and $f
	cp DISABLE_MAX_TURNS + 1
	ccf
	ret nc
	ld a, [hl]
	sub ENCORE_DISABLE_FRESH
	ld [hl], a
	scf
	ret

HandleDisable:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	ld de, DisabledNoMoreText

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerDisableCount
	jr z, EndturnEncoreDisable
	ld hl, wEnemyDisableCount
	jr EndturnEncoreDisable

HandleTaunt:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	ld de, BattleText_UserTauntEnded

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerTauntCount
	jr z, .got_count
	ld hl, wEnemyTauntCount
.got_count
	ld a, [hl]
	and TAUNT_COUNT_MASK
	ret z
	dec [hl]
	dec a
	ret nz
	ld h, d
	ld l, e
	jmp StdBattleTextbox

HandleThroatChop:
; Tick down both sides' turns without sound moves. It ends without a message.
	ld hl, wPlayerTauntCount
	call .do_it
	ld hl, wEnemyTauntCount
.do_it
	ld a, [hl]
	and THROAT_CHOP_COUNT_MASK
	ret z
	ld a, [hl]
	sub 1 << 4
	ld [hl], a
	ret

HandlePerishSong:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerPerishCount
	jr z, .got_count
	ld hl, wEnemyPerishCount

.got_count
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ld a, [hl]
	ld [wTextDecimalByte], a
	push af
	ld hl, PerishCountText
	call StdBattleTextbox
	pop af
	ret nz

	call GetMaxHP
	farjp SubtractHPFromUser

StartTailwind:
; Tailwind's move effect (see BattleCommand_tailwind)
	call GetTailwindCountAddr
	ld a, [hl]
	and SIDE_TAILWIND
	jr nz, .failed
	ld a, [hl]
	or TAILWIND_TURNS
	ld [hl], a
	farcall AnimateCurrentMove
	call GetTurnAndPlacePrefix
	ld hl, TailwindText
	call StdBattleTextbox
	farjp WindRiderTailwindAbility

.failed
	farjp AnimateAndPrintFailedMove

HandleTailwind:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	call GetTailwindCountAddr
	ld de, BattleText_TailwindEnded
	jmp DecrementLowNibble

GetTailwindCountAddr:
; hl = the turns of Tailwind and Wyvern Cry left on the user's side
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerTailwindCount
	ret z
	inc hl
	assert wPlayerTailwindCount + 1 == wEnemyTailwindCount
	ret

StartWyvernCry:
; Wyvern Cry's move effect (see BattleCommand_quiverdance). Raises the user's
; Attack, Sp.Atk and Speed, then takes away the Flying type's weaknesses on the
; user's side for WYVERN_CRY_TURNS turns. Using it again starts the count over.
	farcall AnimateCurrentMove
	; the move's animation has played: don't replay it for the stat raises
	ld a, 1
	ld [wAlreadyExecuted], a
	ld b, ATTACK
	farcall ForceRaiseStat
	ld b, SP_ATTACK
	farcall ForceRaiseStat
	ld b, SPEED
	farcall ForceRaiseStat
	call GetTailwindCountAddr
	ld a, [hl]
	and ~SIDE_WYVERN_CRY
	or WYVERN_CRY_TURNS << 4
	ld [hl], a
	call GetTurnAndPlacePrefix
	ld hl, WyvernCryText
	jmp StdBattleTextbox

HandleWyvernCry:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	call GetTailwindCountAddr
	ld de, BattleText_WyvernCryEnded
	jmp DecrementHighNibble

CheckFlyingWeaknessRemoved:
; Returns nz if e is the Flying type and Wyvern Cry is active on the side of the
; target of the current turn. Preserves bc, de and hl.
	ld a, e
	cp FLYING
	jr nz, .no
	push hl
	call SwitchTurn
	call GetTailwindCountAddr
	call SwitchTurn
	ld a, [hl]
	pop hl
	and SIDE_WYVERN_CRY
	ret

.no
	xor a
	ret

GetSideStatusAddr:
; hl = the user's side status
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerSideStatus
	ret z
	ld hl, wEnemySideStatus
	ret

StartMagnetRise:
; Magnet Rise's move effect (see BattleCommand_magnetrise). Holds everyone on
; the user's side above the ground for MAGNET_RISE_TURNS turns (see
; CheckAirborne).
	call GetSideStatusAddr
	ld a, [hl]
	and SIDE_MAGNET_RISE
	jr nz, .failed
	ld a, [hl]
	or MAGNET_RISE_TURNS << 4
	ld [hl], a
	farcall AnimateCurrentMove
	call GetTurnAndPlacePrefix
	ld hl, MagnetRiseText
	jmp StdBattleTextbox

.failed
	farjp AnimateAndPrintFailedMove

HandleMagnetRise:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetSideStatusAddr
	ld a, [hl]
	and SIDE_MAGNET_RISE
	ret z
	ld a, [hl]
	sub 1 << 4
	ld [hl], a
	and SIDE_MAGNET_RISE
	ret nz
	call GetTurnAndPlacePrefix
	ld hl, BattleText_MagnetRiseEnded
	jmp StdBattleTextbox

CheckMagnetRise:
; Returns a = ATKFAIL_IMMUNE if the user is held up by Magnet Rise on its side,
; or 0 if not. Clobbers hl.
	call GetSideStatusAddr
	ld a, [hl]
	and SIDE_MAGNET_RISE
	ret z
	ld a, ATKFAIL_IMMUNE
	ret

HandleTrickRoom:
	ld hl, wTrickRoom
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ret nz
	ld hl, TrickRoomEndedText
	jmp StdBattleTextbox

HandleLeppaBerry:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	farcall GetUserItemAfterUnnerve
	ld a, b
	cp HELD_RESTORE_PP
	ret nz
	farcall PreparePPRestore
	farcall GetZeroPPMove
	ret z
	push bc
	farcall ConsumeUserItem
	pop bc
	farjp LeppaRestorePP

HandleReflect:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerScreens
	jr z, .got_screens
	ld hl, wEnemyScreens
.got_screens
	ld de, BattleText_ReflectFaded
	jr DecrementLowNibble

HandleSpellWard:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerWards
	jr z, .got_wards
	ld hl, wEnemyWards
.got_wards
	ld de, BattleText_SpellWardFaded
	jr DecrementLowNibble

HandleSafeguard:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerGuards
	jr z, .got_guards
	ld hl, wEnemyGuards
.got_guards
	ld de, BattleText_SafeguardFaded

DecrementLowNibble:
; Decrements lower nibble in hl. If it reaches 0, print message in de.
	ld a, [hl]
	and $f
	ret z
	dec [hl]
	dec a
	ret nz
	jmp PrintTextAfterNibbleTick

HandleDragonCheer:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	farcall GetDragonCheerCountAddr
	ld a, [hl]
	and HAZARDS_DRAGON_CHEER
	ret z
	dec [hl]
	ld a, [hl]
	and HAZARDS_DRAGON_CHEER
	; no boost at the end of the turn Dragon Cheer was used
	cp DRAGON_CHEER_TURNS
	ret z
	push af
	call GetTurnAndPlacePrefix
	call HasUserFainted
	jr z, .boost_done
	ld hl, DragonCheerBoostText
	call StdBattleTextbox
	; don't replay the last move's animation for the stat raise
	ld a, 1
	ld [wAlreadyExecuted], a
	farcall DragonCheerRaiseRandomStat
	xor a
	ld [wAlreadyExecuted], a
.boost_done
	pop af
	and a
	ret nz
	call GetTurnAndPlacePrefix
	ld hl, BattleText_DragonCheerEnded
	jmp StdBattleTextbox

HandleLightScreen:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerScreens
	jr z, .got_screens
	ld hl, wEnemyScreens
.got_screens
	ld de, BattleText_LightScreenFell
	jr DecrementHighNibble

HandleAuroraVeil:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerWards
	jr z, .got_wards
	ld hl, wEnemyWards
.got_wards
	ld de, BattleText_AuroraVeilFaded
	jr DecrementHighNibble

HandleMist:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetTurnAndPlacePrefix
	ld hl, wPlayerGuards
	jr z, .got_guards
	ld hl, wEnemyGuards
.got_guards
	ld de, BattleText_MistFaded

DecrementHighNibble:
; Decrements higher nibble in hl. If it reaches 0, print message in de.
	ld a, [hl]
	sub $10
	ret c
	ld [hl], a
	sub $10
	ret nc
PrintTextAfterNibbleTick:
	ld h, d
	ld l, e
	jmp StdBattleTextbox

GetTurnAndPlacePrefix:
; Preserves a, returns zero flag for a
	ldh a, [hBattleTurn]
	and a
	push af
	ld de, .Your
	jr z, .got_prefix
	ld de, .Foe
.got_prefix
	ld hl, wStringBuffer1
	call CopyName2
	pop af
	ret
.Your:
	db "Your@"
.Foe:
	db "Foe@"

HandleHealingItems:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z
	farcall HandleHPHealingItem
	farcall UseHeldStatusHealingItem
	farcall HandleStatBoostBerry
	farcall CheckMirrorHerb ; for stat boost berry
	farjp UseConfusionHealingItem

HandleStatusOrbs:
	; Done for target to simplify checks so invert
	; turn
	call HasOpponentFainted
	ret z

	; bypass ineffectiveness checks to avoid residual results from last attack
	ld a, EFFECTIVE
	ld [wTypeModifier], a

	farcall GetOpponentItemAfterUnnerve
	ld a, b
	cp HELD_SELF_BRN
	ld b, 1 << BRN
	jr z, .burn
	cp HELD_SELF_PSN
	ld b, 1 << PSN | 1 << TOX
	ret nz
	push bc
	ld b, 2
	farcall CanPoisonTarget
	jr .do_status
.burn
	push bc
	ld b, 2
	farcall CanBurnTarget
.do_status
	pop bc
	ret nz
	; fallthrough
	farjp StatusTarget

HandleRoost:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call HasUserFainted
	ret z

	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVarAddr
	bit SUBSTATUS_ROOST, [hl]
	res SUBSTATUS_ROOST, [hl]
	ret z

	ldh a, [hBattleTurn]
	and a
	ld hl, wBattleMonType1
	jr z, .got_types
	ld hl, wEnemyMonType1
.got_types
	; Check which type is ???
	ld a, [hl]
	cp UNKNOWN_T
	jr z, .got_target
	inc hl
	ld a, [hl]
	cp UNKNOWN_T
	jr nz, .aerilate
.got_target
	ld [hl], FLYING
	ret
.aerilate
	; Set Flying types on both
	ld a, FLYING
	ld [hld], a
	ld [hl], a
	ret
