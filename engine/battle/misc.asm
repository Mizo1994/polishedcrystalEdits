_CheckContactMove::
; Check if user's move made contact. Returns nc if it is
	farcall GetUserItemAfterUnnerve
	ld a, b
	cp HELD_PROTECTIVE_PADS
	jmp z, .protective_pads
	cp HELD_PUNCHING_GLOVE
	jr nz, .not_punching_glove
	farcall IsPunchingMove
	ret z

.not_punching_glove
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	cp STRUGGLE
	ret nc
	cp ROCK_THROW_VINE_WHIP
	jr nz, .not_rock_throw
	; Vine Whip (Rock Throw's slot for VineWhipUsers) makes contact: check
	; it as Stomp, which is physical and not listed below
	farcall CheckUserIsVineWhipUser
	ld a, ROCK_THROW_VINE_WHIP
	jmp nc, .not_shadow_bone
	ld a, STOMP_DIRE_CLAW
	jp .not_shadow_bone
.not_rock_throw
	cp ICE_SHARD_BULLET_PUNCH
	jr nz, .not_ice_shard
	; Bullet Punch and Accelerock (Ice Shard's slot for BulletPunchUsers and
	; AccelerockUsers) make contact, Ice Shard doesn't: check them as Stomp,
	; which isn't listed below
	farcall CheckUserIsBulletPunchUser
	jr c, .ice_shard_contact
	farcall CheckUserIsAccelerockUser
.ice_shard_contact
	ld a, ICE_SHARD_BULLET_PUNCH
	jmp nc, .not_shadow_bone
	ld a, STOMP_DIRE_CLAW
	jmp .not_shadow_bone
.not_ice_shard
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .not_crabhammer
	; Shadow Bone, Shackle Shot, Triple Arrows, Aqua Cutter and Sappy Seed
	; (Crabhammer's slot for their users) don't make contact
	farcall CheckUserMoveIsPartnerMove
	ret c
	farcall CheckUserIsShadowBoneUser
	ret c
	farcall CheckUserIsShackleShotUser
	ret c
	farcall CheckUserIsTripleArrowsUser
	ret c
	farcall CheckUserIsAquaCutterUser
	ret c
	ld a, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jmp .not_shadow_bone
.not_crabhammer
	cp PETAL_DANCE_AEROBLAST
	jr nz, .not_petal_dance
	; Petal Dance makes contact, Aeroblast and Heat Wave (its slot for
	; AeroblastUsers and HeatWaveUsers) don't
	farcall CheckUserIsAeroblastUser
	ret c
	farcall CheckUserIsHeatWaveUser
	ret c
	ld a, PETAL_DANCE_AEROBLAST
	jmp .not_shadow_bone
.not_petal_dance
	cp POWER_WHIP_WOOD_HAMMER
	jr nz, .not_power_whip
	; Sacred Fire (Power Whip's slot for SacredFireUsers) doesn't make contact
	farcall CheckUserIsSacredFireUser
	ret c
	ld a, POWER_WHIP_WOOD_HAMMER
	jmp .not_shadow_bone
.not_power_whip
	cp AQUA_TAIL
	jr nz, .not_aqua_tail
	; Mountain Gale (Aqua Tail's slot for MountainGaleUsers) doesn't make contact
	farcall CheckUserIsMountainGaleUser
	ret c
	ld a, AQUA_TAIL
	jmp .not_shadow_bone
.not_aqua_tail
	cp SEISMIC_TOSS_NIGHT_SHADE
	jr nz, .not_seismic_toss
	; Night Shade (Seismic Toss's slot for NightShadeUsers) doesn't make contact
	farcall CheckUserIsNightShadeUser
	ret c
	ld a, SEISMIC_TOSS_NIGHT_SHADE
	jmp .not_shadow_bone
.not_seismic_toss
	cp FEINT_ATTACK
	jr nz, .not_feint_attack
	; Flower Trick (Feint Attack's slot for FlowerTrickUsers) doesn't make contact
	farcall CheckUserIsFlowerTrickUser
	ret c
	ld a, FEINT_ATTACK
	jmp .not_shadow_bone
.not_feint_attack
	cp HEAD_SMASH
	jr nz, .not_head_smash
	; Chloroblast (Head Smash's slot for ChloroblastUsers) doesn't make contact
	farcall CheckUserIsChloroblastUser
	ret c
	ld a, HEAD_SMASH
	jmp .not_shadow_bone
.not_head_smash
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	jr nz, .not_leech_life
	; Drum Beating (Leech Life's slot for DrumBeatingUsers) doesn't make contact
	farcall CheckUserIsDrumBeatingUser
	ret c
	ld a, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	jmp .not_shadow_bone
.not_leech_life
	cp DRAINING_KISS
	jr nz, .not_draining_kiss
	; Storm Front (Draining Kiss's slot for StormFrontUsers) doesn't make contact
	farcall CheckUserIsStormFrontUser
	ret c
	ld a, DRAINING_KISS
	jmp .not_shadow_bone
.not_draining_kiss
	cp MYSTIC_FIRE
	jr nz, .not_mystic_fire
	; Spirit Break (Mystic Fire's slot for SpiritBreakUsers) makes contact
	farcall CheckUserIsSpiritBreakUser
	ccf
	ret nc
	ld a, MYSTIC_FIRE
	jr .not_shadow_bone
.not_mystic_fire
	cp MEGA_DRAIN
	jr nz, .not_mega_drain
	; Astonish (Mega Drain's slot for AstonishUsers) makes contact
	farcall CheckUserIsAstonishUser
	ccf
	ret nc
	ld a, MEGA_DRAIN
	jr .not_shadow_bone
.not_mega_drain
	cp PSYCHO_CUT
	jr nz, .not_psycho_cut
	; Psychic Fangs (Psycho Cut's slot for PsychicFangsUsers) makes contact
	farcall CheckUserIsPsychicFangsUser
	ccf
	ret nc
	ld a, PSYCHO_CUT
	jr .not_shadow_bone
.not_psycho_cut
	cp STRANGE_STEAM
	jr nz, .not_strange_steam
	; Shell Side Arm (Strange Steam's slot for ShellSideArmUsers) makes contact
	; when it's physical. Strange Steam and Freezing Glare are always special
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVar
	assert PHYSICAL == 0 && SPECIAL == 1
	cp SPECIAL
	ccf
	ret
.not_strange_steam
	cp OCTAZOOKA_MIRROR_SHOT
	jr nz, .not_octazooka
	; Throat Chop (Octazooka's slot for ThroatChopUsers) makes contact
	farcall CheckUserIsThroatChopUser
	ccf
	ret nc
	ld a, OCTAZOOKA_MIRROR_SHOT
	jr .not_shadow_bone
.not_octazooka
	cp ICICLE_CRASH
	jr nz, .not_icicle_crash
	; Blaze Kick (Icicle Crash's slot for BlazeKickUsers) makes contact
	farcall CheckUserIsBlazeKickUser
	ccf
	ret nc
	ld a, ICICLE_CRASH
	jr .not_shadow_bone
.not_icicle_crash
	cp FIRE_SPIN_INFESTATION
	jr nz, .not_fire_spin
	; Infestation (Fire Spin's slot for InfestationUsers) makes contact
	farcall CheckUserIsInfestationUser
	ccf
	ret nc
	ld a, FIRE_SPIN_INFESTATION
	jr .not_shadow_bone
.not_fire_spin
	cp DOUBLE_SLAP_PIN_MISSILE
	jr nz, .not_double_slap
	; Pin Missile (Double Slap's slot for PinMissileUsers) doesn't make contact
	farcall CheckUserIsPinMissileUser
	ret c
	ld a, DOUBLE_SLAP_PIN_MISSILE
	jr .not_shadow_bone
.not_double_slap
	cp COUNTER
	jr nz, .not_counter
	; Shell Trap (Counter's slot for ShellTrapUsers) doesn't make contact
	farcall CheckUserIsShellTrapUser
	ret c
	ld a, COUNTER
	jr .not_shadow_bone
.not_counter
	cp FLAME_CHARGE_ESPER_WING
	jr nz, .not_shadow_bone
	; Esper Wing (Flame Charge's slot for EsperWingUsers) doesn't make contact
	push af
	farcall CheckUserIsEsperWingUser
	pop bc
	ret c
	ld a, b
.not_shadow_bone
	push af
	ld hl, AbnormalContactMoves
	call IsInByteArray
	ld b, PHYSICAL
	jr nc, .not_abnormal
	assert PHYSICAL + 1 == SPECIAL
	inc b
.not_abnormal
	pop af
	ld hl, Moves + MOVE_CATEGORY
	call GetMoveProperty ; checks category properly even if PSS is off
	cp b
	ret z
	and a
.protective_pads
	ccf
	ret

INCLUDE "data/moves/abnormal_contact_moves.asm"

DisappearUser::
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call GetEnemyFrontpicCoords
	jr .okay
.player
	call GetPlayerBackpicCoords
.okay
	call ClearBox
	jr FinishAppearDisappearUser

_AppearUserRaiseSub:
	farcall BattleCommand_raisesubnoanim
	jr AppearUser

_AppearUserLowerSub:
	farcall BattleCommand_lowersubnoanim

AppearUser:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call GetEnemyFrontpicCoords
	xor a
	jr .okay
.player
	call GetPlayerBackpicCoords
	ld a, $31
.okay
	ldh [hGraphicStartTile], a
	farcall PlaceGraphic
FinishAppearDisappearUser:
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

GetEnemyFrontpicCoords:
	hlcoord 12, 0
	lb bc, 7, 7
	ret

GetPlayerBackpicCoords:
	hlcoord 2, 6
	lb bc, 6, 6
	ret

DoWeatherModifiers:
; checks attacking move type in b with current weather for a x1.5 boost or x0.5 penalty to
; apply for wTypeMatchup for later damage calc adjustment (alongside STAB and type matchup)
; Twilight's boost is only x1.25. Its effect on Fairy moves is an immunity instead (see
; CheckTwilightBlocksMove).
	call GetWeatherAfterCloudNine
	cp WEATHER_TWILIGHT
	jr nz, .not_twilight
	ld a, b
	cp DRAGON
	jr z, .twilight_boost
	cp DARK
	jr z, .twilight_boost
.not_twilight
	call GetSolarizedWeather
	call nz, GetWeatherAfterOpponentUmbrella
	cp WEATHER_SUN
	jr z, .sun
	cp WEATHER_RAIN
	jr z, .rain
	ret
.sun
	lb de, FIRE, WATER
	jr .check_movetype
.rain
	lb de, WATER, FIRE
.check_movetype
	ld a, b ; move type
	cp e
	jr z, .reduce
	cp d
	ret nz
.boost
	ld a, [wTypeMatchup]
	ld b, a
	srl b
	add b
	ld [wTypeMatchup], a
	ret
.reduce
	ld a, [wTypeMatchup]
	srl a
	ld [wTypeMatchup], a
	ret
.twilight_boost
	ld a, [wTypeMatchup]
	ld b, a
	srl b
	srl b
	add b
	ld [wTypeMatchup], a
	ret
