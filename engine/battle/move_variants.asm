; Pokemon-specific variants of shared move slots (names, types, accuracy,
; animations, sound-move status). Lives in its own bank to keep "Effect
; Commands" small; the lists are read here via CheckSpeciesInList.

INCLUDE "data/moves/powder_moves.asm"
INCLUDE "data/pokemon/fury_attack_users.asm"
INCLUDE "data/pokemon/comet_punch_users.asm"
INCLUDE "data/pokemon/elem_fang_users.asm"
INCLUDE "data/pokemon/scratch_users.asm"
INCLUDE "data/pokemon/pound_users.asm"
INCLUDE "data/pokemon/metronome_forms.asm"
INCLUDE "data/pokemon/barrier_forms.asm"
INCLUDE "data/pokemon/sing_forms.asm"
INCLUDE "data/pokemon/confuse_forms.asm"
INCLUDE "data/pokemon/withdraw_harden_users.asm"
INCLUDE "data/pokemon/work_up_users.asm"
INCLUDE "data/pokemon/stone_axe_users.asm"
INCLUDE "data/pokemon/gravel_storm_users.asm"
INCLUDE "data/pokemon/mountain_gale_users.asm"
INCLUDE "data/pokemon/string_shot_users.asm"
INCLUDE "data/pokemon/toxic_thread_users.asm"
INCLUDE "data/pokemon/spider_web_users.asm"
INCLUDE "data/pokemon/draco_meteor_users.asm"
INCLUDE "data/pokemon/leaf_storm_users.asm"
INCLUDE "data/pokemon/glare_users.asm"
INCLUDE "data/pokemon/spore_users.asm"
INCLUDE "data/pokemon/grasswhistle_users.asm"
INCLUDE "data/pokemon/flash_users.asm"
INCLUDE "data/pokemon/night_shade_users.asm"
INCLUDE "data/pokemon/rock_polish_users.asm"
INCLUDE "data/pokemon/meteor_shower_users.asm"
INCLUDE "data/pokemon/boomburst_users.asm"
INCLUDE "data/pokemon/phantom_force_users.asm"
INCLUDE "data/pokemon/dive_users.asm"
INCLUDE "data/pokemon/horn_leech_users.asm"
INCLUDE "data/pokemon/mirror_shot_users.asm"
INCLUDE "data/pokemon/fresh_snack_users.asm"
INCLUDE "data/pokemon/dragon_darts_users.asm"
INCLUDE "data/pokemon/pollen_puff_users.asm"
INCLUDE "data/pokemon/psyshield_bash_users.asm"
INCLUDE "data/pokemon/esper_wing_users.asm"
INCLUDE "data/pokemon/leaf_blade_users.asm"
INCLUDE "data/pokemon/dragon_hammer_users.asm"
INCLUDE "data/pokemon/shadow_bone_users.asm"
INCLUDE "data/pokemon/shackle_shot_users.asm"
INCLUDE "data/pokemon/aqua_cutter_users.asm"
INCLUDE "data/pokemon/triple_arrows_users.asm"
INCLUDE "data/pokemon/high_horsepower_users.asm"
INCLUDE "data/pokemon/armor_cannon_users.asm"
INCLUDE "data/pokemon/bitter_blade_users.asm"
INCLUDE "data/pokemon/wood_hammer_users.asm"
INCLUDE "data/pokemon/megahorn_users.asm"
INCLUDE "data/pokemon/healing_light_users.asm"
INCLUDE "data/pokemon/bitter_malice_users.asm"
INCLUDE "data/pokemon/infestation_users.asm"
INCLUDE "data/pokemon/vine_whip_users.asm"
INCLUDE "data/pokemon/wave_crash_users.asm"
INCLUDE "data/pokemon/volt_tackle_users.asm"
INCLUDE "data/pokemon/meteor_assault_users.asm"
INCLUDE "data/pokemon/rock_wrecker_users.asm"
INCLUDE "data/pokemon/bullet_punch_users.asm"
INCLUDE "data/pokemon/accelerock_users.asm"
INCLUDE "data/pokemon/mach_punch_users.asm"
INCLUDE "data/pokemon/hyper_fang_users.asm"
INCLUDE "data/pokemon/metal_sound_users.asm"
INCLUDE "data/pokemon/victory_dance_users.asm"
INCLUDE "data/pokemon/no_retreat_users.asm"
INCLUDE "data/pokemon/wyvern_cry_users.asm"
INCLUDE "data/pokemon/dragon_cheer_users.asm"
INCLUDE "data/pokemon/shift_gear_users.asm"
INCLUDE "data/pokemon/clangorous_soul_users.asm" ; and Clanging Scales
INCLUDE "data/pokemon/meteor_mash_users.asm"
INCLUDE "data/pokemon/raging_bull_users.asm"
INCLUDE "data/pokemon/plasma_fists_users.asm"
INCLUDE "data/pokemon/throat_chop_users.asm"
INCLUDE "data/pokemon/lumina_crash_users.asm"
INCLUDE "data/pokemon/overdrive_users.asm"
INCLUDE "data/pokemon/torch_song_users.asm"
INCLUDE "data/pokemon/chilling_water_users.asm"
INCLUDE "data/pokemon/twin_beam_users.asm"
INCLUDE "data/pokemon/poison_gas_users.asm"
INCLUDE "data/pokemon/silver_wind_users.asm"
INCLUDE "data/pokemon/ominous_wind_users.asm"
INCLUDE "data/pokemon/dire_claw_users.asm"
INCLUDE "data/pokemon/parabolic_charge_users.asm"
INCLUDE "data/pokemon/light_of_ruin_users.asm"
INCLUDE "data/pokemon/sacred_fire_users.asm"
INCLUDE "data/pokemon/aeroblast_users.asm"
INCLUDE "data/pokemon/spellbind_users.asm"
INCLUDE "data/pokemon/scorching_sands_users.asm"
INCLUDE "data/pokemon/spirit_break_users.asm"
INCLUDE "data/pokemon/fiery_wrath_users.asm"
INCLUDE "data/pokemon/covet_users.asm"
INCLUDE "data/pokemon/night_daze_users.asm"
INCLUDE "data/pokemon/freezing_glare_users.asm"
INCLUDE "data/pokemon/shell_side_arm_users.asm"
INCLUDE "data/pokemon/thunder_kick_users.asm"
INCLUDE "data/pokemon/trop_kick_users.asm"
INCLUDE "data/pokemon/blaze_kick_users.asm"
INCLUDE "data/pokemon/powder_snow_users.asm"
INCLUDE "data/pokemon/trailblaze_users.asm"
INCLUDE "data/pokemon/partner_move_users.asm"
INCLUDE "data/pokemon/parting_shot_users.asm"
INCLUDE "data/pokemon/coaching_users.asm"
INCLUDE "data/pokemon/chilly_reception_users.asm"
INCLUDE "data/pokemon/fairy_dust_users.asm"
INCLUDE "data/pokemon/powder_dust_users.asm"
INCLUDE "data/pokemon/defog_users.asm"
INCLUDE "data/pokemon/stun_spore_users.asm"
INCLUDE "data/pokemon/pin_missile_users.asm"
INCLUDE "data/pokemon/grudge_users.asm"
INCLUDE "data/pokemon/seance_users.asm"
INCLUDE "data/pokemon/mycelium_trap_users.asm"
INCLUDE "data/pokemon/flip_turn_users.asm"
INCLUDE "data/pokemon/pluck_users.asm"
INCLUDE "data/pokemon/first_impression_users.asm"
INCLUDE "data/pokemon/body_press_users.asm"
INCLUDE "data/pokemon/strength_sap_users.asm"
INCLUDE "data/pokemon/eerie_impulse_users.asm"
INCLUDE "data/pokemon/tail_glow_users.asm"
INCLUDE "data/pokemon/heat_wave_users.asm"
INCLUDE "data/pokemon/focus_punch_users.asm"
INCLUDE "data/pokemon/aurora_veil_users.asm"
INCLUDE "data/pokemon/coil_users.asm"
INCLUDE "data/pokemon/noble_roar_users.asm"
INCLUDE "data/pokemon/feather_dance_users.asm"
INCLUDE "data/pokemon/magnet_rise_users.asm"
INCLUDE "data/pokemon/electroweb_users.asm"
INCLUDE "data/pokemon/aromatherapy_users.asm"
INCLUDE "data/pokemon/magus_robe_users.asm"
INCLUDE "data/pokemon/flower_trick_users.asm"
INCLUDE "data/pokemon/kowtow_cleave_users.asm"
INCLUDE "data/pokemon/darkest_lariat_users.asm"
INCLUDE "data/pokemon/viking_cleave_users.asm"
INCLUDE "data/pokemon/sacred_sword_users.asm"
INCLUDE "data/pokemon/rage_fist_users.asm"
INCLUDE "data/pokemon/revelation_dance_users.asm"
INCLUDE "data/pokemon/sparkling_aria_users.asm"
INCLUDE "data/pokemon/drum_beating_users.asm"
INCLUDE "data/pokemon/water_shuriken_users.asm"
INCLUDE "data/pokemon/air_cutter_users.asm"
INCLUDE "data/pokemon/eerie_spell_users.asm"
INCLUDE "data/pokemon/power_trick_users.asm"
INCLUDE "data/pokemon/boil_users.asm"
INCLUDE "data/pokemon/freeze_dry_users.asm"
INCLUDE "data/pokemon/steel_eater_users.asm"
INCLUDE "data/pokemon/crystal_bolt_users.asm"
INCLUDE "data/pokemon/storm_front_users.asm"
INCLUDE "data/pokemon/dragon_tail_users.asm"
INCLUDE "data/pokemon/supercell_slam_users.asm"
INCLUDE "data/pokemon/dragon_rush_users.asm"
INCLUDE "data/pokemon/laughing_gas_users.asm"
INCLUDE "data/pokemon/terrain_pulse_users.asm"
INCLUDE "data/pokemon/twilight_night_users.asm"
INCLUDE "data/pokemon/blood_moon_users.asm"
INCLUDE "data/pokemon/hydra_blast_users.asm"
INCLUDE "data/pokemon/sonic_boom_users.asm"
INCLUDE "data/pokemon/psywave_users.asm"
INCLUDE "data/pokemon/psychic_fangs_users.asm"
INCLUDE "data/pokemon/cross_poison_users.asm"
INCLUDE "data/pokemon/glaive_rush_users.asm"
INCLUDE "data/pokemon/superpower_users.asm"
INCLUDE "data/pokemon/astonish_users.asm"
INCLUDE "data/pokemon/branch_poke_users.asm"
INCLUDE "data/pokemon/triple_kick_users.asm"
INCLUDE "data/pokemon/chloroblast_users.asm"
INCLUDE "data/pokemon/headlong_rush_users.asm"
INCLUDE "data/pokemon/solar_blade_users.asm"
INCLUDE "data/pokemon/barb_barrage_users.asm"
INCLUDE "data/pokemon/mortal_spin_users.asm"
INCLUDE "data/pokemon/hyper_drill_users.asm"
INCLUDE "data/pokemon/grav_apple_users.asm"
INCLUDE "data/pokemon/apple_acid_users.asm"
INCLUDE "data/pokemon/poison_tail_users.asm"
INCLUDE "data/pokemon/bullet_seed_users.asm"
INCLUDE "data/pokemon/scale_shot_users.asm"
INCLUDE "data/pokemon/baneful_bunker_users.asm"
INCLUDE "data/pokemon/shell_trap_users.asm"

MilkDrinkUsers:
	dp MILTANK
	dp SKIDDO
	dp GOGOAT
	dw 0

CheckSpeciesInList::
; input: hl = species list, c = species, b = form
; output: carry if found (see GetSpeciesAndFormIndexFromHL)
	jmp GetSpeciesAndFormIndexFromHL

CheckCurPartyMonIsFlashUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in FlashUsers
	ld hl, FlashUsers
	jmp CheckCurPartyMonInList

CheckCurPartyMonIsFreshSnackUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in FreshSnackUsers
	ld hl, FreshSnackUsers
	; fallthrough
CheckCurPartyMonInList:
; input: wCurPartyMon = party index, hl = species list
; output: carry if that Pokemon is in the list
	push hl
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1IsEgg
	call GetPartyLocation
	ld a, [hl]
	and SPECIESFORM_MASK
	ld d, a
	ld bc, MON_SPECIES - MON_FORM
	add hl, bc
	ld c, [hl]
	ld b, d
	pop hl
	jmp CheckSpeciesInList

CheckCurPartyMonIsPhantomForceUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in PhantomForceUsers
	ld hl, PhantomForceUsers
	jmp CheckCurPartyMonInList

CheckCurPartyMonIsPartingShotUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in PartingShotUsers
	ld hl, PartingShotUsers
	jmp CheckCurPartyMonInList

CheckCurPartyMonIsCoachingUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in CoachingUsers
	ld hl, CoachingUsers
	jr CheckCurPartyMonInList

CheckCurPartyMonIsChillyReceptionUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in ChillyReceptionUsers
	ld hl, ChillyReceptionUsers
	jr CheckCurPartyMonInList

CheckCurPartyMonIsFairyDustUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in FairyDustUsers
	ld hl, FairyDustUsers
	jr CheckCurPartyMonInList

CheckCurPartyMonIsDiveUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in DiveUsers
	ld hl, DiveUsers
	jmp CheckCurPartyMonInList

CheckOpponentIsDiveUser::
; Carry if the opponent of the current turn is a Dive user.
; Preserves bc, de and hl.
	push hl
	ld hl, DiveUsers
	jr _CheckOpponentInList

CheckUserIsDiveUser::
; Carry if the Pokemon using the current move is a Dive user.
; Preserves bc, de and hl.
	push hl
	ld hl, DiveUsers
	jmp _CheckMoveUserInList

CheckOpponentIsPhantomForceUser::
; Carry if the opponent of the current turn is a Phantom Force user (it is
; the one that vanished). Preserves bc, de and hl.
	push hl
	ld hl, PhantomForceUsers
	; fallthrough

_CheckOpponentInList:
; Carry if the opponent of the current turn is in the list at hl. Preserves bc and
; de, and pops hl.
	push de
	push bc
	push hl
	ld hl, wBattleMonSpecies
	call GetOpponentMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	pop hl
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsPhantomForceUser::
; Carry if the Pokemon using the current move is a Phantom Force user.
; Preserves bc, de and hl.
	push hl
	ld hl, PhantomForceUsers
	jmp _CheckMoveUserInList

CheckUserIsShadowBoneUser::
; Carry if the Pokemon using the current move is a Shadow Bone user.
; Preserves bc, de and hl.
	push hl
	ld hl, ShadowBoneUsers
	jmp _CheckMoveUserInList

CheckUserIsShackleShotUser::
; Carry if the Pokemon using the current move is a Shackle Shot user.
; Preserves bc, de and hl.
	push hl
	ld hl, ShackleShotUsers
	jmp _CheckMoveUserInList

CheckUserIsTripleArrowsUser::
; Carry if the Pokemon using the current move is a Triple Arrows user.
; Preserves bc, de and hl.
	push hl
	ld hl, TripleArrowsUsers
	jmp _CheckMoveUserInList

CheckUserIsMeteorMashUser::
; Carry if the Pokemon using the current move is a Meteor Mash user.
; Preserves bc, de and hl.
	push hl
	ld hl, MeteorMashUsers
	jmp _CheckMoveUserInList

CheckUserIsRagingBullUser::
; Carry if the Pokemon using the current move is a Raging Bull user.
; Preserves bc, de and hl.
	push hl
	ld hl, RagingBullUsers
	jmp _CheckMoveUserInList

CheckUserIsHighHorsepowerUser::
; Carry if the Pokemon using the current move is a High Horsepower user.
; Preserves bc, de and hl.
	push hl
	ld hl, HighHorsepowerUsers
	jmp _CheckMoveUserInList

CheckUserIsSacredFireUser::
; Carry if the Pokemon using the current move is a Sacred Fire user.
; Preserves bc, de and hl.
	push hl
	ld hl, SacredFireUsers
	jmp _CheckMoveUserInList

CheckUserIsBlazeKickUser::
; Carry if the Pokemon using the current move is a Blaze Kick user.
; Preserves bc, de and hl.
	push hl
	ld hl, BlazeKickUsers
	jr _CheckMoveUserInList

CheckUserIsInfestationUser::
; Carry if the Pokemon using the current move is an Infestation user.
; Preserves bc, de and hl.
	push hl
	ld hl, InfestationUsers
	jr _CheckMoveUserInList

CheckUserIsSupercellSlamUser::
; Carry if the Pokemon using the current move is a Supercell Slam user.
; Preserves bc, de and hl.
	push hl
	ld hl, SupercellSlamUsers
	jr _CheckMoveUserInList

CheckUserIsDragonRushUser::
; Carry if the Pokemon using the current move is a Dragon Rush user.
; Preserves bc, de and hl.
	push hl
	ld hl, DragonRushUsers
	jr _CheckMoveUserInList

CheckUserIsTropKickUser::
; Carry if the Pokemon using the current move is a Trop Kick user.
; Preserves bc, de and hl.
	push hl
	ld hl, TropKickUsers
	jr _CheckMoveUserInList

CheckUserIsHeatWaveUser::
; Carry if the Pokemon using the current move is a Heat Wave user.
; Preserves bc, de and hl.
	push hl
	ld hl, HeatWaveUsers
	jr _CheckMoveUserInList

CheckUserIsFocusPunchUser::
; Carry if the Pokemon using the current move is a Focus Punch user.
; Preserves bc, de and hl.
	push hl
	ld hl, FocusPunchUsers
	jr _CheckMoveUserInList

CheckUserIsThroatChopUser::
; Carry if the Pokemon using the current move is a Throat Chop user.
; Preserves bc, de and hl.
	push hl
	ld hl, ThroatChopUsers
	jr _CheckMoveUserInList

CheckUserIsScaleShotUser::
; Carry if the Pokemon using the current move is a Scale Shot user.
; Preserves bc, de and hl.
	push hl
	ld hl, ScaleShotUsers
	jr _CheckMoveUserInList

CheckUserIsWaterShurikenUser::
; Carry if the Pokemon using the current move is a Water Shuriken user.
; Preserves bc, de and hl.
	push hl
	ld hl, WaterShurikenUsers
	jr _CheckMoveUserInList

CheckUserIsFreezeDryUser::
; Carry if the user's Flamethrower is Freeze-Dry (high critical hit ratio).
; Preserves bc, de and hl.
	push hl
	ld hl, FreezeDryUsers
	jr _CheckMoveUserInList

CheckUserIsStormFrontUser::
; Carry if the Pokemon using the current move is a Storm Front user.
; Preserves bc, de and hl.
	push hl
	ld hl, StormFrontUsers
	jr _CheckMoveUserInList

CheckUserIsAirCutterUser::
; Carry if the Pokemon using the current move is an Air Cutter user.
; Preserves bc, de and hl.
	push hl
	ld hl, AirCutterUsers
	jr _CheckMoveUserInList

CheckUserIsPoisonTailUser::
; Carry if the Pokemon using the current move is a Poison Tail user.
; Preserves bc, de and hl.
	push hl
	ld hl, PoisonTailUsers
	jr _CheckMoveUserInList

CheckUserIsSpiritBreakUser::
; Carry if the Pokemon using the current move is a Spirit Break user.
; Preserves bc, de and hl.
	push hl
	ld hl, SpiritBreakUsers
	; fallthrough

_CheckMoveUserInList:
; Carry if the Pokemon using the current move is in the list at hl. Preserves bc
; and de, and pops hl.
	push de
	push bc
	push hl
	call GetMoveUserSpeciesForm
	pop hl
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

GetUserMoveEffect::
; Effect of move a as used by the Pokemon whose turn it is, for Sleep Talk.
; Only variants with an effect in SleepTalkExcepts matter.
	cp SUPER_FANG
	jr z, .super_fang
	cp COUNTER
	jr z, .counter
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .base
	call CheckUserIsFocusPunchUser
	ld a, EFFECT_FOCUS_PUNCH
	ret c
	ld a, CEASELESS_EDGE_STONE_AXE
.base
	ld hl, Moves + MOVE_EFFECT
	jmp GetMoveProperty
.super_fang
	call CheckUserIsSolarBladeUser
	ld a, EFFECT_SOLAR_BEAM
	ret c
	ld a, SUPER_FANG
	jr .base
.counter
	call CheckUserIsShellTrapUser
	ld a, EFFECT_SHELL_TRAP
	ret c
	ld a, COUNTER
	jr .base

CheckUserIsAeroblastUser::
; Carry if the Pokemon using the current move is an Aeroblast user.
; Preserves bc, de and hl.
	push hl
	ld hl, AeroblastUsers
	jmp _CheckMoveUserInList

CheckUserIsBitterMaliceUser::
; Carry if the Pokemon using the current move is a Bitter Malice user.
; Preserves bc, de and hl.
	push hl
	ld hl, BitterMaliceUsers
	jmp _CheckMoveUserInList

CheckUserIsBulletPunchUser::
; Carry if the Pokemon using the current move is a BulletPunch user.
; Preserves bc, de and hl.
	push hl
	ld hl, BulletPunchUsers
	jmp _CheckMoveUserInList

CheckUserIsAccelerockUser::
; Carry if the Pokemon using the current move is an Accelerock user.
; Preserves bc, de and hl.
	push hl
	ld hl, AccelerockUsers
	jmp _CheckMoveUserInList

CheckUserIsMachPunchUser::
; Carry if the Pokemon using the current move is a MachPunch user.
; Preserves bc, de and hl.
	push hl
	ld hl, MachPunchUsers
	jmp _CheckMoveUserInList

CheckUserIsVineWhipUser::
; Carry if the Pokemon using the current move is a Vine Whip user.
; Preserves bc, de and hl.
	push hl
	ld hl, VineWhipUsers
	jmp _CheckMoveUserInList

CheckWaveCrashNoBurn::
; Carry if the current move is Flare Blitz's slot used as Wave Crash
; (no burn chance).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp FLARE_BLITZ_WAVE_CRASH
	jr nz, .no
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, WaveCrashUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret
.no
	and a
	ret

CheckUserIsVoltTackleUser::
; Carry if the Pokemon using the current move is a Volt Tackle user.
; Preserves bc, de and hl.
	push hl
	ld hl, VoltTackleUsers
	jmp _CheckMoveUserInList

CheckVoltTackleParalysis::
; Carry if the current move is Flare Blitz's slot used as Volt Tackle (its added
; effect paralyzes instead of burning).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp FLARE_BLITZ_WAVE_CRASH
	jr z, CheckUserIsVoltTackleUser
	and a
	ret

CheckBitterMaliceFreeze::
; Carry if the current move is Infernal Parade's slot used as Bitter Malice
; (its added effect freezes instead of burning).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp INFERNAL_PARADE_BITTER_MALICE
	jr z, CheckUserIsBitterMaliceUser
	and a
	ret

IsKickingMove::
; Carry if the current move is a kicking move: Double Kick (and Triple Kick), Low
; Kick, High Jump Kick, Stomp, and Trop Kick, Blaze Kick and Thunder Kick (Dizzy
; Punch's, Icicle Crash's and Play Rough's slots for their users). The other moves
; that share a kick's slot aren't kicks: Sizzly Slide (Low Kick), Dragon Tail and
; Supercell Slam (High Jump Kick), and Dire Claw (Stomp).
; Preserves bc, de and hl.
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	cp DOUBLE_KICK
	jr z, .yes
	cp DIZZY_PUNCH
	jmp z, CheckUserIsTropKickUser
	cp ICICLE_CRASH
	jmp z, CheckUserIsBlazeKickUser
	cp PLAY_ROUGH
	jr z, .thunder_kick
	cp STOMP_DIRE_CLAW
	jr z, .stomp
	cp LOW_KICK
	jr z, .low_kick
	cp HI_JUMP_KICK
	jr z, .hi_jump_kick
	and a
	ret

.yes
	scf
	ret

.thunder_kick
	push hl
	ld hl, ThunderKickUsers
	jmp _CheckMoveUserInList

.stomp
	call CheckUserIsDireClawUser
	ccf
	ret

.low_kick
	call CheckUserMoveIsPartnerMove ; Sizzly Slide
	ccf
	ret

.hi_jump_kick
	call CheckUserIsSupercellSlamUser
	ccf
	ret nc
	call CheckUserIsDragonTailUser
	ccf
	ret

CheckUserIsDragonTailUser:
; Carry if the Pokemon using the current move is a Dragon Tail user.
; Preserves bc, de and hl.
	push hl
	ld hl, DragonTailUsers
	jmp _CheckMoveUserInList

CheckUserIsDireClawUser::
; Carry if the Pokemon using the current move is a Dire Claw user.
; Preserves bc, de and hl.
	push hl
	ld hl, DireClawUsers
	jmp _CheckMoveUserInList

CheckDireClawSleep::
; Carry if the current move is Stomp's slot used as Dire Claw (its three-way
; status chance puts to sleep instead of burning).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp STOMP_DIRE_CLAW
	jr z, CheckUserIsDireClawUser
	and a
	ret

CheckUserIsPinMissileUser::
; Carry if the Pokemon using the current move is a Pin Missile user.
; Preserves bc, de and hl.
	push hl
	ld hl, PinMissileUsers
	jmp _CheckMoveUserInList

CheckUserIsDrumBeatingUser::
; Carry if the Pokemon using the current move is a Drum Beating user.
; Preserves bc, de and hl.
	push hl
	ld hl, DrumBeatingUsers
	jmp _CheckMoveUserInList

CheckUserIsAstonishUser::
; Carry if the Pokemon using the current move is an Astonish user.
; Preserves bc, de and hl.
	push hl
	ld hl, AstonishUsers
	jmp _CheckMoveUserInList

CheckUserIsChloroblastUser::
; Carry if the Pokemon using the current move is a Chloroblast user.
; Preserves bc, de and hl.
	push hl
	ld hl, ChloroblastUsers
	jmp _CheckMoveUserInList

CheckUserIsMountainGaleUser::
; Carry if the Pokemon using the current move is a Mountain Gale user.
; Preserves bc, de and hl.
	push hl
	ld hl, MountainGaleUsers
	jmp _CheckMoveUserInList

CheckUserIsSolarBladeUser::
; Carry if the Pokemon using the current move is a Solar Blade user.
; Preserves bc, de and hl.
	push hl
	ld hl, SolarBladeUsers
	jmp _CheckMoveUserInList

CheckUserIsCrossPoisonUser::
; Carry if the Pokemon using the current move is a Cross Poison user.
; Preserves bc, de and hl.
	push hl
	ld hl, CrossPoisonUsers
	jmp _CheckMoveUserInList

CheckUserIsShellTrapUser::
; Carry if the Pokemon using the current move is a Shell Trap user.
; Preserves bc, de and hl.
	push hl
	ld hl, ShellTrapUsers
	jmp _CheckMoveUserInList

CheckUserIsPsychicFangsUser::
; Carry if the Pokemon using the current move is a Psychic Fangs user.
; Preserves bc, de and hl.
	push hl
	ld hl, PsychicFangsUsers
	jmp _CheckMoveUserInList

CheckUserIsFlowerTrickUser::
; Carry if the Pokemon using the current move is a Flower Trick user.
; Preserves bc, de and hl.
	push hl
	ld hl, FlowerTrickUsers
	jmp _CheckMoveUserInList

AdjustLoadedMoveStruct::
; Apply AdjustBattleMoveType to a move struct that was just loaded with
; GetFixedMoveStruct for the Pokemon whose turn it is (AI scoring,
; Anticipation), so shared slots are judged as the variant it really uses.
; input: b = move. Preserves [wNamedObjectIndex].
	ld a, [wNamedObjectIndex]
	push af
	ld a, b
	ld [wNamedObjectIndex], a
	call GetMoveUserSpeciesForm
	call AdjustBattleMoveType
	pop af
	ld [wNamedObjectIndex], a
	ret

AdjustBattleMoveType:
; Some moves have a different type and accuracy depending on the Pokemon using
; them (see MoveStatVariants). Update the move struct being built.
; input: [wNamedObjectIndex] = move, c = species, b = form
	ld a, [wNamedObjectIndex]
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	call z, .LuminaCrash
	ld a, [wNamedObjectIndex]
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	call z, .RagingBull
	ld a, [wNamedObjectIndex]
	cp POISONPOWDER_POISON_GAS
	call z, .ToxicThread ; may change bc
	ld a, [wNamedObjectIndex]
	cp ROAR_SPELLBIND
	call z, .Spellbind ; may change bc
	ld a, [wNamedObjectIndex]
	cp TELEPORT
	call z, .GetCaster ; Parting Shot; may change bc
	ld a, [wNamedObjectIndex]
	cp TRICK
	call z, .GetCaster ; Strength Sap; may change bc
	ld a, [wNamedObjectIndex]
	cp CAPTIVATE
	call z, .GetCaster ; Eerie Impulse; may change bc
	ld a, [wNamedObjectIndex]
	cp GROWL
	call z, .GetCaster ; Noble Roar; may change bc
	ld a, [wNamedObjectIndex]
	cp CHARM
	call z, .GetCaster ; Feather Dance; may change bc
	ld a, [wNamedObjectIndex]
	cp THUNDER_WAVE_GLARE_STUN_SPORE
	call z, .GetCaster ; Stun Spore; may change bc
	ld a, [wNamedObjectIndex]
	cp SMOKESCREEN_FLASH
	call z, .GetCaster ; Flash; may change bc
	ld a, [wNamedObjectIndex]
	cp TAUNT
	call z, .GetCaster ; Powder Dust; may change bc
	ld a, [wNamedObjectIndex]
	cp STICKY_WEB
	call z, .GetCaster ; Mycelium Trap; may change bc
	ld a, [wNamedObjectIndex]
	call GetMoveVariantStats
	ret nc
	ld a, [wNamedObjectIndex]
	call .PartnerMove
	jp c, .set_type
	; run the handlers of the variant's slot, if it has any (see .VariantHandlers)
	ld hl, .VariantHandlers
.next_handler
	ld a, [wNamedObjectIndex]
	cp [hl]
	inc hl
	jr nz, .skip_handler
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNamedObjectIndex]
	call _hl_
	pop hl
.skip_handler
	inc hl
	inc hl
	ld a, [hl]
	and a
	jr nz, .next_handler
.set_type
	push de
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVarAddr
	pop de
	ld [hl], d
	ld a, e
	and a
	ret z
	push af
	ld a, BATTLE_VARS_MOVE_ACCURACY
	call GetBattleVarAddr
	pop af
	ld [hl], a
	ret

.VariantHandlers:
; move, routine that applies what else its variant changes. The routines
; preserve de.
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw .Overdrive
	db MUD_SLAP_TWIN_BEAM
	dw .TwinBeam
	db STOMP_DIRE_CLAW
	dw .DireClaw
	db ZAP_CANNON_LIGHT_OF_RUIN
	dw .LightOfRuin
	db PETAL_DANCE_AEROBLAST
	dw .Aeroblast
	db CEASELESS_EDGE_STONE_AXE
	dw .FocusPunch
	db FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	dw .Boomburst
	db POWER_WHIP_WOOD_HAMMER
	dw .SacredFire
	db SEISMIC_TOSS_NIGHT_SHADE
	dw .NightShade
	db MYSTIC_FIRE
	dw .MysticFire
	db POWER_GEM
	dw .FieryWrath
	db WING_ATTACK
	dw .Covet
	db PSYSHOCK
	dw .NightDaze
	db STRANGE_STEAM
	dw .FreezingGlare
	db PLAY_ROUGH
	dw .ThunderKick
	db DIZZY_PUNCH
	dw .TropKick
	db ICICLE_CRASH
	dw .BlazeKick
	db AQUA_TAIL
	dw .MountainGale
	db EMBER
	dw .PowderSnow
	db TELEPORT
	dw .PartingShot
	db TELEPORT
	dw .Coaching
	db TAUNT
	dw .PowderDust
	db MINIMIZE
	dw .Defog
	db SMOKESCREEN_FLASH
	dw .Flash
	db DOUBLE_SLAP_PIN_MISSILE
	dw .TailSlap
	db TRICK
	dw .StrengthSap
	db FAKE_OUT
	dw .FirstImpression
	db FOUL_PLAY
	dw .BodyPress
	db BUG_BITE
	dw .FlipTurn
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw .CottonGuard
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw .TailGlow
	db AMNESIA
	dw .SpellWard
	db ROOST
	dw .ArcaneBloom
	db FORESIGHT
	dw .AuroraVeil
	db BULK_UP
	dw .Coil
	db GROWL
	dw .NobleRoar
	db TAILWIND
	dw .MagnetRise
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw .PlasmaFists
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw .ShackleShot
	db FEINT_ATTACK
	dw .FlowerTrick
	db RAGE
	dw .KowtowCleave
	db OCTAZOOKA_MIRROR_SHOT
	dw .ThroatChop
	db BUG_BUZZ
	dw .SparklingAria
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw .DrumBeating
	db ICICLE_SPEAR
	dw .WaterShuriken
	db ACID
	dw .AirCutter
	db HYDRO_PUMP_ARMOR_CANNON
	dw .EerieSpell
	db BELLY_DRUM
	dw .PowerTrick
	db SHELL_SMASH
	dw .Grudge
	db DAZZLE
	dw .Seance
	db STICKY_WEB
	dw .MyceliumTrap
	db SUNNY_DAY
	dw .TwilightNight
	db MOONBLAST
	dw .Boil
	db FLAMETHROWER
	dw .FreezeDry
	db EXTRASENSORY
	dw .SteelEater
	db DREAM_EATER
	dw .CrystalBolt
	db DRAINING_KISS
	dw .StormFront
	db HI_JUMP_KICK
	dw .DragonTail
	db BUBBLE_BEAM
	dw .LaughingGas
	db WATER_PULSE
	dw .TerrainPulse
	db WILD_CHARGE
	dw .RageFist
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw .GigatonHammer
	db DRAGON_RAGE
	dw .FixedDamage
	db PSYCHO_CUT
	dw .PsychicFangs
	db CLOSE_COMBAT
	dw .GlaiveRush
	db SPARK
	dw .CrossPoison
	db EXTREMESPEED
	dw .Superpower
	db MEGA_DRAIN
	dw .Astonish
	db PECK
	dw .BranchPoke
	db DOUBLE_KICK
	dw .TripleKick
	db HEAD_SMASH
	dw .HeadlongRush
	db SUPER_FANG
	dw .SolarBlade
	db INFERNAL_PARADE_BITTER_MALICE
	dw .BarbBarrage
	db GIGA_IMPACT
	dw .HyperDrill
	db BONEMERANG_DRAGON_DARTS
	dw .GravApple
	db EARTH_POWER
	dw .AppleAcid
	db KARATE_CHOP
	dw .PoisonTail
	db MAGNITUDE
	dw .BulletSeed
	db RAZOR_LEAF
	dw .ScaleShot
	db VENOSHOCK
	dw .GravelStorm
	db WRAP
	dw .MortalSpin
	db COUNTER
	dw .ShellTrap
	db 0

.PartnerMove:
; Give a Let's Go partner move its own effect and chance. Returns carry if the
; move is one. Preserves de.
	push de
	call FindPartnerMove
	jr nc, .not_partner_move
	ld a, [hli]
	ld d, a
	ld e, [hl]
	push de
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	pop de
	ld [hl], d
	push de
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	pop de
	ld [hl], e
	scf
.not_partner_move
	pop de
	ret

.LuminaCrash:
; Fiery Dance's slot is Lumina Crash for LuminaCrashUsers: instead of a 50%
; chance to raise the user's Special Attack, a 30% chance to sharply lower the
; target's Special Defense. Preserves bc.
	push bc
	ld hl, LuminaCrashUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	ret nc
	push bc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_LUMINA_CRASH
	ld hl, wPlayerMoveStruct + MOVE_CHANCE
	ldh a, [hBattleTurn]
	and a
	jr z, .got_lumina_chance
	ld hl, wEnemyMoveStruct + MOVE_CHANCE
.got_lumina_chance
	ld [hl], 30
	pop bc
	ret

.Overdrive:
; Fiery Dance's slot used as Overdrive: a plain hit with no added effect. Lumina
; Crash users also get here and keep the effect set above. Torch Song (the
; Fire-type variant) keeps Fiery Dance's effect, but it always happens. Chilling
; Water (the Water-type variant) is weaker, but always lowers Attack, and may freeze.
; It's also super effective against Flying (see AdjustTypeMultiplier).
; Preserves de.
	ld a, d
	cp FIRE
	jr z, .TorchSong
	cp WATER
	jr z, .ChillingWater
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld a, [hl]
	cp EFFECT_LUMINA_CRASH
	ret z
	ld [hl], EFFECT_NORMAL_HIT
	push de
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	ld [hl], 0
	pop de
	ret

.ChillingWater:
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], CHILLING_WATER_POWER
	lb de, EFFECT_CHILLING_WATER, 100
	jp .SetEffect

.MountainGale:
; Aqua Tail's slot used as Mountain Gale: weaker, but makes the target flinch 30% of
; the time.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], MOUNTAIN_GALE_POWER
	lb de, EFFECT_FLINCH_HIT, 30
	jp .SetEffect

.TorchSong:
	push de
	lb de, EFFECT_SP_ATK_UP_HIT, 100
	jp .SetEffect

.RagingBull:
; Drill Peck's slot is Raging Bull for RagingBullUsers: its added effect is a
; 30% flinch chance (Drill Peck's 20% is Meteor Mash's Attack boost; see
; DrillPeckEffect). Preserves bc.
	push bc
	ld hl, RagingBullUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	ret nc
	ld hl, wPlayerMoveStruct + MOVE_CHANCE
	ldh a, [hBattleTurn]
	and a
	jr z, .got_raging_bull_chance
	ld hl, wEnemyMoveStruct + MOVE_CHANCE
.got_raging_bull_chance
	ld [hl], 30
	ret

.ToxicThread:
; PoisonPowder's slot is Toxic Thread for ToxicThreadUsers: it sharply lowers
; the target's Speed and also poisons it.
	call .GetCaster
	push bc
	ld hl, ToxicThreadUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	ret nc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_TOXIC_THREAD
	ret

.GetCaster:
; A move bounced back with Magic Bounce stays what its original user cast, so go
; by that Pokemon's species then.
; Returns the species and form that decide the variant in bc.
	push bc
	ld a, BATTLE_VARS_SUBSTATUS2
	call GetBattleVar
	bit SUBSTATUS_IN_ABILITY, a
	jr z, .got_caster
	call GetTrueUserIgnorableAbility
	cp MAGIC_BOUNCE
	jr nz, .got_caster
	pop bc
	call GetOpponentSpeciesForm
	push bc
.got_caster
	pop bc
	ret

.Spellbind:
; Roar's slot is Spellbind for SpellbindUsers: a random status problem and 1/3
; of the target's max HP.
; Returns the species and form that decide the variant in bc.
	call .GetCaster
	push bc
	ld hl, SpellbindUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	ret nc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_SPELLBIND
	ret

.GigatonHammer:
; Gigaton Hammer's slot used as Meteor Assault or Rock Wrecker: a bit weaker, with a
; recharge turn. Blood Moon (the Normal-type variant) and Hydra Blast (the
; Dragon-type variant) are weaker still, and special unless the physical/special
; split is off. Hydra Blast has a recharge turn too. Preserves de.
	ld a, d
	and a ; cp NORMAL
	jr z, .weaker_special
	cp DRAGON
	push de
	lb de, EFFECT_HYPER_BEAM, ROCK_WRECKER_POWER
	jp nz, .SetEffectAndPower
	pop de
	call .weaker_special
	push de
	lb de, EFFECT_HYPER_BEAM, 0
	jp .SetEffect

.weaker_special
	assert BLOOD_MOON_POWER == HYDRA_BLAST_POWER
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	pop de
	ld [hl], BLOOD_MOON_POWER
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	ret z
	; fallthrough
.NightShade:
; Seismic Toss's slot used as Night Shade is a special move (it was already
; shown as one), so abilities that react to physical hits ignore it. Damage
; is level-based either way. Preserves de.
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], SPECIAL
	ret

.MysticFire:
; Mystic Fire's slot used as Electroweb (the Electric-type variant): weaker, but
; lowers Speed. The other variant is Spirit Break. Preserves de.
	ld a, d
	cp ELECTRIC
	jr nz, .SpiritBreak
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], ELECTROWEB_POWER
	lb de, EFFECT_SPEED_DOWN_HIT, 100
	jp .SetEffect

.SpiritBreak:
; Mystic Fire's slot used as Spirit Break is a physical move. With the physical/
; special split off, its type decides: Fairy is special. Preserves de.
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	ret z
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], PHYSICAL
	ret

.FieryWrath:
; Power Gem's slot used as Fiery Wrath (the Dark-type variant): a 20% chance to
; make the target flinch. Revelation Dance, the other variant, has no added effect.
	ld a, d
	cp DARK
	ret nz
	push de
	lb de, EFFECT_FLINCH_HIT, 20
	jp .SetEffect

.Covet:
; Wing Attack's slot used as Covet: Thief's effect.
	push de
	lb de, EFFECT_THIEF, 100
	jp .SetEffect

.NightDaze:
; Psyshock's slot used as Night Daze: a bit stronger, and lowers accuracy 50% of the
; time. It can also start Twilight (see NightDazeTwilight).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], NIGHT_DAZE_POWER
	lb de, EFFECT_NIGHT_DAZE, NIGHT_DAZE_ACCURACY_CHANCE
	jp .SetEffect

.FreezingGlare:
; Strange Steam's slot used as Freezing Glare: freezes 30% of the time.
	ld a, d
	cp POISON
	jr z, .ShellSideArm
	push de
	lb de, EFFECT_FREEZE_HIT, 30
	jp .SetEffect

.ShellSideArm:
; Strange Steam's slot used as Shell Side Arm (the Poison-type variant): poisons 20%
; of the time, and is physical or special, whichever would do more damage.
	push de
	farcall SetShellSideArmCategory
	lb de, EFFECT_POISON_HIT, 20
	jmp .SetEffect

.ThunderKick:
; Play Rough's slot used as Thunder Kick: always lowers Defense.
	push de
	lb de, EFFECT_DEFENSE_DOWN_HIT, 100
	jmp .SetEffect

.TropKick:
; Dizzy Punch's slot used as Trop Kick: always lowers Attack. Dragon Rush (the
; Dragon-type variant) is stronger, and has Stomp's effect with a 20% chance.
	ld a, d
	cp DRAGON
	push de
	lb de, EFFECT_ATTACK_DOWN_HIT, 100
	jmp nz, .SetEffect
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], DRAGON_RUSH_POWER
	lb de, EFFECT_STOMP, 20
	jmp .SetEffect

.PartingShot:
; Teleport's slot used as Parting Shot: lowers the target's Attack and Sp. Atk,
; then switches out.
	push de
	lb de, EFFECT_PARTING_SHOT, 0
	jmp .SetEffect

.Coaching:
; Teleport's slot used as Coaching: switches out, and raises the Attack and Sp.
; Atk of the Pokemon that comes in. Parting Shot users (the Dark-type variant) also
; get here and keep the effect set above. Chilly Reception (the Ice-type variant)
; starts hail before switching out instead, and Fairy Dust (the Fairy-type variant)
; gives the target a random status problem.
	ld a, d
	cp ICE
	jr z, .ChillyReception
	cp FAIRY
	jr z, .FairyDust
	cp FIGHTING
	ret nz
	push de
	lb de, EFFECT_COACHING, 0
	jmp .SetEffect

.ChillyReception:
	push de
	lb de, EFFECT_CHILLY_RECEPTION, 0
	jmp .SetEffect

.FairyDust:
	push de
	lb de, EFFECT_FAIRY_DUST, 0
	jmp .SetEffect

.PowderDust:
; Taunt's slot used as Powder Dust: covers the target in explosive powder.
	push de
	lb de, EFFECT_POWDER_DUST, 0
	jmp .SetEffect

.MyceliumTrap:
; Sticky Web's slot used as Mycelium Trap: absorbs HP now and for a few turns.
	push de
	lb de, EFFECT_MYCELIUM_TRAP, 0
	jmp .SetEffect

.Defog:
; Minimize's slot used as Defog: a damaging move that lowers evasion and clears
; hazards and screens. It's special unless the physical/special split is off. Baneful
; Bunker (the Poison-type variant) is a status move.
	ld a, d
	cp POISON
	jmp z, .BanefulBunker
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], DEFOG_POWER
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], SPECIAL
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	jr nz, .got_defog_category
	ld [hl], PHYSICAL
.got_defog_category
	lb de, EFFECT_DEFOG, 100
	jmp .SetEffect

.Flash:
; Smokescreen's slot used as Flash: may dazzle the target instead of confusing it.
	push de
	lb de, EFFECT_FLASH, 20
	jmp .SetEffect

.Grudge:
; Shell Smash's slot used as Grudge: haunts the target's side, taking PP.
	push de
	lb de, EFFECT_GRUDGE, 0
	jmp .SetEffect

.Seance:
; Dazzle's slot used as Séance: haunts the target's side, draining HP.
	push de
	lb de, EFFECT_SEANCE, 0
	jr .SetEffect

.StrengthSap:
; Trick's slot used as Strength Sap: lowers the target's Attack and heals the
; user by what it was.
	push de
	lb de, EFFECT_STRENGTH_SAP, 0
	jr .SetEffect

.PowerTrick:
; Belly Drum's slot used as Power Trick: swaps the user's Attack and Defense.
	push de
	lb de, EFFECT_POWER_TRICK, 0
	jr .SetEffect

.TwilightNight:
; Sunny Day's slot used as Twilight Night: starts Twilight.
	push de
	lb de, EFFECT_TWILIGHT_NIGHT, 0
	jr .SetEffect

.FirstImpression:
; Fake Out's slot used as First Impression: stronger, with no flinch.
	push de
	lb de, EFFECT_FIRST_IMPRESSION, FIRST_IMPRESSION_POWER
	jr .SetEffectAndPower

.TailSlap:
; Double Slap's slot used as Tail Slap (the Normal-type variant): a bit stronger.
	ld a, d
	and a ; cp NORMAL
	ret nz ; Pin Missile
	push de
	lb de, EFFECT_MULTI_HIT, TAIL_SLAP_POWER
	jr .SetEffectAndPower

.FlipTurn:
; Bug Bite's slot used as Flip Turn (the Water-type variant): a bit stronger, and
; switches out after hitting instead of eating the target's Berry.
	ld a, d
	cp WATER
	ret nz ; Pluck
	push de
	lb de, EFFECT_SWITCH_HIT, FLIP_TURN_POWER
	jr .SetEffectAndPower

.BodyPress:
; Foul Play's slot used as Body Press: goes by the user's Defense.
	push de
	lb de, EFFECT_BODY_PRESS, BODY_PRESS_POWER
	; fallthrough
.SetEffectAndPower:
; Set the move's effect to d with no added effect chance and its power to e,
; then pop de.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	pop de
	ld [hl], e
	ld e, 0
	jr .SetEffect

.CottonGuard:
; Barrier's slot used as Cotton Guard (the Grass-type variant): raises Defense by
; three stages.
	ld a, d
	cp GRASS
	ret nz
	push de
	lb de, EFFECT_DEFENSE_UP_3, 0
	jr .SetEffect

.TailGlow:
; Quiver Dance's slot used as Tail Glow (the Bug-type variant): raises Sp. Atk by
; three stages.
	ld a, d
	cp BUG
	ret nz
	push de
	lb de, EFFECT_SP_ATK_UP_3, 0
	jr .SetEffect

.SpellWard:
; Amnesia's slot used as Spell Ward: strengthens the team's special moves and
; weakens the ones used on it.
	push de
	lb de, EFFECT_SPELL_WARD, 0
	jr .SetEffect

.ArcaneBloom:
; Roost's slot used as Arcane Bloom: heals the user, and boosts it later on.
	push de
	lb de, EFFECT_ARCANE_BLOOM, 0
	jr .SetEffect

.AuroraVeil:
; Foresight's slot used as Aurora Veil: halves the damage the team takes.
	push de
	lb de, EFFECT_AURORA_VEIL, 0
	jr .SetEffect

.Coil:
; Bulk Up's slot used as Coil: raises accuracy too.
	push de
	lb de, EFFECT_COIL, 0
	jr .SetEffect

.NobleRoar:
; Growl's slot used as Noble Roar: lowers Sp. Atk too.
	push de
	lb de, EFFECT_NOBLE_ROAR, 0
	jr .SetEffect

.MagnetRise:
; Tailwind's slot used as Magnet Rise: lifts the user's whole team.
	push de
	lb de, EFFECT_MAGNET_RISE, 0
	jr .SetEffect

.PowderSnow:
; Ember's slot used as Powder Snow: freezes 40% of the time.
	push de
	lb de, EFFECT_FREEZE_HIT, 40
	jr .SetEffect

.BlazeKick:
; Icicle Crash's slot used as Blaze Kick: burns 10% of the time.
	push de
	lb de, EFFECT_BURN_HIT, 10
	; fallthrough

.SetEffect:
; Set the move's effect to d and its chance to e, then pop de.
	push de
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	pop de
	ld [hl], d
	ld a, e
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	ld [hl], a
	pop de
	ret

.LightOfRuin:
; Zap Cannon's slot used as Light of Ruin: no paralysis, and the user takes
; 1/2 of the damage dealt as recoil (see BattleCommand_recoil). Preserves de.
	push de
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_RECOIL_HIT
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	ld [hl], 0
	pop de
	ret

.Boomburst:
; Future Sight's slot used as Boomburst (the Normal-type variant): a plain hit
; right away, with no delay. Preserves de.
	ld a, d
	cp NORMAL
	ret nz
	; fallthrough

.Aeroblast:
; Petal Dance's slot used as Aeroblast: a plain single hit, with no rampage or
; confusion. Preserves de.
	ld a, d
	cp FIRE
	jr z, .HeatWave
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_NORMAL_HIT
	ret

.HeatWave:
; Petal Dance's slot used as Heat Wave (the Fire-type variant): weaker, but burns
; 10% of the time.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], HEAT_WAVE_POWER
	lb de, EFFECT_BURN_HIT, 10
	jp .SetEffect

.PlasmaFists:
; Drill Peck's slot used as Plasma Fists (the Electric-type variant): stronger,
; with a 30% chance to make the target flinch.
	ld a, d
	cp ELECTRIC
	ret nz
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], PLASMA_FISTS_POWER
	lb de, EFFECT_FLINCH_HIT, 30
	jp .SetEffect

.ShackleShot:
; Crabhammer's slot used as Shackle Shot: weaker, but always traps the target
; instead of maybe lowering its Defense. The other Ghost-type variant is Shadow
; Bone.
	ld a, d
	cp GHOST
	ret nz
	call CheckUserIsShackleShotUser
	ret nc
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], SHACKLE_SHOT_POWER
	lb de, EFFECT_TRAP_TARGET_HIT, 100
	jp .SetEffect

.SparklingAria:
; Bug Buzz's slot used as Sparkling Aria: cures the status of the user's team, like
; Sparkly Swirl, instead of lowering the target's Special Defense.
	push de
	lb de, EFFECT_SPARKLY_SWIRL, 0
	jp .SetEffect

.DrumBeating:
; Leech Life's slot used as Drum Beating: always lowers the target's Speed instead
; of draining HP. The other Grass-type variant is Horn Leech.
	call CheckUserIsDrumBeatingUser
	ret nc
	push de
	lb de, EFFECT_SPEED_DOWN_HIT, 100
	jp .SetEffect

.WaterShuriken:
; Icicle Spear's slot used as Water Shuriken: a weaker, special move. It also
; strikes first (see GetMovePriority).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], WATER_SHURIKEN_POWER
	pop de
	jp .NightShade ; special

.AirCutter:
; Acid's slot used as Air Cutter: a bit weaker, with no added effect. It also has a
; high critical hit ratio (see CheckHighCritMove).
	push de
	lb de, EFFECT_NORMAL_HIT, AIR_CUTTER_POWER
	jp .SetEffectAndPower

.EerieSpell:
; Hydro Pump's slot used as Eerie Spell (the Psychic-type variant): weaker, but
; takes PP from the target's last move. Clanging Scales (the Dragon-type variant)
; is a bit weaker, and keeps the slot's effect (see ArmorCannonDrop), like Armor
; Cannon.
	ld a, d
	cp DRAGON
	jr z, .ClangingScales
	cp PSYCHIC
	ret nz
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], EERIE_SPELL_POWER
	lb de, EFFECT_EERIE_SPELL, 100
	jp .SetEffect

.ClangingScales:
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], CLANGING_SCALES_POWER
	ret

.Boil:
; Moonblast's slot used as Boil: weaker, but lowers Special Defense 50% of the time.
; It's also super effective against Water (see AdjustTypeMultiplier).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], BOIL_POWER
	lb de, EFFECT_SP_DEF_DOWN_HIT, 50
	jp .SetEffect

.FreezeDry:
; Flamethrower's slot used as Freeze-Dry: weaker, with no added effect. It's also
; super effective against Water (see AdjustTypeMultiplier), with a high critical hit
; ratio (see CheckHighCritMove).
	push de
	lb de, EFFECT_NORMAL_HIT, FREEZE_DRY_POWER
	jp .SetEffectAndPower

.SteelEater:
; Extrasensory's slot used as Steel Eater: weaker, but lowers Defense and Special
; Defense 10% of the time. It's also super effective against Steel (see
; AdjustTypeMultiplier). The other variant is Glitzy Glow.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], STEEL_EATER_POWER
	lb de, EFFECT_STEEL_EATER, 10
	jp .SetEffect

.CrystalBolt:
; Dream Eater's slot used as Crystal Bolt: a weaker, plain hit that works on awake
; targets. It uses the higher of the user's offensive stats (see
; CheckCrystalBoltUsesAttack) and is super effective against Ground (see
; AdjustTypeMultiplier).
	push de
	lb de, EFFECT_CRYSTAL_BOLT, CRYSTAL_BOLT_POWER
	jp .SetEffectAndPower

.StormFront:
; Draining Kiss's slot used as Storm Front: stronger, with its own effect. It's also
; super effective against Water (see AdjustTypeMultiplier).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], STORM_FRONT_POWER
	lb de, EFFECT_STORM_FRONT, 20
	jp .SetEffect

.DragonTail:
; High Jump Kick's slot used as Dragon Tail: much weaker, but it forces the target out
; and doesn't hurt the user if it misses. Supercell Slam (the Electric-type variant)
; keeps High Jump Kick's effect, with less power. Preserves de.
	ld a, d
	cp ELECTRIC
	push de
	lb de, EFFECT_DRAGON_TAIL, DRAGON_TAIL_POWER
	jp nz, .SetEffectAndPower
	lb de, EFFECT_JUMP_KICK, SUPERCELL_SLAM_POWER
	jp .SetEffectAndPower

.LaughingGas:
; Bubble Beam's slot used as Laughing Gas: weaker, but always lowers Attack and
; Special Attack.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], LAUGHING_GAS_POWER
	lb de, EFFECT_LAUGHING_GAS, 100
	jp .SetEffect

.TerrainPulse:
; Water Pulse's slot used as Terrain Pulse: stronger, with no added effect. It ignores
; the target's stat changes like Darkest Lariat, and is super effective against Fire
; (see AdjustTypeMultiplier).
	push de
	lb de, EFFECT_DARKEST_LARIAT, TERRAIN_PULSE_POWER
	jp .SetEffectAndPower

.RageFist:
; Wild Charge's slot used as Rage Fist: weaker and with no recoil, but it gets stronger
; the more the user was hit (see RageFistBoost).
	push de
	lb de, EFFECT_RAGE_FIST, RAGE_FIST_POWER
	jp .SetEffectAndPower

.FixedDamage:
; Dragon Rage's slot used as Sonic Boom or Psywave (the Psychic-type variant):
; their power is the damage they do, except that PSYWAVE_POWER makes it random (see
; GetPsywaveDamage). Preserves de.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	pop de
	ld [hl], SONIC_BOOM_POWER
	ld a, d
	cp PSYCHIC
	ret nz
	ld [hl], PSYWAVE_POWER
	ret

.Astonish:
; Mega Drain's slot used as Astonish: a physical move that makes the target
; flinch 30% of the time. Bouncy Bubble, the other variant, is a partner move and
; doesn't get here.
	push de
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], PHYSICAL
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], ASTONISH_POWER
	lb de, EFFECT_FLINCH_HIT, 30
	jp .SetEffect

.PsychicFangs:
; Psycho Cut's slot used as Psychic Fangs: breaks the target's screens, like Brick
; Break.
	push de
	lb de, EFFECT_BRICK_BREAK, 0
	jp .SetEffect

.CrossPoison:
; Spark's slot used as Cross Poison: stronger, with a 10% chance to poison instead of
; paralyzing, and more likely to be a critical hit (see CheckHighCritMove).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], CROSS_POISON_POWER
	lb de, EFFECT_POISON_HIT, 10
	jp .SetEffect

.Superpower:
; Extreme Speed's slot used as Superpower: stronger, without the priority (see
; VariantEffectPriorities), and it lowers the user's Attack and Defense.
	push de
	lb de, EFFECT_SUPERPOWER, SUPERPOWER_POWER
	jp .SetEffectAndPower

.GlaiveRush:
; Close Combat's slot used as Glaive Rush: its own drawback instead of lower
; defenses.
	push de
	lb de, EFFECT_GLAIVE_RUSH, 0
	jp .SetEffect

.BranchPoke:
; Peck's slot used as Branch Poke: 30% chance to make the target flinch.
	push de
	lb de, EFFECT_FLINCH_HIT, 30
	jp .SetEffect

.SolarBlade:
; Super Fang's slot used as Solar Blade: a move that charges like Solar Beam.
	push de
	lb de, EFFECT_SOLAR_BEAM, SOLAR_BLADE_POWER
	jp .SetEffectAndPower

.BarbBarrage:
; Infernal Parade's slot used as Barb Barrage: physical, with a 50% chance to poison.
	call .SpiritBreak ; physical, unless the physical/special split is off
	push de
	lb de, EFFECT_BARB_BARRAGE, 50
	jp .SetEffect

.HeadlongRush:
; Head Smash's slot used as Headlong Rush (the Ground-type variant): weaker, but it
; lowers the user's defenses instead of having recoil. Chloroblast, the other
; variant, is special. Preserves de.
	ld a, d
	cp GROUND
	jp nz, .NightShade
	push de
	lb de, EFFECT_CLOSE_COMBAT, HEADLONG_RUSH_POWER
	jp .SetEffectAndPower

.MortalSpin:
; Wrap's slot used as Mortal Spin: a bit stronger, and always poisons the target and
; clears the user's side like Rapid Spin instead of trapping. Preserves de.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], MORTAL_SPIN_POWER
	lb de, EFFECT_MORTAL_SPIN, 100
	jp .SetEffect

.HyperDrill:
; Giga Impact's slot used as Hyper Drill: weaker, but with no recharge turn. It also
; hits through Protect, which BattleCommand_checkhit tells by this effect.
	push de
	lb de, EFFECT_NORMAL_HIT, HYPER_DRILL_POWER
	jp .SetEffectAndPower

.GravApple:
; Bonemerang's slot used as Grav Apple (the Grass-type variant): a single, stronger
; hit that always lowers the target's Defense.
	ld a, d
	cp GRASS
	ret nz
	push de
	lb de, EFFECT_DEFENSE_DOWN_HIT, 100
	jr .set_apple_effect

.AppleAcid:
; Earth Power's slot used as Apple Acid: a bit weaker, but it always lowers the
; target's Special Defense.
	push de
	lb de, EFFECT_SP_DEF_DOWN_HIT, 100
.set_apple_effect
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	assert GRAV_APPLE_POWER == APPLE_ACID_POWER
	ld [hl], GRAV_APPLE_POWER
	pop de
	jp .SetEffect

.PoisonTail:
; Karate Chop's slot used as Poison Tail: always lowers the target's Speed, with a
; 30% chance to poison too (see SecondEffectChance). It isn't more likely to be a
; critical hit (see CheckHighCritMove).
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], POISON_TAIL_POWER
	lb de, EFFECT_POISON_TAIL, 100
	jp .SetEffect

.BulletSeed:
; Magnitude's slot used as Bullet Seed: hits several times with a fixed power. It
; doesn't reach a target that's underground.
.ScaleShot:
; Razor Leaf's slot used as Scale Shot: hits several times, then raises the user's
; Speed and lowers its Defense (see _BattleCommand_scaleshot). It isn't more likely
; to be a critical hit (see CheckHighCritMove).
	push de
	assert BULLET_SEED_POWER == SCALE_SHOT_POWER
	lb de, EFFECT_MULTI_HIT, BULLET_SEED_POWER
	jp .SetEffectAndPower

.FlowerTrick:
; Feint Attack's slot used as Flower Trick: a bit stronger. It is also always a
; critical hit (see AddHighCritStages). Preserves de.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], FLOWER_TRICK_POWER
	pop de
	ret

.KowtowCleave:
; Rage's slot used as Kowtow Cleave (accuracy -1), Darkest Lariat, VikingCleave
; (the Steel-type variant) or Sacred Sword (the Fighting-type one): stronger, and
; instead of raising a stat, the first never misses, the second and the fourth ignore
; the target's stat changes and the third does both.
	push de
	ld a, d
	cp STEEL
	jr nz, .not_viking_cleave
	lb de, EFFECT_VIKING_CLEAVE, VIKING_CLEAVE_POWER
	jr .got_rage_variant
.not_viking_cleave
	cp FIGHTING
	jr nz, .not_sacred_sword
	lb de, EFFECT_DARKEST_LARIAT, SACRED_SWORD_POWER
	jr .got_rage_variant
.not_sacred_sword
	inc e
	assert KOWTOW_CLEAVE_POWER == DARKEST_LARIAT_POWER
	lb de, EFFECT_ALWAYS_HIT, KOWTOW_CLEAVE_POWER
	jr z, .got_rage_variant
	ld d, EFFECT_DARKEST_LARIAT
.got_rage_variant
	jp .SetEffectAndPower

.ThroatChop:
; Octazooka's slot used as Throat Chop (the Dark-type variant): a stronger,
; physical move that stops the target from using sound moves.
	ld a, d
	cp DARK
	ret nz
	call .SpiritBreak ; physical, unless the physical/special split is off
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], THROAT_CHOP_POWER
	lb de, EFFECT_THROAT_CHOP, 100
	jp .SetEffect

.FocusPunch:
; Ceaseless Edge's slot used as Focus Punch (the Fighting-type variant) has its
; own effect and power. Neither that nor Stone Axe is special like Dark-type moves
; are with the physical/special split off.
	push de
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	pop de
	ld [hl], PHYSICAL
	ld a, d
	cp FIGHTING
	ret nz
	push de
	lb de, EFFECT_FOCUS_PUNCH, FOCUS_PUNCH_POWER
	jp .SetEffectAndPower

.BanefulBunker:
; Minimize's slot used as Baneful Bunker: Protect, but contact moves get their user
; poisoned (see BanefulBunkerPoison).
	push de
	lb de, EFFECT_BANEFUL_BUNKER, 0
	jp .SetEffect

.ShellTrap:
; Counter's slot used as Shell Trap: a strong special move that only works if the user
; was hit by a physical one first (see ShellTrapEffect).
	call .NightShade ; special
	push de
	lb de, EFFECT_SHELL_TRAP, SHELL_TRAP_POWER
	jp .SetEffectAndPower

.GravelStorm:
; Venoshock's slot used as Gravel Storm: sets Stealth Rock after the hit (see
; LayCeaselessEdgeHazard).
	push de
	lb de, EFFECT_CEASELESS_EDGE, GRAVEL_STORM_POWER
	jp .SetEffectAndPower

.SacredFire:
; Power Whip's slot used as Sacred Fire: a 50% chance to burn. Megahorn users
; also get here and keep the slot's plain hit. Preserves de.
	call CheckUserIsSacredFireUser
	ret nc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_SACRED_FIRE
	push de
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	ld [hl], 50
	pop de
	ret

.TripleKick:
; Double Kick's slot used as Triple Kick: up to 3 kicks that get stronger.
	push de
	lb de, EFFECT_TRIPLE_KICK, TRIPLE_KICK_POWER
	jp .SetEffectAndPower

.TwinBeam:
; Mud-Slap's slot used as Twin Beam: a special move that hits twice, with no
; accuracy drop. Preserves de.
	push de
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld [hl], EFFECT_DOUBLE_HIT
	; no added effect (Mud-Slap's is a 100% accuracy drop)
	ld de, MOVE_CHANCE - MOVE_EFFECT
	add hl, de
	ld [hl], 0
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVarAddr
	ld [hl], SPECIAL
	pop de
	ret

.DireClaw:
; Stomp's slot used as Dire Claw: Tri Attack's effect with a 30% chance (Stomp
; has 40%), which paralyzes, freezes or puts to sleep for this slot. Preserves de.
	push de
	lb de, EFFECT_TRI_ATTACK, 30
	jp .SetEffect

MoveStatVariants:
; move, Pokemon that use the variant, type, accuracy (0 = same as the move)
	db MINIMIZE
	dw BanefulBunkerUsers
	db POISON, 0
	db COUNTER
	dw ShellTrapUsers
	db FIRE, 100
	db SING_HYPNOSIS_SPORE
	dw HypnosisUsers
	db PSYCHIC, 0
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw IronDefenseUsers
	db STEEL, 0
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw AcidArmorUsers
	db POISON, 0
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw CottonGuardUsers
	db GRASS, 0
	db SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	dw ConfuseRayUsers
	db GHOST, 100
	db SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	dw SweetKissUsers
	db FAIRY, 0
	db GROWTH_WORK_UP
	dw WorkUpUsers
	db NORMAL, 0
	db CEASELESS_EDGE_STONE_AXE
	dw StoneAxeUsers
	db ROCK, 0
	db CEASELESS_EDGE_STONE_AXE
	dw FocusPunchUsers
	db FIGHTING, 100
	db VENOSHOCK
	dw GravelStormUsers
	db ROCK, 90
	db SCARY_FACE_STRING_SHOT
	dw StringShotUsers
	db BUG, 95
	db ROAR_SPELLBIND
	dw SpellbindUsers
	db PSYCHIC, 100
	db MEAN_LOOK_SPIDER_WEB
	dw SpiderWebUsers
	db BUG, 0
	db OVERHEAT_LEAF_DRACO
	dw DracoMeteorUsers
	db DRAGON, 0
	db OVERHEAT_LEAF_DRACO
	dw LeafStormUsers
	db GRASS, 0
	db THUNDER_WAVE_GLARE_STUN_SPORE
	dw GlareUsers
	db NORMAL, 0
	db SING_HYPNOSIS_SPORE
	dw SporeUsers
	db GRASS, 100
	db SING_HYPNOSIS_SPORE
	dw GrassWhistleUsers
	db GRASS, 75
	db SEISMIC_TOSS_NIGHT_SHADE
	dw NightShadeUsers
	db GHOST, 0
	db AGILITY_ROCK_POLISH
	dw RockPolishUsers
	db ROCK, 0
	db FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	dw MeteorShowerUsers
	db ROCK, 0
	db FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	dw BoomburstUsers
	db NORMAL, 0
	db DIG_PHANTOM_FORCE_DIVE
	dw PhantomForceUsers
	db GHOST, 0
	db DIG_PHANTOM_FORCE_DIVE
	dw DiveUsers
	db WATER, 0
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw HornLeechUsers
	db GRASS, 0
	db OCTAZOOKA_MIRROR_SHOT
	dw MirrorShotUsers
	db STEEL, 0
	db OCTAZOOKA_MIRROR_SHOT
	dw ThroatChopUsers
	db DARK, 0
	db BONEMERANG_DRAGON_DARTS
	dw DragonDartsUsers
	db DRAGON, 100
	db DRAGON_PULSE_POLLEN_PUFF
	dw PollenPuffUsers
	db BUG, 0
	db STEEL_WING_PSYSHIELD_BASH
	dw PsyshieldBashUsers
	db PSYCHIC, 90
	db FLAME_CHARGE_ESPER_WING
	dw EsperWingUsers
	db PSYCHIC, 0
	db FLAME_CHARGE_ESPER_WING
	dw TrailblazeUsers
	db GRASS, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw LeafBladeUsers
	db GRASS, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw MeteorMashUsers
	db STEEL, 90
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw RagingBullFireUsers
	db FIRE, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw RagingBullWaterUsers
	db WATER, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw RagingBullFightingUsers
	db FIGHTING, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw RagingBullUsers
	db NORMAL, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw PlasmaFistsUsers
	db ELECTRIC, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw DragonHammerUsers
	db DRAGON, 0
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw ShadowBoneUsers
	db GHOST, 100
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw ShackleShotUsers
	db GHOST, 100
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw AquaCutterUsers
	db WATER, 100
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw TripleArrowsUsers
	db FIGHTING, 100
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw HighHorsepowerUsers
	db GROUND, 95
	db PETAL_DANCE_AEROBLAST
	dw AeroblastUsers
	db FLYING, 90
	db PETAL_DANCE_AEROBLAST
	dw HeatWaveUsers
	db FIRE, 90
	db HYDRO_PUMP_ARMOR_CANNON
	dw ArmorCannonUsers
	db FIRE, 100
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw BitterBladeUsers
	db FIRE, 0
	db POWER_WHIP_WOOD_HAMMER
	dw MegahornUsers
	db BUG, 0
	db POWER_WHIP_WOOD_HAMMER
	dw SacredFireUsers
	db FIRE, 90
	db FIRE_SPIN_INFESTATION
	dw InfestationUsers
	db BUG, 100
	db ROCK_THROW_VINE_WHIP
	dw VineWhipUsers
	db GRASS, 0
	db ICE_SHARD_BULLET_PUNCH
	dw BulletPunchUsers
	db STEEL, 0
	db SHADOW_SNEAK_MACH_PUNCH
	dw MachPunchUsers
	db FIGHTING, 0
	db IRON_HEAD_HYPER_FANG
	dw HyperFangUsers
	db NORMAL, 95
	db FAKE_TEARS_METAL_SOUND
	dw MetalSoundUsers
	db STEEL, 95
	db FLARE_BLITZ_WAVE_CRASH
	dw WaveCrashUsers
	db WATER, 0
	db FLARE_BLITZ_WAVE_CRASH
	dw VoltTackleUsers
	db ELECTRIC, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw LuminaCrashUsers
	db PSYCHIC, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw OverdriveUsers
	db ELECTRIC, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw TorchSongUsers
	db FIRE, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw ChillingWaterUsers
	db WATER, 0
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw MeteorAssaultUsers
	db FIGHTING, 95
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw RockWreckerUsers
	db ROCK, 90
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw BloodMoonUsers
	db NORMAL, 100
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw HydraBlastUsers
	db DRAGON, 100
	db ICE_SHARD_BULLET_PUNCH
	dw AccelerockUsers
	db ROCK, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw VictoryDanceUsers
	db FIGHTING, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw NoRetreatUsers
	db FIGHTING, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw WyvernCryUsers
	db DRAGON, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw DragonCheerUsers
	db DRAGON, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw ShiftGearUsers
	db STEEL, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw ClangorousSoulUsers
	db DRAGON, 0
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw TailGlowUsers
	db BUG, 0
	db AMNESIA
	dw SpellbindUsers ; Spell Ward
	db PSYCHIC, 0
	db ROOST
	dw SpellbindUsers ; Arcane Bloom
	db PSYCHIC, 0
	db FORESIGHT
	dw AuroraVeilUsers
	db ICE, 0
	db MUD_SLAP_TWIN_BEAM
	dw TwinBeamUsers
	db PSYCHIC, 0
	db POISONPOWDER_POISON_GAS
	dw PoisonGasUsers
	db POISON, 90
	db POISONPOWDER_POISON_GAS
	dw ToxicThreadUsers
	db POISON, 100
	db ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	dw SilverWindUsers
	db BUG, 0
	db ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	dw OminousWindUsers
	db GHOST, 0
	db STOMP_DIRE_CLAW
	dw DireClawUsers
	db POISON, 0
	db GIGA_DRAIN_PARABOLIC_CHARGE
	dw ParabolicChargeUsers
	db ELECTRIC, 0
	db ZAP_CANNON_LIGHT_OF_RUIN
	dw LightOfRuinUsers
	db FAIRY, 85
	db FRESH_SNACK_RECOVER
	dw MilkDrinkUsers
	db NORMAL, 0
	db FRESH_SNACK_RECOVER
	dw FreshSnackUsers
	db NORMAL, 0
	db SCALD
	dw ScorchingSandsUsers
	db GROUND, 0
	db MYSTIC_FIRE
	dw SpiritBreakUsers
	db FAIRY, 0
	db POWER_GEM
	dw FieryWrathUsers
	db DARK, 0
	db POWER_GEM
	dw RevelationDanceFireUsers
	db FIRE, 0
	db POWER_GEM
	dw RevelationDanceElectricUsers
	db ELECTRIC, 0
	db POWER_GEM
	dw RevelationDancePsychicUsers
	db PSYCHIC, 0
	db POWER_GEM
	dw RevelationDanceGhostUsers
	db GHOST, 0
	db POWER_GEM
	dw RevelationDanceFairyUsers
	db FAIRY, 0
	db WING_ATTACK
	dw CovetUsers
	db FAIRY, 0
	db PSYSHOCK
	dw NightDazeUsers
	db DARK, 95
	db STRANGE_STEAM
	dw FreezingGlareUsers
	db PSYCHIC, 100
	db STRANGE_STEAM
	dw ShellSideArmUsers
	db POISON, 100
	db PLAY_ROUGH
	dw ThunderKickUsers
	db ELECTRIC, 100
	db DIZZY_PUNCH
	dw TropKickUsers
	db GRASS, 100
	db DIZZY_PUNCH
	dw DragonRushUsers
	db DRAGON, 90
	db ICICLE_CRASH
	dw BlazeKickUsers
	db FIRE, 0
	db AQUA_TAIL
	dw MountainGaleUsers
	db ICE, 0
	db EMBER
	dw PowderSnowUsers
	db ICE, 0
	db LICK
	dw PikachuPartnerMoveUsers
	db ELECTRIC, 0
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw PikachuPartnerMoveUsers
	db FLYING, 95
	db FLASH_CANNON
	dw EeveePartnerMoveUsers
	db ICE, 0
	db POWER_GEM
	dw BelleFreezyFrostUsers
	db ICE, 0
	db FLASH_CANNON
	dw PikachuPartnerMoveUsers
	db WATER, 0
	db MEGA_DRAIN
	dw BouncyBubbleUsers
	db WATER, 0
	db INFERNAL_PARADE_BITTER_MALICE
	dw BuzzyBuzzUsers
	db ELECTRIC, 0
	db LOW_KICK
	dw EeveePartnerMoveUsers
	db FIRE, 0
	db EXTRASENSORY
	dw GlitzyGlowUsers
	db PSYCHIC, 0
	db AIR_SLASH
	dw BaddyBadUsers
	db DARK, 0
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw EeveePartnerMoveUsers
	db GRASS, 90
	db STRANGE_STEAM
	dw SparklySwirlUsers
	db FAIRY, 0
	db AURA_SPHERE
	dw EeveePartnerMoveUsers
	db DRAGON, 100
	db TELEPORT
	dw PartingShotUsers
	db DARK, 100
	db TELEPORT
	dw CoachingUsers
	db FIGHTING, 0
	db TELEPORT
	dw ChillyReceptionUsers
	db ICE, 0
	db TELEPORT
	dw FairyDustUsers
	db FAIRY, 80
	db TAUNT
	dw PowderDustUsers
	db BUG, 100
	db MINIMIZE
	dw DefogUsers
	db FLYING, 0
	db THUNDER_WAVE_GLARE_STUN_SPORE
	dw StunSporeUsers
	db GRASS, 90
	db DOUBLE_SLAP_PIN_MISSILE
	dw PinMissileUsers
	db BUG, 0
	db DOUBLE_SLAP_PIN_MISSILE
	dw TailSlapUsers
	db NORMAL, 0
	db SMOKESCREEN_FLASH
	dw FlashUsers
	db NORMAL, 0
	db BUG_BITE
	dw FlipTurnUsers
	db WATER, 0
	db BUG_BITE
	dw PluckUsers
	db FLYING, 0
	db FAKE_OUT
	dw FirstImpressionUsers
	db BUG, 0
	db FOUL_PLAY
	dw BodyPressUsers
	db FIGHTING, 0
	db TRICK
	dw StrengthSapUsers
	db GRASS, 0
	db CAPTIVATE
	dw EerieImpulseUsers
	db ELECTRIC, 0
	db BULK_UP
	dw CoilUsers
	db POISON, 0
	db GROWL
	dw NobleRoarUsers
	db NORMAL, 0
	db CHARM
	dw FeatherDanceUsers
	db FLYING, 0
	db TAILWIND
	dw MagnetRiseUsers
	db ELECTRIC, 0
	db MYSTIC_FIRE
	dw ElectrowebUsers
	db ELECTRIC, 95
	db HEAL_BELL
	dw AromatherapyUsers
	db GRASS, 0
	db HEAL_BELL
	dw MagusRobeUsers
	db FAIRY, 0
	db FEINT_ATTACK
	dw FlowerTrickUsers
	db GRASS, 0
	db RAGE
	dw KowtowCleaveUsers
	db DARK, -1
	db RAGE
	dw DarkestLariatUsers
	db DARK, 100
	db RAGE
	dw VikingCleaveUsers
	db STEEL, -1
	db RAGE
	dw SacredSwordUsers
	db FIGHTING, 100
	db BUG_BUZZ
	dw SparklingAriaUsers
	db WATER, 0
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw DrumBeatingUsers
	db GRASS, 0
	db ICICLE_SPEAR
	dw WaterShurikenUsers
	db WATER, 100
	db ACID
	dw AirCutterUsers
	db FLYING, 95
	db HYDRO_PUMP_ARMOR_CANNON
	dw EerieSpellUsers
	db PSYCHIC, 100
	db HYDRO_PUMP_ARMOR_CANNON
	dw ClangingScalesUsers
	db DRAGON, 100
	db BELLY_DRUM
	dw PowerTrickUsers
	db PSYCHIC, 0
	db SHELL_SMASH
	dw GrudgeUsers
	db GHOST, 0
	db DAZZLE
	dw SeanceUsers
	db GHOST, 0
	db STICKY_WEB
	dw MyceliumTrapUsers
	db POISON, 100
	db SUNNY_DAY
	dw TwilightNightUsers
	db DARK, 0
	db MOONBLAST
	dw BoilUsers
	db FIRE, 100
	db FLAMETHROWER
	dw FreezeDryUsers
	db ICE, 0
	db EXTRASENSORY
	dw SteelEaterUsers
	db POISON, 100
	db DREAM_EATER
	dw CrystalBoltUsers
	db ELECTRIC, 0
	db DRAINING_KISS
	dw StormFrontUsers
	db FLYING, 90
	db HI_JUMP_KICK
	dw DragonTailUsers
	db DRAGON, 0
	db HI_JUMP_KICK
	dw SupercellSlamUsers
	db ELECTRIC, 95
	db BUBBLE_BEAM
	dw LaughingGasUsers
	db POISON, 0
	db WATER_PULSE
	dw TerrainPulseUsers
	db GRASS, 100
	db WILD_CHARGE
	dw RageFistUsers
	db GHOST, 100
	db DRAGON_RAGE
	dw SonicBoomUsers
	db FLYING, 0
	db DRAGON_RAGE
	dw PsywaveUsers
	db PSYCHIC, 0
	db MEGA_DRAIN
	dw AstonishUsers
	db GHOST, 0
	db PSYCHO_CUT ; same type and accuracy, but its handler above applies
	dw PsychicFangsUsers
	db PSYCHIC, 0
	db SPARK
	dw CrossPoisonUsers
	db POISON, 0
	db CLOSE_COMBAT
	dw GlaiveRushUsers
	db DRAGON, 0
	db EXTREMESPEED
	dw SuperpowerUsers
	db FIGHTING, 0
	db PECK
	dw BranchPokeUsers
	db GRASS, 0
	db DOUBLE_KICK
	dw TripleKickUsers
	db FIGHTING, 90
	db HEAD_SMASH
	dw ChloroblastUsers
	db GRASS, 95
	db HEAD_SMASH
	dw HeadlongRushUsers
	db GROUND, 100
	db SUPER_FANG
	dw SolarBladeUsers
	db GRASS, 100
	db INFERNAL_PARADE_BITTER_MALICE
	dw BarbBarrageUsers
	db POISON, 0
	db GIGA_IMPACT
	dw HyperDrillUsers
	db NORMAL, 100
	db BONEMERANG_DRAGON_DARTS
	dw GravAppleUsers
	db GRASS, 100
	db EARTH_POWER
	dw AppleAcidUsers
	db GRASS, 0
	db KARATE_CHOP
	dw PoisonTailUsers
	db POISON, 0
	db MAGNITUDE
	dw BulletSeedUsers
	db GRASS, 0
	db RAZOR_LEAF
	dw ScaleShotUsers
	db DRAGON, 90
	db WRAP
	dw MortalSpinUsers
	db POISON, 100
	db 0

GetMoveVariantStats::
; input: a = move, c = species, b = form
; output: carry if this Pokemon uses a variant of the move, with d = type and
; e = accuracy (0 = the move's own accuracy). Preserves bc and hl.
	cp HEALINGLIGHT
	jr z, .healing_light
	push hl
	push bc
	ld d, a
	ld hl, MoveStatVariants
.next
	ld a, [hl]
	and a
	jr z, .none
	cp d
	jr z, .try
.skip
	ld a, MOVE_STAT_VARIANT_SIZE
	add l
	ld l, a
	jr nc, .next
	inc h
	jr .next

.try
	push hl
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop hl
	pop bc
	push bc
	jr nc, .skip
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld d, a
	ld e, [hl]
	pop bc
	pop hl
	scf
	ret

.none
	pop bc
	pop hl
	and a
	ret

.healing_light
	; Morning Sun is Fire, Moonlight is Fairy, Synthesis is Grass
	call GetHealingLightVariant
	ld d, FIRE
	and a
	jr z, .got_healing_light_type
	ld d, FAIRY
	dec a
	jr z, .got_healing_light_type
	ld d, GRASS
.got_healing_light_type
	ld e, 0
	scf
	ret

GetHealingLightVariant::
; Which move HealingLight is shown and animated as for a Pokemon.
; input: c = species, b = form
; output: a = 0 (Morning Sun), 1 (Moonlight) or 2 (Synthesis): MorningSunUsers
; and MoonlightUsers first, then Synthesis for any other Grass-type species,
; else Morning Sun. It never depends on the time of day or the weather.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld hl, MorningSunUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	push bc
	ld a, 0 ; no-optimize a = 0 (Morning Sun; preserve the flags)
	jr c, .done
	ld hl, MoonlightUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	push bc
	ld a, 1 ; Moonlight
	jr c, .done
	ld hl, SynthesisUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	push bc
	ld a, 2 ; Synthesis
	jr c, .done
	call GetSpeciesAndFormIndex
	call GetBaseDataPointer
	ld bc, wBaseType - wCurBaseData
	add hl, bc
	call GetFarWord ; l = type 1, h = type 2
	ld a, l
	cp GRASS
	jr z, .synthesis
	ld a, h
	cp GRASS
	ld a, 0 ; no-optimize a = 0 (Morning Sun; preserve the flags)
	jr nz, .done
.synthesis
	ld a, 2
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserInList:
; Carry if the Pokemon whose turn it is is in the list at hl.
	push hl
	call CheckUserMoveIsSound.GetUserSpecies
	pop hl
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsVictoryDanceUser::
; Carry if the user's Quiver Dance is Victory Dance (Attack, Defense, Speed).
	ld hl, VictoryDanceUsers
	jmp CheckUserInList

CheckUserIsNoRetreatUser::
; Carry if the user's Quiver Dance is No Retreat (all stats, then the user
; is trapped).
	ld hl, NoRetreatUsers
	jmp CheckUserInList

CheckUserIsWyvernCryUser::
; Carry if the user's Quiver Dance is Wyvern Cry (Attack, Sp.Atk and Speed,
; then the user's side loses the Flying type's weaknesses).
	ld hl, WyvernCryUsers
	jmp CheckUserInList

CheckUserIsDragonCheerUser::
; Carry if the user's Quiver Dance is Dragon Cheer (random stat raises for the
; user's side).
	ld hl, DragonCheerUsers
	jmp CheckUserInList

CheckUserIsClangorousSoulUser::
; Carry if the user's Quiver Dance is Clangorous Soul (all stats, for 1/3 of the
; user's max HP).
	ld hl, ClangorousSoulUsers
	jr CheckUserInList

CheckUserIsShiftGearUser::
; Carry if the user's Quiver Dance is Shift Gear (Attack, Speed sharply).
	ld hl, ShiftGearUsers
	jmp CheckUserInList

CheckUserIsWorkUpUser::
; Carry if the user's Growth is Work Up (no Sun boost).
	ld hl, WorkUpUsers
	jmp CheckUserInList

PartnerMoves:
; Let's Go partner moves, and Regal Burst. Their names, types and accuracies are in
; MoveNameVariants and MoveStatVariants. In the order of
; PartnerMoveDescriptions.
	table_width PARTNER_MOVE_LENGTH
MACRO partner_move
; slot, users, effect, effect chance, animation
	db \1
	dw \2
	db \3, \4
	dw \5
ENDM
	partner_move LICK, PikachuPartnerMoveUsers, EFFECT_NORMAL_HIT, 0, ANIM_ZIPPY_ZAP
	partner_move DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, PikachuPartnerMoveUsers, EFFECT_FLINCH_HIT, 30, ANIM_FLOATY_FALL
	partner_move FLASH_CANNON, EeveePartnerMoveUsers, EFFECT_FREEZY_FROST, 0, ANIM_FREEZY_FROST
	partner_move POWER_GEM, BelleFreezyFrostUsers, EFFECT_FREEZY_FROST, 0, ANIM_FREEZY_FROST
	partner_move FLASH_CANNON, PikachuPartnerMoveUsers, EFFECT_PARALYZE_HIT, 30, ANIM_SPLISHY_SPLASH
	partner_move MEGA_DRAIN, BouncyBubbleUsers, EFFECT_LEECH_HIT, 0, ANIM_BOUNCY_BUBBLE
	partner_move INFERNAL_PARADE_BITTER_MALICE, BuzzyBuzzUsers, EFFECT_PARALYZE_HIT, 100, ANIM_BUZZY_BUZZ
	partner_move LOW_KICK, EeveePartnerMoveUsers, EFFECT_SACRED_FIRE, 100, ANIM_SIZZLY_SLIDE
	partner_move EXTRASENSORY, GlitzyGlowUsers, EFFECT_GLITZY_GLOW, 0, ANIM_GLITZY_GLOW
	partner_move AIR_SLASH, BaddyBadUsers, EFFECT_BADDY_BAD, 0, ANIM_BADDY_BAD
	partner_move CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, EeveePartnerMoveUsers, EFFECT_SAPPY_SEED, 0, ANIM_SAPPY_SEED
	partner_move STRANGE_STEAM, SparklySwirlUsers, EFFECT_SPARKLY_SWIRL, 0, ANIM_SPARKLY_SWIRL
	partner_move AURA_SPHERE, EeveePartnerMoveUsers, EFFECT_NORMAL_HIT, 0, ANIM_REGAL_BURST
	assert_table_length NUM_PARTNER_MOVES
	db 0 ; end

FindPartnerMove:
; input: a = move, c = species, b = form
; output: carry if this Pokemon uses the move as a Let's Go partner move, with
; hl = its effect in PartnerMoves and d = its index there. Preserves bc.
	ld hl, PartnerMoves
	ld d, 0
	ld e, a
.next
	ld a, [hl]
	and a
	ret z
	cp e
	jr nz, .skip
	push hl
	push bc
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	pop hl
	jr c, .found
.skip
	inc d
	ld a, PARTNER_MOVE_LENGTH
	add l
	ld l, a
	jr nc, .next
	inc h
	jr .next
.found
	inc hl
	inc hl
	inc hl
	scf
	ret

CheckUserMoveIsPartnerMove::
; Carry if the current move is a Let's Go partner move for its user, so
; properties of the slot's own move (a bullet, slicing or launcher move) don't
; apply. Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld a, BATTLE_VARS_MOVE_ANIM
	push bc
	call GetBattleVar
	pop bc
	call FindPartnerMove
	pop bc
	pop de
	pop hl
	ret

GetPartnerMoveIndex::
; Uses wListMovesSpecies/Form. a = move. Returns carry if it's a Let's Go partner
; move for that Pokemon, with d = its index in PartnerMoves.
	push af
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	pop af
	jr FindPartnerMove

CheckUserIsZippyZapUser::
; Carry if the Pokemon using the current move uses Lick's slot as Zippy Zap.
; Preserves bc, de and hl.
	push hl
	ld hl, PikachuPartnerMoveUsers
	jmp _CheckMoveUserInList

CheckUserIsFlipTurnUser::
; Carry if the Pokemon using the current move uses Bug Bite's slot as Flip Turn.
; Preserves bc, de and hl.
	push hl
	ld hl, FlipTurnUsers
	jmp _CheckMoveUserInList

CheckUserBitesWithBugBite::
; Carry if the Pokemon using the current move uses Bug Bite's slot as Bug Bite
; itself, not as Flip Turn or Pluck. Preserves bc, de and hl.
	call CheckUserIsFlipTurnUser
	ccf
	ret nc
	call CheckUserIsPluckUser
	ccf
	ret

CheckUserIsPluckUser:
; Carry if the Pokemon using the current move uses Bug Bite's slot as Pluck.
; Preserves bc, de and hl.
	push hl
	ld hl, PluckUsers
	jmp _CheckMoveUserInList

AddHighCritStages::
; Add the move's own critical hit stages to c: 1 for a high critical hit ratio,
; or enough to guarantee one for Zippy Zap and Flower Trick. Preserves b, de and
; hl.
	push hl
	push de
	push bc
	call CheckHighCritMove
	pop bc
	jr nc, .not_high_crit
	inc c
.not_high_crit
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	pop bc
	cp FEINT_ATTACK
	jr z, .feint_attack
	cp LICK
	jr nz, .done
	call CheckUserIsZippyZapUser
	jr .check_guaranteed
.feint_attack
	call CheckUserIsFlowerTrickUser
.check_guaranteed
	jr nc, .done
	ld c, 3
.done
	pop de
	pop hl
	ret

INCLUDE "data/moves/critical_hit_moves.asm"

CheckHighCritMove::
; Carry if the current move has a high critical hit ratio. Crabhammer's slot
; does, except as Shadow Bone or High Horsepower; Petal Dance's
; slot does only as Aeroblast; Drill Peck's slot does, except as Meteor Mash, Raging
; Bull or Dragon Hammer; Flame Charge's slot does only as Esper Wing; Mud-Slap's
; slot does only as Twin Beam; Icicle Crash's slot does only as Blaze Kick; Acid's
; slot does only as Air Cutter; Flamethrower's slot does only as Freeze-Dry;
; Ceaseless Edge's slot does, except as Focus Punch; Psycho Cut's slot does, except
; as Psychic Fangs; Karate Chop's slot does, except as Poison Tail; Razor Leaf's
; slot does, except as Scale Shot; Spark's slot does only as Cross Poison.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp SPARK
	jmp z, CheckUserIsCrossPoisonUser
	cp FLAME_CHARGE_ESPER_WING
	jmp z, CheckUserIsEsperWingUser
	cp MUD_SLAP_TWIN_BEAM
	jmp z, CheckUserIsTwinBeamUser
	cp ICICLE_CRASH
	jmp z, CheckUserIsBlazeKickUser
	cp ACID
	jmp z, CheckUserIsAirCutterUser
	cp FLAMETHROWER
	jmp z, CheckUserIsFreezeDryUser
	cp PETAL_DANCE_AEROBLAST
	jmp z, CheckUserIsAeroblastUser
	call CheckUserMoveIsPartnerMove
	ccf
	ret nc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	push af
	ld hl, CriticalHitMoves
	call IsInByteArray
	pop bc ; b = move
	ret nc
	ld a, b
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	jr nz, .not_drill_peck
	call CheckUserIsMeteorMashUser
	ccf
	ret nc
	call CheckUserIsRagingBullUser
	ccf
	ret nc
	call CheckUserIsDragonHammerUser
	ccf
	ret
.not_drill_peck
	cp PSYCHO_CUT
	jr nz, .not_psycho_cut
	call CheckUserIsPsychicFangsUser
	ccf
	ret
.not_psycho_cut
	cp KARATE_CHOP
	jr nz, .not_karate_chop
	call CheckUserIsPoisonTailUser
	ccf
	ret
.not_karate_chop
	cp RAZOR_LEAF
	jr nz, .not_razor_leaf
	call CheckUserIsScaleShotUser
	ccf
	ret
.not_razor_leaf
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .not_ceaseless_edge
	call CheckUserIsFocusPunchUser
	ccf
	ret
.not_ceaseless_edge
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	scf
	ret nz
	call CheckUserIsShadowBoneUser
	ccf
	ret nc
	call CheckUserIsShackleShotUser
	ccf
	ret nc
	call CheckUserIsHighHorsepowerUser
	ccf
	ret

CheckUserUsesTripleArrows:
; Carry if the current move is Crabhammer's slot used for a move with the 30%
; flinch chance: Triple Arrows and plain Crabhammer, but not Shadow Bone,
; Shackle Shot, Aqua Cutter or Sappy Seed. High Horsepower users also get
; carry here; their chance is 20% (see BattleCommand_posthiteffects).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .no
	call CheckUserMoveIsPartnerMove ; Sappy Seed
	jr c, .no
	call GetMoveUserSpeciesForm
	ld hl, TripleArrowsUsers
	push bc
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ret c
	ld hl, ShadowBoneUsers
	push bc
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .no
	call CheckUserIsShackleShotUser
	jr c, .no
	ld hl, AquaCutterUsers
	call GetSpeciesAndFormIndexFromHL
	jr c, .no
	scf
	ret
.no
	and a
	ret

ArmorCannonDrop::
; Armor Cannon users lower their own Defense and Sp. Def by 1 stage, and Clanging
; Scales users only their Defense.
	ld hl, ClangingScalesUsers
	call CheckUserInList
	jr c, .defense
	ld hl, ArmorCannonUsers
	call CheckUserInList
	ret nc
	call .defense
	ld a, STAT_LOWER | STAT_SILENT
	ld b, SP_DEFENSE
	jr .change_stat

.defense
	ld a, STAT_LOWER | STAT_SILENT
	ld b, DEFENSE
.change_stat
	farjp FarChangeStat

CheckCrabhammerDefenseDrop::
; Carry if the user of Crabhammer's slot is a Shadow Bone or Triple Arrows
; user, the only variants that keep the Defense-lowering chance.
	call GetMoveUserSpeciesForm
	ld hl, TripleArrowsUsers
	push bc
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ret c
	ld hl, ShadowBoneUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckTripleArrowsFlinch::
; Carry if Triple Arrows should roll its flinch chance: the user went first
; and doesn't have Sheer Force.
	call CheckUserUsesTripleArrows
	ret nc
	call GetTrueUserIgnorableAbility
	cp SHEER_FORCE
	jr z, .no
	ld hl, wEnemyGoesFirst
	ldh a, [hBattleTurn]
	xor [hl]
	jr nz, .no
	scf
	ret
.no
	and a
	ret

CheckUserMoveIsPollenPuff::
; Carry if the user's current move is Dragon Pulse's slot used as Pollen Puff
; (not a pulse move, so Mega Launcher doesn't boost it). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp DRAGON_PULSE_POLLEN_PUFF
	jr nz, CheckUserMoveIsBulletVariant.no
	ld hl, PollenPuffUsers
	jr CheckUserMoveIsBulletVariant.check_users

CheckUserMoveIsBulletVariant::
; Carry if the user's current move is a ball/bomb move only as a variant:
; Dragon Pulse's slot as Pollen Puff, Magnitude's slot as Bullet Seed, or Gigaton
; Hammer's slot as Rock Wrecker (Bulletproof blocks them). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld hl, PollenPuffUsers
	cp DRAGON_PULSE_POLLEN_PUFF
	jr z, .check_users
	ld hl, BulletSeedUsers
	cp MAGNITUDE
	jr z, .check_users
	ld hl, RockWreckerUsers
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr nz, .no
.check_users
	push hl
	call GetMoveUserSpeciesForm
	pop hl
	call GetSpeciesAndFormIndexFromHL
	jr .done
.no
	and a
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserGigatonHammerRecharges::
; Carry if Gigaton Hammer's slot is a move with a recharge turn for the Pokemon whose
; turn it is: Meteor Assault, Rock Wrecker or Hydra Blast, but not Blood Moon. Works
; before the move is chosen. Preserves bc, de and hl.
	push hl
	push de
	push bc
	call CheckUserMoveIsSound.GetUserSpecies
	ld a, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	call GetMoveVariantStats
	jr nc, .done
	ld a, d
	and a ; cp NORMAL ; clears carry
	jr z, .done
	scf
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserIsLeafBladeUser::
; Carry if the user's Drill Peck is Leaf Blade. Preserves bc, de and hl.
	push hl
	ld hl, LeafBladeUsers
	jmp _CheckMoveUserInList

CheckUserIsDragonHammerUser:
; Carry if the user's Drill Peck is Dragon Hammer. Preserves bc, de and hl.
	push hl
	ld hl, DragonHammerUsers
	jmp _CheckMoveUserInList

CheckUserIsAquaCutterUser::
; Carry if the user's Crabhammer is Aqua Cutter. Preserves bc, de and hl.
	push hl
	ld hl, AquaCutterUsers
	jmp _CheckMoveUserInList

CheckUserIsStoneAxeUser::
; Carry if the user's Ceaseless Edge is Stone Axe (sets Stealth Rock).
	call GetMoveUserSpeciesForm
	ld hl, StoneAxeUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsNightShadeUser::
; Carry if the user's Seismic Toss is Night Shade. Preserves bc, de and hl.
	push hl
	ld hl, NightShadeUsers
	jmp _CheckMoveUserInList

CheckUserIsAromatherapyUser::
; Carry if the user's Heal Bell is Aromatherapy.
	call CheckUserMoveIsSound.GetUserSpecies
	ld hl, AromatherapyUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsMagusRobeUser::
; Carry if the user's Heal Bell is Magus Robe. Preserves bc, de and hl.
	push hl
	push de
	push bc
	call CheckUserMoveIsSound.GetUserSpecies
	ld hl, MagusRobeUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsEsperWingUser::
; Carry if the user's Flame Charge is Esper Wing (high critical hit ratio).
	ld hl, EsperWingUsers
	jmp CheckUserInList

CheckUserIsTwinBeamUser::
; Carry if the user's Mud-Slap is Twin Beam (high critical hit ratio).
	ld hl, TwinBeamUsers
	jmp CheckUserInList

CheckUserMoveIsSound::
; Carry if the user's current move is a sound move. Sing and Supersonic are
; sound moves unless the user uses them as Hypnosis, Confuse Ray or Sweet Kiss.
; Quiver Dance's slot is a sound move only as Wyvern Cry or Clangorous Soul, Fiery
; Dance's only as
; Overdrive or Torch Song, and Future Sight's only as Boomburst.
; Roar's slot is one except as Spellbind, Infernal Parade's is one only as Buzzy
; Buzz, Teleport's only as Parting Shot, and Captivate's only as Eerie Impulse.
; Heal Bell's is one except as Aromatherapy or Magus Robe, and Hydro Pump's only as
; Eerie Spell or Clanging Scales.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp SING_HYPNOSIS_SPORE
	jp z, .sing
	cp HEAL_BELL
	jr z, .heal_bell
	cp FAKE_TEARS_METAL_SOUND
	jr z, .fake_tears
	cp HYDRO_PUMP_ARMOR_CANNON
	jr z, .hydro_pump
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	jp z, .fiery_dance
	cp ROAR_SPELLBIND
	jp z, .roar
	cp TELEPORT
	jp z, .teleport
	cp CAPTIVATE
	jp z, .captivate
	cp FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	jr z, .future_sight
	cp INFERNAL_PARADE_BITTER_MALICE
	jr z, .infernal_parade
	cp QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	jr nz, .not_quiver_dance
	call .GetUserSpecies
	push bc
	ld hl, WyvernCryUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jp c, .done
	ld hl, ClangorousSoulUsers
	jr .check_users

.not_quiver_dance
	cp SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	jp nz, .check_list
	call .GetUserSpecies
	push bc
	ld hl, ConfuseRayUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jp c, .not_sound
	ld hl, SweetKissUsers
	call GetSpeciesAndFormIndexFromHL
	jp c, .not_sound
	ld a, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	jp .check_list

.heal_bell
	call CheckUserIsAromatherapyUser
	jp c, .not_sound
	call CheckUserIsMagusRobeUser
	jp c, .not_sound
	ld a, HEAL_BELL
	jp .check_list

.fake_tears
	; Fake Tears' slot is a sound move only as Metal Sound
	call .GetUserSpecies
	ld hl, MetalSoundUsers
	call GetSpeciesAndFormIndexFromHL
	jp .done

.hydro_pump
	; Hydro Pump's slot is a sound move only as Eerie Spell or Clanging Scales
	call .GetUserSpecies
	push bc
	ld hl, EerieSpellUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .done
	ld hl, ClangingScalesUsers
.check_users
	call GetSpeciesAndFormIndexFromHL
	jr .done

.future_sight
	call .GetUserSpecies
	ld hl, BoomburstUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done

.infernal_parade
	; Infernal Parade's slot is a sound move only as Buzzy Buzz
	call .GetUserSpecies
	ld hl, BuzzyBuzzUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done

.fiery_dance
	; Fiery Dance's slot is a sound move only as Overdrive or Torch Song
	call .GetUserSpecies
	push bc
	ld hl, TorchSongUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .done
	ld hl, OverdriveUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done

.captivate
	; Captivate's slot is a sound move only as Eerie Impulse, also when it was
	; bounced with Magic Bounce
	call .GetUserSpecies
	call AdjustBattleMoveType.GetCaster
	ld hl, EerieImpulseUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done

.teleport
	; Go by the effect, so a Parting Shot bounced with Magic Bounce still counts
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_PARTING_SHOT
	jr nz, .not_sound
	scf
	jr .done

.roar
	; Roar's slot is a sound move, except as Spellbind
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_SPELLBIND
	jr z, .not_sound
	ld a, ROAR_SPELLBIND
	jr .check_list

.sing
	call .GetUserSpecies
	push bc
	ld hl, HypnosisUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .not_sound
	ld hl, SporeUsers
	call GetSpeciesAndFormIndexFromHL
	jr c, .not_sound
	ld a, SING_HYPNOSIS_SPORE
.check_list
	; Struggle has the same value as the end of the list
	cp STRUGGLE
	jr z, .not_sound
	ld hl, SoundMoves
	call IsInByteArray
	jr .done

.not_sound
	and a
.done
	pop bc
	pop de
	pop hl
	ret

.GetUserSpecies:
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ret

CheckMoveIsSoundForUser::
; Carry if move a is a sound move for the Pokemon whose turn it is. Works before
; the move is chosen, by briefly putting it in the user's move struct.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld e, a
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVarAddr
	ld d, [hl]
	ld [hl], e
	push hl
	push de ; d = the move that was there
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVarAddr
	ld d, [hl]
	push hl
	push de ; d = the effect that was there
	push hl
	push de
	call CheckUserMoveIsSound.GetUserSpecies
	pop de
	ld a, e
	push af
	call GetMoveVariantStats
	pop de ; d = move
	pop hl
	; CheckUserMoveIsSound tells Parting Shot (not Teleport's other variants) and
	; Spellbind by their effects
	ld [hl], EFFECT_NORMAL_HIT
	jr nc, .got_effect
	ld [hl], EFFECT_PARTING_SHOT
	ld a, d
	cp TELEPORT
	jr z, .teleport
	ld [hl], EFFECT_SPELLBIND
	jr .got_effect
.teleport
	push hl
	call CheckUserMoveIsSound.GetUserSpecies
	ld hl, PartingShotUsers
	call GetSpeciesAndFormIndexFromHL
	pop hl
	jr c, .got_effect
	ld [hl], EFFECT_COACHING
.got_effect
	call CheckUserMoveIsSound
	pop de
	pop hl
	ld [hl], d
	pop de
	pop hl
	ld [hl], d
	pop bc
	pop de
	pop hl
	ret

CheckThroatChopBlocksMove::
; Carry if the user can't use its current move because it's a sound move and the
; user was hit by Throat Chop. Prints a message if so. This also blocks sound
; moves called by another move.
	ldh a, [hBattleTurn]
	and a
	ld a, [wPlayerTauntCount]
	jr z, .got_count
	ld a, [wEnemyTauntCount]
.got_count
	and THROAT_CHOP_COUNT_MASK
	ret z
	call CheckUserMoveIsSound
	ret nc
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld [wNamedObjectIndex], a
	call GetMoveName
	call GetMoveUserSpeciesForm
	ld de, wStringBuffer1
	call AdjustMoveNameForSpecies
	ld hl, ThroatChoppedMoveText
	call StdBattleTextbox
	scf
	ret

CheckUserMoveIsMirrorShot::
; Carry if the user's current move is Octazooka's slot used as Mirror Shot
; or Throat Chop, Zap Cannon's slot used as Light of Ruin, or Hydro Pump's
; slot used as Eerie Spell or Clanging Scales (none is a bullet/launcher move, so Bulletproof doesn't block them and Mega Launcher doesn't boost
; them). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld de, MirrorShotUsers
	cp OCTAZOOKA_MIRROR_SHOT
	jr z, .octazooka
	cp HYDRO_PUMP_ARMOR_CANNON
	jr z, .hydro_pump
	ld de, LightOfRuinUsers
	cp ZAP_CANNON_LIGHT_OF_RUIN
	jr nz, .no
	jr .check_users
.hydro_pump
	ld hl, ClangingScalesUsers
	call CheckUserInList
	jr c, .done
	ld de, EerieSpellUsers
	jr .check_users
.octazooka
	call CheckUserIsThroatChopUser
	jr c, .done
.check_users
	push de
	call CheckUserMoveIsSound.GetUserSpecies
	pop hl
	call GetSpeciesAndFormIndexFromHL
	jr .done
.no
	and a
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserMoveIsWindVariant::
; Carry if the user's current move is AncientPower's slot used as Silver Wind
; or Ominous Wind, Petal Dance's slot used as Heat Wave, Acid's slot used as
; Air Cutter, Draining Kiss's slot used as Storm Front, or Venoshock's slot used
; as Gravel Storm (wind moves; see WindMoves). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp PETAL_DANCE_AEROBLAST
	jr z, .petal_dance
	cp ACID
	jr z, .acid
	cp DRAINING_KISS
	jr z, .draining_kiss
	cp VENOSHOCK
	jr z, .venoshock
	cp ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	jr nz, .no
	call CheckUserMoveIsSound.GetUserSpecies
	push bc
	ld hl, SilverWindUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	jr c, .done
	ld hl, OminousWindUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done
.petal_dance
	call CheckUserMoveIsSound.GetUserSpecies
	ld hl, HeatWaveUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done
.acid
	call CheckUserIsAirCutterUser
	jr .done
.draining_kiss
	call CheckUserIsStormFrontUser
	jr .done
.venoshock
	call CheckUserMoveIsSound.GetUserSpecies
	ld hl, GravelStormUsers
	call GetSpeciesAndFormIndexFromHL
	jr .done
.no
	and a
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserMoveIsPowder::
; Carry if the user's current move is a powder move. Sing is Spore (a powder
; move) for the Pokemon in SporeUsers. PoisonPowder is Poison Gas or Toxic Thread
; (not powder moves) for the Pokemon in PoisonGasUsers and ToxicThreadUsers.
; Thunder Wave is Stun Spore (a powder move) for the Pokemon in StunSporeUsers.
; Teleport is a powder move only as Fairy Dust, and Taunt only as Powder Dust.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	; go by the effect, so one bounced with Magic Bounce still counts
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FAIRY_DUST
	scf
	jr z, .done
	cp EFFECT_POWDER_DUST
	scf
	jr z, .done
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp POISONPOWDER_POISON_GAS
	jr z, .poisonpowder
	cp THUNDER_WAVE_GLARE_STUN_SPORE
	ld hl, StunSporeUsers
	jr z, .check_users
	cp SING_HYPNOSIS_SPORE
	jr nz, .check_list
	ld hl, SporeUsers
.check_users
	push hl
	call CheckUserMoveIsSound.GetUserSpecies
	pop hl
	call GetSpeciesAndFormIndexFromHL
	jr .done

.poisonpowder
	call CheckUserMoveIsSound.GetUserSpecies
	push bc
	ld hl, PoisonGasUsers
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop bc
	jr c, .no_powder
	ld hl, ToxicThreadUsers
	call GetSpeciesAndFormIndexFromHL
.no_powder
	ccf
	jr .done

.check_list
	ld hl, PowderMoves
	call IsInByteArray
.done
	pop bc
	pop de
	pop hl
	ret

GetPlayerMoveDisplayCategory::
; Category icon shown for the move in wPlayerMoveStruct. Seismic Toss is
; shown as a special move for Night Shade users (damage is unaffected, since
; both are level-based) and Mystic Fire as a physical one for Spirit Break
; users, like Mega Drain for Astonish users. Water
; Shuriken (Icicle Spear's slot), Chloroblast (Head Smash's) and Shell Trap (Counter's)
; are special. Expects the player's
; turn. Preserves bc and hl.
	push bc
	push hl
	ld a, [wPlayerMoveStruct + MOVE_ANIM]
	ld hl, NightShadeUsers
	lb de, SEISMIC_TOSS_NIGHT_SHADE, SPECIAL
	cp d
	jr z, .check
	ld hl, WaterShurikenUsers
	cp ICICLE_SPEAR
	jr z, .check
	ld hl, ChloroblastUsers
	cp HEAD_SMASH
	jr z, .check
	ld hl, ShellTrapUsers
	cp COUNTER
	jr z, .check
	ld hl, AstonishUsers
	ld e, PHYSICAL
	cp MEGA_DRAIN
	jr z, .check
	call GetSpiritBreakCategory
	jr nz, .keep
	ld a, [wPlayerMoveStruct + MOVE_ANIM]
	ld hl, SpiritBreakUsers
	cp MYSTIC_FIRE
	jr z, .check
	ld hl, ThroatChopUsers
.check
	push de
	push hl
	call CheckUserMoveIsSound.GetUserSpecies
	pop hl
	call GetSpeciesAndFormIndexFromHL
	pop de
	ld a, e
	jr c, .done
.keep
	ld a, [wPlayerMoveStruct + MOVE_CATEGORY]
.done
	pop hl
	pop bc
	ret

GetTempMonMoveCategory::
; a = category of [wCurMove] as shown for the Pokemon in wTempMon: special for
; Night Shade users' Seismic Toss, Water Shuriken users' Icicle Spear, Chloroblast
; users' Head Smash and Shell Trap users' Counter, physical for Spirit Break users' Mystic Fire, Throat Chop users'
; Octazooka, Astonish users' Mega Drain and Barb Barrage users' Infernal Parade.
; Blood Moon and Hydra Blast (Gigaton Hammer's slot) are special unless the
; physical/special split is off, and so is Defog (Minimize's slot), which is
; physical then.
; Preserves everything except a.
	push bc
	push de
	push af
	ld a, [wCurMove]
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr z, .gigaton_hammer
	cp MEGA_DRAIN
	jr z, .mega_drain
	cp MINIMIZE
	jr z, .minimize
	ld e, SPECIAL
	cp SEISMIC_TOSS_NIGHT_SHADE
	jr z, .check
	cp ICICLE_SPEAR
	jr z, .check
	cp HEAD_SMASH
	jr z, .check
	cp COUNTER
	jr z, .check
	; Stone Axe and Focus Punch, even with the physical/special split off
	ld e, PHYSICAL
	cp CEASELESS_EDGE_STONE_AXE
	jr z, .check
	; Barb Barrage: Poison is physical with the split off, too
	cp INFERNAL_PARADE_BITTER_MALICE
	jr z, .check
	call GetSpiritBreakCategory
	jr nz, .keep
.check
	push de
	call GetTempMonMoveVariant
	ld a, d
	pop de
	jr nc, .keep
	cp ELECTRIC ; Electroweb and Buzzy Buzz are special like the moves they replace
	jr z, .keep
	cp GROUND ; Headlong Rush is physical like Head Smash
	jr z, .keep
	cp STEEL ; Mirror Shot is special like Octazooka
	jr nz, .variant_category
	ld a, [wCurMove]
	cp OCTAZOOKA_MIRROR_SHOT
	jr z, .keep
.variant_category
	pop af
	ld a, e
	jr .done
.keep
	pop af
.done
	pop de
	pop bc
	ret

.mega_drain
	call GetTempMonMoveVariant
	jr nc, .keep
	ld a, d
	cp GHOST ; Bouncy Bubble is special like Mega Drain
	jr nz, .keep
	ld e, PHYSICAL
	jr .variant_category

.minimize
	call GetTempMonMoveVariant
	jr nc, .keep
	ld a, d
	cp POISON ; Baneful Bunker is a status move like Minimize
	jr z, .keep
	ld e, SPECIAL
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	jr nz, .variant_category
	ld e, PHYSICAL
	jr .variant_category

.gigaton_hammer
	call GetTempMonMoveVariant
	jr nc, .keep
	ld a, d
	and a ; cp NORMAL
	jr z, .weaker_special
	cp DRAGON
	jr nz, .keep
.weaker_special
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	jr z, .keep
	ld e, SPECIAL
	jr .variant_category

GetUserMoveFixedCategory::
; Like GetMoveFixedCategory, but for the Pokemon whose turn it is: Minimize isn't a
; status move for Defog users. Works before the move is chosen.
	cp MINIMIZE
	jmp nz, GetMoveFixedCategory
	call CheckUserMoveIsSound.GetUserSpecies
	ld a, MINIMIZE
	call GetMoveVariantStats
	ld a, STATUS
	ret nc
	ld a, d
	cp POISON ; Baneful Bunker
	ld a, STATUS
	ret z
	ld a, SPECIAL
	ret

GetSpiritBreakCategory:
; input: a = move
; output: z and e = PHYSICAL if the move is Mystic Fire or Octazooka's slot
; (Throat Chop) and the physical/special
; split is on (with it off, Fairy and Dark moves are special like Fire and Water
; ones)
	cp OCTAZOOKA_MIRROR_SHOT
	jr z, .ok
	cp MYSTIC_FIRE
	ret nz
.ok
	ld e, PHYSICAL
	ld a, [wInitialOptions]
	cpl
	bit PSS_OPT, a
	ret

GetTempMonMoveVariant::
; Variant of [wCurMove] for the Pokemon in wTempMon (carry if any; d = type,
; e = accuracy or 0). Preserves bc and hl.
	push bc
	ld a, [wTempMonSpecies]
	ld c, a
	ld a, [wTempMonForm]
	ld b, a
	ld a, [wCurMove]
	call GetMoveVariantStats
	pop bc
	ret

CheckTempMonIsShackleShotUser::
; Carry if the Pokemon in wTempMon is a Shackle Shot user. Preserves de.
	ld a, [wTempMonSpecies]
	ld c, a
	ld a, [wTempMonForm]
	ld b, a
	ld hl, ShackleShotUsers
	jmp GetSpeciesAndFormIndexFromHL

GetOpponentSpeciesForm:
; output: c = species, b = form of the opponent of the current turn
	ld hl, wBattleMonSpecies
	call GetOpponentMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ret

AdjustUserMoveName::
; AdjustMoveNameForSpecies for the active Pokemon whose turn it is (unlike with
; GetMoveUserSpeciesForm, never the one that cast Future Sight).
; input: [wNamedObjectIndex] = move, [wStringBuffer1] = move name
	call CheckUserMoveIsSound.GetUserSpecies
	ld de, wStringBuffer1
	jr AdjustMoveNameForSpecies

AdjustBouncedMoveName::
; AdjustMoveNameForSpecies for a move being bounced back (the Pokemon that used
; it is now the opponent).
; input: [wNamedObjectIndex] = move, [wStringBuffer1] = move name
	call GetOpponentSpeciesForm
	ld de, wStringBuffer1
	jr AdjustMoveNameForSpecies

AdjustCurPartyMonMoveName::
; AdjustMoveNameForSpecies for the Pokemon at wCurPartyMon.
; input: [wNamedObjectIndex] = move, de = buffer holding the move name
	push de
	ld a, [wCurPartyMon]
	ld hl, wPartyMon1IsEgg
	call GetPartyLocation
	ld a, [hl]
	and SPECIESFORM_MASK
	ld b, a
	ld de, MON_SPECIES - MON_FORM
	add hl, de
	ld c, [hl]
	pop de
	; fallthrough
AdjustMoveNameForSpecies::
; Some moves are shown under a different name depending on the Pokemon using
; them (see MoveNameVariants). This only changes the displayed name; the move
; itself is unchanged.
; input: [wNamedObjectIndex] = move, c = species, b = form,
;        de = buffer holding the move name
; output: name at de replaced if applicable
; Preserves hl and de (callers keep a screen position / the name buffer in them).
	push hl
	push de
	call .Adjust
	pop de
	pop hl
	ret

.Adjust:
	ld a, [wNamedObjectIndex]
	cp HEALINGLIGHT
	jr z, .HealingLight
	push de
	push bc
	ld hl, MoveNameVariants
.next
	ld a, [hl]
	and a
	jr z, .done
	ld a, [wNamedObjectIndex]
	cp [hl]
	jr z, .try
.skip
	ld de, MOVE_NAME_VARIANT_SIZE
	add hl, de
	jr .next

.try
	push hl
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call GetSpeciesAndFormIndexFromHL ; clobbers bc
	pop hl
	pop bc
	push bc
	jr nc, .skip
	; found: hl = variant entry
	inc hl
	inc hl
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop bc
	pop de
.copy
	ld a, BANK("Move Variant Names")
	call GetFarByte
	inc hl
	ld [de], a
	inc de
	cp '@'
	jr nz, .copy
	ret

.done
	pop bc
	pop de
	ret

.HealingLight:
	call GetHealingLightVariant
	ld hl, MoveNameVariants.MorningSun
	and a
	jr z, .copy
	ld hl, MoveNameVariants.Moonlight
	dec a
	jr z, .copy
	ld hl, MoveNameVariants.Synthesis
	jr .copy

MoveNameVariants:
; move, Pokemon that use the variant, displayed name. First match wins.
	db METRO_TRANSFORM
	dw TransformUsers, .Transform
	db SING_HYPNOSIS_SPORE
	dw HypnosisUsers, .Hypnosis
	db SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	dw ConfuseRayUsers, .ConfuseRay
	db SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	dw SweetKissUsers, .SweetKiss
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw IronDefenseUsers, .IronDefense
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw AcidArmorUsers, .AcidArmor
	db BARRIER_IRON_DEFENSE_ACID_ARMOR
	dw CottonGuardUsers, .CottonGuard
	db TACKLE_SCRATCH
	dw ScratchUsers, .Scratch
	db TACKLE_SCRATCH
	dw PoundUsers, .Pound
	db FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	dw CometPunchUsers, .CometPunch
	db FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	dw FuryAttackUsers, .FuryAttack
	db DEFENSE_CURL_WITHDRAW_HARDEN
	dw WithdrawUsers, .Withdraw
	db DEFENSE_CURL_WITHDRAW_HARDEN
	dw HardenUsers, .Harden
	db GROWTH_WORK_UP
	dw WorkUpUsers, .WorkUp
	db CEASELESS_EDGE_STONE_AXE
	dw StoneAxeUsers, .StoneAxe
	db CEASELESS_EDGE_STONE_AXE
	dw FocusPunchUsers, .FocusPunch
	db SCARY_FACE_STRING_SHOT
	dw StringShotUsers, .StringShot
	db MEAN_LOOK_SPIDER_WEB
	dw SpiderWebUsers, .SpiderWeb
	db OVERHEAT_LEAF_DRACO
	dw DracoMeteorUsers, .DracoMeteor
	db OVERHEAT_LEAF_DRACO
	dw LeafStormUsers, .LeafStorm
	db THUNDER_WAVE_GLARE_STUN_SPORE
	dw GlareUsers, .Glare
	db SING_HYPNOSIS_SPORE
	dw SporeUsers, .Spore
	db SING_HYPNOSIS_SPORE
	dw GrassWhistleUsers, .GrassWhistle
	db SMOKESCREEN_FLASH
	dw FlashUsers, .Flash
	db SEISMIC_TOSS_NIGHT_SHADE
	dw NightShadeUsers, .NightShade
	db AGILITY_ROCK_POLISH
	dw RockPolishUsers, .RockPolish
	db FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	dw MeteorShowerUsers, .MeteorShower
	db FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	dw BoomburstUsers, .Boomburst
	db DIG_PHANTOM_FORCE_DIVE
	dw PhantomForceUsers, .PhantomForce
	db DIG_PHANTOM_FORCE_DIVE
	dw DiveUsers, .Dive
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw HornLeechUsers, .HornLeech
	db OCTAZOOKA_MIRROR_SHOT
	dw MirrorShotUsers, .MirrorShot
	db OCTAZOOKA_MIRROR_SHOT
	dw ThroatChopUsers, .ThroatChop
	db FRESH_SNACK_RECOVER
	dw MilkDrinkUsers, .MilkDrink
	db FRESH_SNACK_RECOVER
	dw FreshSnackUsers, .Softboiled
	db BONEMERANG_DRAGON_DARTS
	dw DragonDartsUsers, .DragonDarts
	db DRAGON_PULSE_POLLEN_PUFF
	dw PollenPuffUsers, .PollenPuff
	db STEEL_WING_PSYSHIELD_BASH
	dw PsyshieldBashUsers, .PsyshieldBash
	db FLAME_CHARGE_ESPER_WING
	dw EsperWingUsers, .EsperWing
	db FLAME_CHARGE_ESPER_WING
	dw TrailblazeUsers, .Trailblaze
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw LeafBladeUsers, .LeafBlade
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw MeteorMashUsers, .MeteorMash
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw RagingBullUsers, .RagingBull
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw PlasmaFistsUsers, .PlasmaFists
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw DragonHammerUsers, .DragonHammer
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw ShadowBoneUsers, .ShadowBone
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw ShackleShotUsers, .ShackleShot
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw AquaCutterUsers, .AquaCutter
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw TripleArrowsUsers, .TripleArrows
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw HighHorsepowerUsers, .HighHorsepower
	db PETAL_DANCE_AEROBLAST
	dw AeroblastUsers, .Aeroblast
	db PETAL_DANCE_AEROBLAST
	dw HeatWaveUsers, .HeatWave
	db HYDRO_PUMP_ARMOR_CANNON
	dw ArmorCannonUsers, .ArmorCannon
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw BitterBladeUsers, .BitterBlade
	db POWER_WHIP_WOOD_HAMMER
	dw WoodHammerUsers, .WoodHammer
	db POWER_WHIP_WOOD_HAMMER
	dw MegahornUsers, .Megahorn
	db POWER_WHIP_WOOD_HAMMER
	dw SacredFireUsers, .SacredFire
	db FIRE_PUNCH_FIRE_FANG
	dw ElemFangUsers, .FireFang
	db ICE_PUNCH_ICE_FANG
	dw ElemFangUsers, .IceFang
	db THUNDERPUNCH_THUNDER_FANG
	dw ElemFangUsers, .ThunderFang
	db INFERNAL_PARADE_BITTER_MALICE
	dw BitterMaliceUsers, .BitterMalice
	db FIRE_SPIN_INFESTATION
	dw InfestationUsers, .Infestation
	db ROCK_THROW_VINE_WHIP
	dw VineWhipUsers, .VineWhip
	db FLARE_BLITZ_WAVE_CRASH
	dw WaveCrashUsers, .WaveCrash
	db FLARE_BLITZ_WAVE_CRASH
	dw VoltTackleUsers, .VoltTackle
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw LuminaCrashUsers, .LuminaCrash
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw OverdriveUsers, .Overdrive
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw TorchSongUsers, .TorchSong
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw ChillingWaterUsers, .ChillingWater
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw MeteorAssaultUsers, .MeteorAssault
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw RockWreckerUsers, .RockWrecker
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw BloodMoonUsers, .BloodMoon
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw HydraBlastUsers, .HydraBlast
	db ICE_SHARD_BULLET_PUNCH
	dw BulletPunchUsers, .BulletPunch
	db ICE_SHARD_BULLET_PUNCH
	dw AccelerockUsers, .Accelerock
	db SHADOW_SNEAK_MACH_PUNCH
	dw MachPunchUsers, .MachPunch
	db IRON_HEAD_HYPER_FANG
	dw HyperFangUsers, .HyperFang
	db FAKE_TEARS_METAL_SOUND
	dw MetalSoundUsers, .MetalSound
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw VictoryDanceUsers, .VictoryDance
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw NoRetreatUsers, .NoRetreat
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw WyvernCryUsers, .WyvernCry
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw DragonCheerUsers, .DragonCheer
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw ShiftGearUsers, .ShiftGear
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw ClangorousSoulUsers, .ClangorousSoul
	db QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	dw TailGlowUsers, .TailGlow
	db AMNESIA
	dw SpellbindUsers, .SpellWard
	db ROOST
	dw SpellbindUsers, .ArcaneBloom
	db FORESIGHT
	dw AuroraVeilUsers, .AuroraVeil
	db MUD_SLAP_TWIN_BEAM
	dw TwinBeamUsers, .TwinBeam
	db POISONPOWDER_POISON_GAS
	dw PoisonGasUsers, .PoisonGas
	db POISONPOWDER_POISON_GAS
	dw ToxicThreadUsers, .ToxicThread
	db ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	dw SilverWindUsers, .SilverWind
	db ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	dw OminousWindUsers, .OminousWind
	db STOMP_DIRE_CLAW
	dw DireClawUsers, .DireClaw
	db GIGA_DRAIN_PARABOLIC_CHARGE
	dw ParabolicChargeUsers, .ParabolicCharge
	db ZAP_CANNON_LIGHT_OF_RUIN
	dw LightOfRuinUsers, .LightOfRuin
	db ROAR_SPELLBIND
	dw SpellbindUsers, .Spellbind
	db SCALD
	dw ScorchingSandsUsers, .ScorchingSands
	db MYSTIC_FIRE
	dw SpiritBreakUsers, .SpiritBreak
	db POWER_GEM
	dw FieryWrathUsers, .FieryWrath
	db POWER_GEM
	dw RevelationDanceUsers, .RevelationDance
	db WING_ATTACK
	dw CovetUsers, .Covet
	db PSYSHOCK
	dw NightDazeUsers, .NightDaze
	db STRANGE_STEAM
	dw FreezingGlareUsers, .FreezingGlare
	db STRANGE_STEAM
	dw ShellSideArmUsers, .ShellSideArm
	db PLAY_ROUGH
	dw ThunderKickUsers, .ThunderKick
	db DIZZY_PUNCH
	dw TropKickUsers, .TropKick
	db DIZZY_PUNCH
	dw DragonRushUsers, .DragonRush
	db ICICLE_CRASH
	dw BlazeKickUsers, .BlazeKick
	db AQUA_TAIL
	dw MountainGaleUsers, .MountainGale
	db EMBER
	dw PowderSnowUsers, .PowderSnow
	db LICK
	dw PikachuPartnerMoveUsers, .ZippyZap
	db DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	dw PikachuPartnerMoveUsers, .FloatyFall
	db FLASH_CANNON
	dw EeveePartnerMoveUsers, .FreezyFrost
	db POWER_GEM
	dw BelleFreezyFrostUsers, .FreezyFrost
	db FLASH_CANNON
	dw PikachuPartnerMoveUsers, .SplishySplash
	db MEGA_DRAIN
	dw BouncyBubbleUsers, .BouncyBubble
	db INFERNAL_PARADE_BITTER_MALICE
	dw BuzzyBuzzUsers, .BuzzyBuzz
	db LOW_KICK
	dw EeveePartnerMoveUsers, .SizzlySlide
	db EXTRASENSORY
	dw GlitzyGlowUsers, .GlitzyGlow
	db AIR_SLASH
	dw BaddyBadUsers, .BaddyBad
	db CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	dw EeveePartnerMoveUsers, .SappySeed
	db STRANGE_STEAM
	dw SparklySwirlUsers, .SparklySwirl
	db AURA_SPHERE
	dw EeveePartnerMoveUsers, .RegalBurst
	db TELEPORT
	dw PartingShotUsers, .PartingShot
	db TELEPORT
	dw CoachingUsers, .Coaching
	db TELEPORT
	dw ChillyReceptionUsers, .ChillyReception
	db TELEPORT
	dw FairyDustUsers, .FairyDust
	db TAUNT
	dw PowderDustUsers, .PowderDust
	db MINIMIZE
	dw DefogUsers, .Defog
	db THUNDER_WAVE_GLARE_STUN_SPORE
	dw StunSporeUsers, .StunSpore
	db DOUBLE_SLAP_PIN_MISSILE
	dw PinMissileUsers, .PinMissile
	db DOUBLE_SLAP_PIN_MISSILE
	dw TailSlapUsers, .TailSlap
	db DOUBLE_KICK
	dw TripleKickUsers, .TripleKick
	db BUG_BITE
	dw FlipTurnUsers, .FlipTurn
	db BUG_BITE
	dw PluckUsers, .Pluck
	db FAKE_OUT
	dw FirstImpressionUsers, .FirstImpression
	db FOUL_PLAY
	dw BodyPressUsers, .BodyPress
	db TRICK
	dw StrengthSapUsers, .StrengthSap
	db BELLY_DRUM
	dw PowerTrickUsers, .PowerTrick
	db SHELL_SMASH
	dw GrudgeUsers, .Grudge
	db DAZZLE
	dw SeanceUsers, .Seance
	db STICKY_WEB
	dw MyceliumTrapUsers, .MyceliumTrap
	db SUNNY_DAY
	dw TwilightNightUsers, .TwilightNight
	db MOONBLAST
	dw BoilUsers, .Boil
	db FLAMETHROWER
	dw FreezeDryUsers, .FreezeDry
	db EXTRASENSORY
	dw SteelEaterUsers, .SteelEater
	db DREAM_EATER
	dw CrystalBoltUsers, .CrystalBolt
	db DRAINING_KISS
	dw StormFrontUsers, .StormFront
	db HI_JUMP_KICK
	dw DragonTailUsers, .DragonTail
	db HI_JUMP_KICK
	dw SupercellSlamUsers, .SupercellSlam
	db BUBBLE_BEAM
	dw LaughingGasUsers, .LaughingGas
	db WATER_PULSE
	dw TerrainPulseUsers, .TerrainPulse
	db WILD_CHARGE
	dw RageFistUsers, .RageFist
	db CAPTIVATE
	dw EerieImpulseUsers, .EerieImpulse
	db BULK_UP
	dw CoilUsers, .Coil
	db GROWL
	dw NobleRoarUsers, .NobleRoar
	db CHARM
	dw FeatherDanceUsers, .FeatherDance
	db TAILWIND
	dw MagnetRiseUsers, .MagnetRise
	db MYSTIC_FIRE
	dw ElectrowebUsers, .Electroweb
	db HEAL_BELL
	dw AromatherapyUsers, .Aromatherapy
	db HEAL_BELL
	dw MagusRobeUsers, .MagusRobe
	db FEINT_ATTACK
	dw FlowerTrickUsers, .FlowerTrick
	db RAGE
	dw KowtowCleaveUsers, .KowtowCleave
	db RAGE
	dw DarkestLariatUsers, .DarkestLariat
	db RAGE
	dw VikingCleaveUsers, .VikingCleave
	db RAGE
	dw SacredSwordUsers, .SacredSword
	db BUG_BUZZ
	dw SparklingAriaUsers, .SparklingAria
	db LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	dw DrumBeatingUsers, .DrumBeating
	db ICICLE_SPEAR
	dw WaterShurikenUsers, .WaterShuriken
	db ACID
	dw AirCutterUsers, .AirCutter
	db HYDRO_PUMP_ARMOR_CANNON
	dw EerieSpellUsers, .EerieSpell
	db HYDRO_PUMP_ARMOR_CANNON
	dw ClangingScalesUsers, .ClangingScales
	db DRAGON_RAGE
	dw SonicBoomUsers, .SonicBoom
	db DRAGON_RAGE
	dw PsywaveUsers, .Psywave
	db PSYCHO_CUT
	dw PsychicFangsUsers, .PsychicFangs
	db SPARK
	dw CrossPoisonUsers, .CrossPoison
	db CLOSE_COMBAT
	dw GlaiveRushUsers, .GlaiveRush
	db EXTREMESPEED
	dw SuperpowerUsers, .Superpower
	db MEGA_DRAIN
	dw AstonishUsers, .Astonish
	db PECK
	dw BranchPokeUsers, .BranchPoke
	db HEAD_SMASH
	dw ChloroblastUsers, .Chloroblast
	db HEAD_SMASH
	dw HeadlongRushUsers, .HeadlongRush
	db SUPER_FANG
	dw SolarBladeUsers, .SolarBlade
	db INFERNAL_PARADE_BITTER_MALICE
	dw BarbBarrageUsers, .BarbBarrage
	db GIGA_IMPACT
	dw HyperDrillUsers, .HyperDrill
	db BONEMERANG_DRAGON_DARTS
	dw GravAppleUsers, .GravApple
	db EARTH_POWER
	dw AppleAcidUsers, .AppleAcid
	db KARATE_CHOP
	dw PoisonTailUsers, .PoisonTail
	db MAGNITUDE
	dw BulletSeedUsers, .BulletSeed
	db RAZOR_LEAF
	dw ScaleShotUsers, .ScaleShot
	db MINIMIZE
	dw BanefulBunkerUsers, .BanefulBunker
	db COUNTER
	dw ShellTrapUsers, .ShellTrap
	db VENOSHOCK
	dw GravelStormUsers, .GravelStorm
	db WRAP
	dw MortalSpinUsers, .MortalSpin
	db 0

; The names are in a section of their own because "Move Variants" has no room for
; them.
PUSHS
SECTION "Move Variant Names", ROMX
MoveNameVariants.Transform:   db "Transform@"
MoveNameVariants.Hypnosis:    db "Hypnosis@"
MoveNameVariants.ConfuseRay:  db "Confuse Ray@"
MoveNameVariants.SweetKiss:   db "Sweet Kiss@"
MoveNameVariants.IronDefense: db "Iron Defense@"
MoveNameVariants.AcidArmor:   db "Acid Armor@"
MoveNameVariants.Scratch:     db "Scratch@"
MoveNameVariants.Pound:       db "Pound@"
MoveNameVariants.FuryAttack:  db "Fury Attack@"
MoveNameVariants.CometPunch:  db "Comet Punch@"
MoveNameVariants.Withdraw:    db "Withdraw@"
MoveNameVariants.Harden:      db "Harden@"
MoveNameVariants.WorkUp:      db "Work Up@"
MoveNameVariants.StoneAxe:    db "Stone Axe@"
MoveNameVariants.StringShot:  db "String Shot@"
MoveNameVariants.ToxicThread: db "Toxic Thread@"
MoveNameVariants.SpiderWeb:   db "Spider Web@"
MoveNameVariants.DracoMeteor: db "Draco Meteor@"
MoveNameVariants.LeafStorm:   db "Leaf Storm@"
MoveNameVariants.Glare:       db "Glare@"
MoveNameVariants.Spore:       db "Spore@"
MoveNameVariants.GrassWhistle: db "GrassWhistle@"
MoveNameVariants.Flash:       db "Flash@"
MoveNameVariants.NightShade:  db "Night Shade@"
MoveNameVariants.RockPolish:  db "Rock Polish@"
MoveNameVariants.MeteorShower: db "MeteorShower@"
MoveNameVariants.Boomburst:   db "Boomburst@"
MoveNameVariants.PhantomForce: db "PhantomForce@"
MoveNameVariants.Dive:        db "Dive@"
MoveNameVariants.HornLeech:   db "Horn Leech@"
MoveNameVariants.MirrorShot:  db "Mirror Shot@"
MoveNameVariants.ThroatChop:  db "Throat Chop@"
MoveNameVariants.MilkDrink:   db "Milk Drink@"
MoveNameVariants.Softboiled:  db "Softboiled@"
MoveNameVariants.DragonDarts: db "Dragon Darts@"
MoveNameVariants.PollenPuff:  db "Pollen Puff@"
MoveNameVariants.PsyshieldBash: db "Psyshld Bash@"
MoveNameVariants.EsperWing:   db "Esper Wing@"
MoveNameVariants.Trailblaze:  db "Trailblaze@"
MoveNameVariants.WoodHammer:  db "Wood Hammer@"
MoveNameVariants.Megahorn:    db "Megahorn@"
MoveNameVariants.LeafBlade:   db "Leaf Blade@"
MoveNameVariants.MeteorMash:  db "Meteor Mash@"
MoveNameVariants.RagingBull:  db "Raging Bull@"
MoveNameVariants.PlasmaFists: db "PlasmaFists@"
MoveNameVariants.DragonHammer: db "DragonHammer@"
MoveNameVariants.FlowerTrick: db "FlowerTrick@"
MoveNameVariants.KowtowCleave: db "KowtowCleave@"
MoveNameVariants.DarkestLariat: db "DarkstLariat@"
MoveNameVariants.SparklingAria: db "Sparkle Aria@"
MoveNameVariants.DrumBeating: db "Drum Beating@"
MoveNameVariants.WaterShuriken: db "Water Star@" ; shown under this name
MoveNameVariants.AirCutter:   db "Air Cutter@"
MoveNameVariants.ShadowBone:  db "Shadow Bone@"
MoveNameVariants.ShackleShot: db "Shackle Shot@"
MoveNameVariants.AquaCutter:  db "Aqua Cutter@"
MoveNameVariants.TripleArrows: db "TripleArrows@"
MoveNameVariants.HighHorsepower: db "HiHorsePower@"
MoveNameVariants.ArmorCannon: db "Armor Cannon@"
MoveNameVariants.Boil:        db "Boil@"
MoveNameVariants.FreezeDry:   db "Freeze-Dry@"
MoveNameVariants.SteelEater:  db "Steel Eater@"
MoveNameVariants.CrystalBolt: db "Crystal Bolt@"
MoveNameVariants.StormFront:  db "Storm Front@"
MoveNameVariants.DragonTail:  db "Dragon Tail@"
MoveNameVariants.SupercellSlam: db "SupercelSlam@"
MoveNameVariants.LaughingGas: db "Laughing Gas@"
MoveNameVariants.TerrainPulse: db "TerrainPulse@"
MoveNameVariants.EerieSpell:  db "Eerie Spell@"
MoveNameVariants.BitterBlade: db "Bitter Blade@"
MoveNameVariants.FireFang:    db "Fire Fang@"
MoveNameVariants.MorningSun:  db "Morning Sun@"
MoveNameVariants.Moonlight:   db "Moonlight@"
MoveNameVariants.Synthesis:   db "Synthesis@"
MoveNameVariants.IceFang:     db "Ice Fang@"
MoveNameVariants.ThunderFang: db "Thunder Fang@"
MoveNameVariants.BitterMalice: db "BitterMalice@"
MoveNameVariants.Infestation: db "Infestation@"
MoveNameVariants.VineWhip:    db "Vine Whip@"
MoveNameVariants.WaveCrash:   db "Wave Crash@"
MoveNameVariants.VoltTackle:  db "Volt Tackle@"
MoveNameVariants.LuminaCrash: db "Lumina Crash@"
MoveNameVariants.Overdrive:   db "Overdrive@"
MoveNameVariants.TorchSong:   db "Torch Song@"
MoveNameVariants.ChillingWater: db "Chill Water@"
MoveNameVariants.ScorchingSands: db "Scorch Sands@"
MoveNameVariants.SpiritBreak: db "Spirit Break@"
MoveNameVariants.FieryWrath:  db "Fiery Wrath@"
MoveNameVariants.RevelationDance: db "Reveal Dance@"
MoveNameVariants.Covet:       db "Covet@"
MoveNameVariants.NightDaze:   db "Night Daze@"
MoveNameVariants.FreezingGlare: db "Freeze Glare@"
MoveNameVariants.ShellSideArm: db "ShellSideArm@"
MoveNameVariants.ThunderKick: db "Thunder Kick@"
MoveNameVariants.TropKick:    db "Trop Kick@"
MoveNameVariants.DragonRush:  db "Dragon Rush@"
MoveNameVariants.BlazeKick:   db "Blaze Kick@"
MoveNameVariants.MountainGale: db "MountainGale@"
MoveNameVariants.PowderSnow:  db "Powder Snow@"
MoveNameVariants.ZippyZap: db "Zippy Zap@"
MoveNameVariants.FloatyFall: db "Floaty Fall@"
MoveNameVariants.SplishySplash: db "SplishSplash@"
MoveNameVariants.BouncyBubble: db "BouncyBubble@"
MoveNameVariants.BuzzyBuzz: db "Buzzy Buzz@"
MoveNameVariants.SizzlySlide: db "Sizzly Slide@"
MoveNameVariants.GlitzyGlow: db "Glitzy Glow@"
MoveNameVariants.BaddyBad: db "Baddy Bad@"
MoveNameVariants.SappySeed: db "Sappy Seed@"
MoveNameVariants.FreezyFrost: db "Freezy Frost@"
MoveNameVariants.SparklySwirl: db "SparklySwirl@"
MoveNameVariants.RegalBurst:  db "Regal Burst@"
MoveNameVariants.PartingShot: db "Parting Shot@"
MoveNameVariants.Coaching:    db "Coaching@"
MoveNameVariants.ChillyReception: db "ChillyRecept@"
MoveNameVariants.FairyDust:   db "Fairy Dust@"
MoveNameVariants.PowderDust:  db "Powder Dust@"
MoveNameVariants.Defog:       db "Defog@"
MoveNameVariants.StunSpore:   db "Stun Spore@"
MoveNameVariants.PinMissile:  db "Pin Missile@"
MoveNameVariants.TailSlap:    db "Tail Slap@"
MoveNameVariants.TripleKick:  db "Triple Kick@"
MoveNameVariants.FlipTurn:    db "Flip Turn@"
MoveNameVariants.Pluck:       db "Pluck@"
MoveNameVariants.FirstImpression: db "FirstImpress@"
MoveNameVariants.BodyPress:   db "Body Press@"
MoveNameVariants.StrengthSap: db "Strength Sap@"
MoveNameVariants.PowerTrick:  db "Power Trick@"
MoveNameVariants.Grudge:      db "Grudge@"
MoveNameVariants.Seance:      db "Séance@"
MoveNameVariants.MyceliumTrap: db "MyceliumTrap@"
MoveNameVariants.TwilightNight: db "TwilightNite@"
MoveNameVariants.EerieImpulse: db "EerieImpulse@"
MoveNameVariants.CottonGuard: db "Cotton Guard@"
MoveNameVariants.TailGlow:    db "Tail Glow@"
MoveNameVariants.HeatWave:    db "Heat Wave@"
MoveNameVariants.FocusPunch:  db "Focus Punch@"
MoveNameVariants.SpellWard:   db "Spell Ward@"
MoveNameVariants.ArcaneBloom: db "Arcane Bloom@"
MoveNameVariants.AuroraVeil:  db "Aurora Veil@"
MoveNameVariants.Coil:        db "Coil@"
MoveNameVariants.NobleRoar:   db "Noble Roar@"
MoveNameVariants.FeatherDance: db "FeatherDance@"
MoveNameVariants.MagnetRise:  db "Magnet Rise@"
MoveNameVariants.Electroweb:  db "Electroweb@"
MoveNameVariants.Aromatherapy: db "Aromatherapy@"
MoveNameVariants.MagusRobe:   db "Magus Robe@"
MoveNameVariants.MeteorAssault: db "MeteorAssult@"
MoveNameVariants.RockWrecker: db "Rock Wrecker@"
MoveNameVariants.BloodMoon:   db "Blood Moon@"
MoveNameVariants.HydraBlast:  db "Hydra Blast@"
MoveNameVariants.VikingCleave: db "VikingCleave@"
MoveNameVariants.SacredSword: db "Sacred Sword@"
MoveNameVariants.RageFist:    db "Rage Fist@"
MoveNameVariants.BulletPunch: db "Bullet Punch@"
MoveNameVariants.Accelerock:  db "Accelerock@"
MoveNameVariants.MachPunch:   db "Mach Punch@"
MoveNameVariants.HyperFang:   db "Hyper Fang@"
MoveNameVariants.MetalSound:  db "Metal Sound@"
MoveNameVariants.VictoryDance: db "VictoryDance@"
MoveNameVariants.NoRetreat:   db "No Retreat@"
MoveNameVariants.WyvernCry:   db "Wyvern Cry@"
MoveNameVariants.DragonCheer: db "Dragon Cheer@"
MoveNameVariants.ShiftGear:   db "Shift Gear@"
MoveNameVariants.ClangorousSoul: db "Clangor Soul@"
MoveNameVariants.ClangingScales: db "Clang Scales@"
MoveNameVariants.TwinBeam:    db "Twin Beam@"
MoveNameVariants.PoisonGas:   db "Poison Gas@"
MoveNameVariants.SilverWind:  db "Silver Wind@"
MoveNameVariants.OminousWind: db "Ominous Wind@"
MoveNameVariants.DireClaw:    db "Dire Claw@"
MoveNameVariants.ParabolicCharge: db "ParabolicZap@"
MoveNameVariants.LightOfRuin: db "LightofRuin@"
MoveNameVariants.SacredFire:  db "Sacred Fire@"
MoveNameVariants.Aeroblast:   db "Aeroblast@"
MoveNameVariants.Spellbind:   db "Spellbind@"
MoveNameVariants.SonicBoom:   db "Sonic Boom@"
MoveNameVariants.Psywave:     db "Psywave@"
MoveNameVariants.PsychicFangs: db "PsychicFangs@"
MoveNameVariants.GlaiveRush:  db "Glaive Rush@"
MoveNameVariants.Superpower:  db "Superpower@"
MoveNameVariants.CrossPoison: db "Cross Poison@"
MoveNameVariants.Astonish:    db "Astonish@"
MoveNameVariants.BranchPoke:  db "Branch Poke@"
MoveNameVariants.Chloroblast: db "Chloroblast@"
MoveNameVariants.HeadlongRush: db "HeadlongRush@"
MoveNameVariants.SolarBlade:  db "Solar Blade@"
MoveNameVariants.BarbBarrage: db "Barb Barrage@"
MoveNameVariants.HyperDrill:  db "Hyper Drill@"
MoveNameVariants.GravApple:   db "Grav Apple@"
MoveNameVariants.AppleAcid:   db "Apple Acid@"
MoveNameVariants.PoisonTail:  db "Poison Tail@"
MoveNameVariants.GravelStorm: db "Gravel Storm@"
MoveNameVariants.BulletSeed:  db "Bullet Seed@"
MoveNameVariants.ScaleShot:   db "Scale Shot@"
MoveNameVariants.MortalSpin:  db "Mortal Spin@"
MoveNameVariants.BanefulBunker: db "Bane Bunker@"
MoveNameVariants.ShellTrap:   db "Shell Trap@"
POPS

GetMetronomeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Metronome, 1 Transform.
	ld hl, TransformUsers
	jmp GetListMovesFormIndex

GetFutureSightFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Future Sight, 1 Meteor Shower,
; 2 Boomburst.
	ld hl, MeteorShowerUsers
	ld de, BoomburstUsers
	jmp GetTwoListMovesFormIndex

CheckUserIsMeteorShowerUser::
; Carry if the Pokemon that cast (or is applying) Future Sight is a Meteor
; Shower user. Preserves bc, de and hl.
	push hl
	ld hl, MeteorShowerUsers
	jmp _CheckMoveUserInList

GetDigFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dig, 1 Phantom Force, 2 Dive.
	ld hl, PhantomForceUsers
	ld de, DiveUsers
	jmp GetTwoListMovesFormIndex

GetBarrierFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Barrier, 1 Iron Defense, 2 Acid Armor,
; 3 Cotton Guard.
	ld hl, IronDefenseUsers
	ld de, AcidArmorUsers
	call GetTwoListMovesFormIndex
	and a
	ret nz
	ld hl, CottonGuardUsers
	call GetListMovesFormIndex
	and a
	ret z
	ld a, 3
	ret


GetDrillPeckFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Drill Peck, 1 Leaf Blade,
; 2 Meteor Mash, 3 Raging Bull, 4 Plasma Fists, 5 Dragon Hammer.
	ld hl, DragonHammerUsers
	call GetListMovesFormIndex
	and a
	ld a, 5
	ret nz
	ld hl, PlasmaFistsUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, RagingBullUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, MeteorMashUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, LeafBladeUsers
	jmp GetListMovesFormIndex

GetLeechLifeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Leech Life, 1 Horn Leech,
; 2 Bitter Blade, 3 Drum Beating.
	ld hl, HornLeechUsers
	ld de, BitterBladeUsers
	call GetTwoListMovesFormIndex
	and a
	ret nz
	ld hl, DrumBeatingUsers
	call GetListMovesFormIndex
	and a
	ret z
	ld a, 3
	ret

GetHydroPumpFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Hydro Pump, 1 Armor Cannon,
; 2 Eerie Spell, 3 Clanging Scales.
	ld hl, ClangingScalesUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, ArmorCannonUsers
	ld de, EerieSpellUsers
	jmp GetTwoListMovesFormIndex

GetFlameChargeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Flame Charge, 1 Esper Wing,
; 2 Trailblaze.
	ld hl, EsperWingUsers
	ld de, TrailblazeUsers
	jmp GetTwoListMovesFormIndex

GetCrabhammerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Crabhammer, 1 Triple Arrows,
; 2 Shadow Bone, 3 Aqua Cutter, 4 High Horsepower, 5 Shackle Shot.
	ld hl, TripleArrowsUsers
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, ShadowBoneUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, AquaCutterUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, HighHorsepowerUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, ShackleShotUsers
	call GetListMovesFormIndex
	and a
	ret z
	ld a, 5
	ret

GetPowerWhipFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Power Whip, 1 Wood Hammer,
; 2 Megahorn, 3 Sacred Fire.
	ld hl, WoodHammerUsers
	ld de, MegahornUsers
	call GetTwoListMovesFormIndex
	and a
	ret nz
	ld hl, SacredFireUsers
	call GetListMovesFormIndex
	and a
	ret z
	ld a, 3
	ret

GetRecoverFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Recover, 1 Softboiled/Milk Drink.
	ld hl, FreshSnackUsers
GetListMovesFormIndex:
; Returns a = 1 if the wListMovesSpecies/Form Pokemon is in list hl, else 0.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	call GetSpeciesAndFormIndexFromHL
	ld a, 1
	ret c
	xor a
	ret

GetTwoListMovesFormIndex:
; Returns a = 1 if the wListMovesSpecies/Form Pokemon is in list hl, 2 if it is in
; list de, else 0.
	push de
	call GetListMovesFormIndex
	pop hl
	and a
	ret nz
	call GetListMovesFormIndex
	add a
	ret

GetInfernalParadeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Infernal Parade, 1 Bitter Malice,
; 2 Barb Barrage.
	ld hl, BitterMaliceUsers
	ld de, BarbBarrageUsers
	jr GetTwoListMovesFormIndex

GetRockThrowFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Rock Throw, 1 Vine Whip.
	ld hl, VineWhipUsers
	jmp GetListMovesFormIndex

GetElemFangFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 elemental Punch, 1 elemental Fang.
	ld hl, ElemFangUsers
	jmp GetListMovesFormIndex

GetFieryDanceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fiery Dance, 1 Lumina Crash,
; 2 Overdrive, 3 Torch Song, 4 Chilling Water.
	ld hl, ChillingWaterUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, TorchSongUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, OverdriveUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, LuminaCrashUsers
	jmp GetListMovesFormIndex

GetAncientPowerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 AncientPower, 1 Silver Wind,
; 2 Ominous Wind.
	ld hl, OminousWindUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, SilverWindUsers
	jmp GetListMovesFormIndex

GetCeaselessEdgeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Ceaseless Edge, 1 Stone Axe,
; 2 Focus Punch.
	ld hl, FocusPunchUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, StoneAxeUsers
	jmp GetListMovesFormIndex

GetZapCannonFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Zap Cannon, 1 Light of Ruin.
	ld hl, LightOfRuinUsers
	jmp GetListMovesFormIndex

GetPetalDanceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Petal Dance, 1 Aeroblast,
; 2 Heat Wave.
	ld hl, HeatWaveUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, AeroblastUsers
	jmp GetListMovesFormIndex

GetMudSlapFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Mud-Slap, 1 Twin Beam.
	ld hl, TwinBeamUsers
	jmp GetListMovesFormIndex

GetPoisonPowderFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 PoisonPowder, 1 Poison Gas,
; 2 Toxic Thread.
	ld hl, ToxicThreadUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, PoisonGasUsers
	jmp GetListMovesFormIndex

GetStompFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Stomp, 1 Dire Claw.
	ld hl, DireClawUsers
	jmp GetListMovesFormIndex

GetMysticFireFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Mystic Fire, 1 Spirit Break,
; 2 Electroweb.
	ld hl, ElectrowebUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, SpiritBreakUsers
	jmp GetListMovesFormIndex

GetWingAttackFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Wing Attack, 1 Covet.
	ld hl, CovetUsers
	jmp GetListMovesFormIndex

GetPsyshockFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Psyshock, 1 Night Daze.
	ld hl, NightDazeUsers
	jmp GetListMovesFormIndex

GetStrangeSteamFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Strange Steam, 1 Freeze Glare,
; 2 Shell Side Arm.
	ld hl, FreezingGlareUsers
	ld de, ShellSideArmUsers
	jmp GetTwoListMovesFormIndex

GetPlayRoughFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Play Rough, 1 Thunder Kick.
	ld hl, ThunderKickUsers
	jmp GetListMovesFormIndex

GetDizzyPunchFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dizzy Punch, 1 Trop Kick,
; 2 Dragon Rush.
	ld hl, DragonRushUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, TropKickUsers
	jmp GetListMovesFormIndex

GetIcicleCrashFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Icicle Crash, 1 Blaze Kick.
	ld hl, BlazeKickUsers
	jmp GetListMovesFormIndex

GetEmberFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Ember, 1 Powder Snow.
	ld hl, PowderSnowUsers
	jmp GetListMovesFormIndex

GetIcicleSpearFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Icicle Spear, 1 Water Shuriken.
	ld hl, WaterShurikenUsers
	jmp GetListMovesFormIndex

GetMagnitudeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Magnitude, 1 Bullet Seed.
	ld hl, BulletSeedUsers
	jmp GetListMovesFormIndex

GetRazorLeafFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Razor Leaf, 1 Scale Shot.
	ld hl, ScaleShotUsers
	jmp GetListMovesFormIndex

GetAcidFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Acid, 1 Air Cutter.
	ld hl, AirCutterUsers
	jmp GetListMovesFormIndex

GetOctazookaFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Octazooka or Mirror Shot, 1 Throat
; Chop.
	ld hl, ThroatChopUsers
	jmp GetListMovesFormIndex

GetPowerGemFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Power Gem, 1 Fiery Wrath,
; 2 Revelation Dance.
	ld hl, FieryWrathUsers
	ld de, RevelationDanceUsers
	jmp GetTwoListMovesFormIndex

GetGigaDrainFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Giga Drain, 1 Parabolic Charge.
	ld hl, ParabolicChargeUsers
	jmp GetListMovesFormIndex

GetFireSpinFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fire Spin, 1 Infestation.
	ld hl, InfestationUsers
	jmp GetListMovesFormIndex

GetQuiverDanceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Quiver Dance, 1 Victory Dance,
; 2 No Retreat, 3 Wyvern Cry, 4 Dragon Cheer, 5 Shift Gear, 6 Tail Glow,
; 7 Clangorous Soul.
	ld hl, ClangorousSoulUsers
	call GetListMovesFormIndex
	and a
	ld a, 7
	ret nz
	ld hl, TailGlowUsers
	call GetListMovesFormIndex
	and a
	ld a, 6
	ret nz
	ld hl, ShiftGearUsers
	call GetListMovesFormIndex
	and a
	ld a, 5
	ret nz
	ld hl, DragonCheerUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, WyvernCryUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, NoRetreatUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, VictoryDanceUsers
	jmp GetListMovesFormIndex

GetGigatonHammerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Gigaton Hammer, 1 Meteor Assault,
; 2 Rock Wrecker, 3 Blood Moon, 4 Hydra Blast.
	ld hl, HydraBlastUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, BloodMoonUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, RockWreckerUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, MeteorAssaultUsers
	jmp GetListMovesFormIndex

GetIceShardFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Ice Shard, 1 Bullet Punch,
; 2 Accelerock.
	ld hl, AccelerockUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, BulletPunchUsers
	jmp GetListMovesFormIndex

GetShadowSneakFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Shadow Sneak, 1 Mach Punch.
	ld hl, MachPunchUsers
	jmp GetListMovesFormIndex

GetRoarFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Roar, 1 Spellbind.
	ld hl, SpellbindUsers
	jmp GetListMovesFormIndex

GetForesightFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Foresight, 1 Aurora Veil.
	ld hl, AuroraVeilUsers
	jmp GetListMovesFormIndex

GetFakeTearsFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fake Tears, 1 Metal Sound.
	ld hl, MetalSoundUsers
	jmp GetListMovesFormIndex

GetTeleportFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Teleport, 1 Parting Shot, 2 Coaching,
; 3 Chilly Reception, 4 Fairy Dust.
	ld hl, PartingShotUsers
	ld de, CoachingUsers
	call GetTwoListMovesFormIndex
	and a
	ret nz
	ld hl, ChillyReceptionUsers
	ld de, FairyDustUsers
	call GetTwoListMovesFormIndex
	and a
	ret z
	add 2
	ret

GetAquaTailFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Aqua Tail, 1 Mountain Gale.
	ld hl, MountainGaleUsers
	jmp GetListMovesFormIndex

GetVenoshockFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Venoshock, 1 Gravel Storm.
	ld hl, GravelStormUsers
	jmp GetListMovesFormIndex

GetTauntFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Taunt, 1 Powder Dust.
	ld hl, PowderDustUsers
	jmp GetListMovesFormIndex

GetMinimizeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Minimize, 1 Defog, 2 Baneful
; Bunker.
	ld hl, DefogUsers
	ld de, BanefulBunkerUsers
	jmp GetTwoListMovesFormIndex

GetSmokescreenFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Smokescreen, 1 Flash.
	ld hl, FlashUsers
	jmp GetListMovesFormIndex

GetDoubleSlapFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Double Slap, 1 Pin Missile,
; 2 Tail Slap.
	ld hl, PinMissileUsers
	ld de, TailSlapUsers
	jmp GetTwoListMovesFormIndex

GetFakeOutFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fake Out, 1 First Impression.
	ld hl, FirstImpressionUsers
	jmp GetListMovesFormIndex

GetFeintAttackFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Feint Attack, 1 Flower Trick.
	ld hl, FlowerTrickUsers
	jmp GetListMovesFormIndex

GetRageFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Rage, 1 Kowtow Cleave, 2 Darkest Lariat,
; 3 VikingCleave, 4 Sacred Sword.
	ld hl, SacredSwordUsers
	call GetListMovesFormIndex
	and a
	ld a, 4
	ret nz
	ld hl, VikingCleaveUsers
	call GetListMovesFormIndex
	and a
	ld a, 3
	ret nz
	ld hl, KowtowCleaveUsers
	ld de, DarkestLariatUsers
	jmp GetTwoListMovesFormIndex

GetDragonRageFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dragon Rage, 1 Sonic Boom, 2 Psywave.
	ld hl, SonicBoomUsers
	ld de, PsywaveUsers
	jmp GetTwoListMovesFormIndex

GetMegaDrainFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Mega Drain, 1 Astonish.
	ld hl, AstonishUsers
	jmp GetListMovesFormIndex

GetPsychoCutFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Psycho Cut, 1 Psychic Fangs.
	ld hl, PsychicFangsUsers
	jmp GetListMovesFormIndex

GetSparkFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Spark, 1 Cross Poison.
	ld hl, CrossPoisonUsers
	jmp GetListMovesFormIndex

GetExtremeSpeedFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Extreme Speed, 1 Superpower.
	ld hl, SuperpowerUsers
	jmp GetListMovesFormIndex

GetCloseCombatFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Close Combat, 1 Glaive Rush.
	ld hl, GlaiveRushUsers
	jmp GetListMovesFormIndex

GetPeckFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Peck, 1 Branch Poke.
	ld hl, BranchPokeUsers
	jmp GetListMovesFormIndex

GetWrapFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Wrap, 1 Mortal Spin.
	ld hl, MortalSpinUsers
	jmp GetListMovesFormIndex

GetKarateChopFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Karate Chop, 1 Poison Tail.
	ld hl, PoisonTailUsers
	jmp GetListMovesFormIndex

GetHeadSmashFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Head Smash, 1 Chloroblast,
; 2 Headlong Rush.
	ld hl, ChloroblastUsers
	ld de, HeadlongRushUsers
	jmp GetTwoListMovesFormIndex

GetFlareBlitzFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Flare Blitz or Wave Crash, 1 Volt Tackle.
	ld hl, VoltTackleUsers
	jmp GetListMovesFormIndex

GetSuperFangFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Super Fang, 1 Solar Blade.
	ld hl, SolarBladeUsers
	jmp GetListMovesFormIndex

GetGigaImpactFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Giga Impact, 1 Hyper Drill.
	ld hl, HyperDrillUsers
	jmp GetListMovesFormIndex

GetBonemerangFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bonemerang or Dragon Darts, 1 Grav Apple.
	ld hl, GravAppleUsers
	jmp GetListMovesFormIndex

GetEarthPowerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Earth Power, 1 Apple Acid.
	ld hl, AppleAcidUsers
	jmp GetListMovesFormIndex

GetBugBuzzFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bug Buzz, 1 Sparkling Aria.
	ld hl, SparklingAriaUsers
	jmp GetListMovesFormIndex

GetBugBiteFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bug Bite, 1 Flip Turn,
; 2 Pluck.
	ld hl, FlipTurnUsers
	ld de, PluckUsers
	jmp GetTwoListMovesFormIndex

GetFoulPlayFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Foul Play, 1 Body Press.
	ld hl, BodyPressUsers
	jmp GetListMovesFormIndex

GetBulkUpFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bulk Up, 1 Coil.
	ld hl, CoilUsers
	jmp GetListMovesFormIndex

GetGrowlFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Growl, 1 Noble Roar.
	ld hl, NobleRoarUsers
	jmp GetListMovesFormIndex

GetTailwindFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Tailwind, 1 Magnet Rise.
	ld hl, MagnetRiseUsers
	jmp GetListMovesFormIndex

GetHealBellFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Heal Bell, 1 Aromatherapy,
; 2 Magus Robe.
	ld hl, AromatherapyUsers
	ld de, MagusRobeUsers
	jmp GetTwoListMovesFormIndex

GetTrickFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Trick, 1 Strength Sap.
	ld hl, StrengthSapUsers
	jmp GetListMovesFormIndex

GetBellyDrumFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Belly Drum, 1 Power Trick.
	ld hl, PowerTrickUsers
	jmp GetListMovesFormIndex

GetShellSmashFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Shell Smash, 1 Grudge.
	ld hl, GrudgeUsers
	jmp GetListMovesFormIndex

GetDazzleFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dazzle, 1 Séance.
	ld hl, SeanceUsers
	jmp GetListMovesFormIndex

GetStickyWebFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Sticky Web, 1 Mycelium Trap.
	ld hl, MyceliumTrapUsers
	jmp GetListMovesFormIndex

GetSunnyDayFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Sunny Day, 1 Twilight Night.
	ld hl, TwilightNightUsers
	jmp GetListMovesFormIndex

GetMoonblastFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Moonblast, 1 Boil.
	ld hl, BoilUsers
	jmp GetListMovesFormIndex

GetFlamethrowerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Flamethrower, 1 Freeze-Dry.
	ld hl, FreezeDryUsers
	jmp GetListMovesFormIndex

GetExtrasensoryFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Extrasensory, 1 Steel Eater.
	ld hl, SteelEaterUsers
	jmp GetListMovesFormIndex

GetDreamEaterFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dream Eater, 1 Crystal Bolt.
	ld hl, CrystalBoltUsers
	jmp GetListMovesFormIndex

GetDrainingKissFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Draining Kiss, 1 Storm Front.
	ld hl, StormFrontUsers
	jmp GetListMovesFormIndex

GetHiJumpKickFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 High Jump Kick, 1 Dragon Tail,
; 2 Supercell Slam.
	ld hl, SupercellSlamUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, DragonTailUsers
	jmp GetListMovesFormIndex

GetBubbleBeamFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bubble Beam, 1 Laughing Gas.
	ld hl, LaughingGasUsers
	jmp GetListMovesFormIndex

GetWaterPulseFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Water Pulse, 1 Terrain Pulse.
	ld hl, TerrainPulseUsers
	jmp GetListMovesFormIndex

GetWildChargeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Wild Charge, 1 Rage Fist.
	ld hl, RageFistUsers
	jmp GetListMovesFormIndex

GetDoubleKickFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Double Kick, 1 Triple Kick.
	ld hl, TripleKickUsers
	jmp GetListMovesFormIndex

GetCounterFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Counter, 1 Shell Trap.
	ld hl, ShellTrapUsers
	jmp GetListMovesFormIndex

GetCaptivateFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Captivate, 1 Eerie Impulse.
	ld hl, EerieImpulseUsers
	jmp GetListMovesFormIndex

CheckBattleAnimSubstitution::
; Checks the animation ID and possibly change it based on species.
	assert !HIGH(NUM_ATTACKS), "This function is now obsolete."

	; Moves are 1-255.
	ld a, [wFXAnimIDHi]
	and a
	ret nz

	call GetMoveUserSpeciesForm
	ld a, [wFXAnimIDLo]
	call FindPartnerMove
	jr nc, .not_partner_move
	inc hl
	inc hl
	ld a, [hli]
	ld [wFXAnimIDLo], a
	ld a, [hl]
	ld [wFXAnimIDHi], a
	ret
.not_partner_move
	call GetMoveUserSpeciesForm
	ld a, [wFXAnimIDLo]
	cp ROAR_SPELLBIND
	jr nz, .not_roar
	; go by the effect, so moves bounced with Magic Bounce look right
	ld b, EFFECT_SPELLBIND
	ld de, ANIM_SPELLBIND
	jr .check_effect
.not_roar
	cp TELEPORT
	jr nz, .not_teleport
	; go by the effect here too, and for Growl's and Trick's slots
	ld b, EFFECT_PARTING_SHOT
	ld de, ANIM_PARTING_SHOT
	call .check_effect
	ld b, EFFECT_COACHING
	ld de, ANIM_COACHING
	call .check_effect
	ld b, EFFECT_CHILLY_RECEPTION
	ld de, ANIM_CHILLY_RECEPTION
	call .check_effect
	ld b, EFFECT_FAIRY_DUST
	ld de, ANIM_FAIRY_DUST
	jr .check_effect
.not_teleport
	cp TAUNT
	jr nz, .not_taunt
	ld b, EFFECT_POWDER_DUST
	ld de, ANIM_POWDER_DUST
	jr .check_effect
.not_taunt
	cp STICKY_WEB
	jr nz, .not_sticky_web
	ld b, EFFECT_MYCELIUM_TRAP
	ld de, ANIM_MYCELIUM_TRAP
	jr .check_effect
.not_sticky_web
	cp MINIMIZE
	jr nz, .not_minimize
	ld b, EFFECT_BANEFUL_BUNKER
	ld de, ANIM_BANEFUL_BUNKER
	call .check_effect
	ld b, EFFECT_DEFOG
	ld de, ANIM_DEFOG
	jr .check_effect
.not_minimize
	cp GROWL
	jr nz, .not_growl
	ld b, EFFECT_NOBLE_ROAR
	ld de, ANIM_NOBLE_ROAR
	jr .check_effect
.not_growl
	cp TRICK
	jr nz, .not_trick
	ld b, EFFECT_STRENGTH_SAP
	ld de, ANIM_STRENGTH_SAP
.check_effect
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp b
	ret nz
	ld a, e
	ld [wFXAnimIDLo], a
	ld a, d
	ld [wFXAnimIDHi], a
	ret
.not_trick
	cp SUNNY_DAY
	jr nz, .not_sunny_day
	; Drought plays this animation too, and it's always Sunny Day's
	ld a, [wInAbility]
	and a
	ret nz
.not_sunny_day
	; a Feather Dance bounced with Magic Bounce looks like what its original user
	; cast
	ld a, [wFXAnimIDLo]
	cp CHARM
	call z, AdjustBattleMoveType.GetCaster ; may change bc
	ld a, [wFXAnimIDLo]
	ld d, a
	ld hl, MoveAnimVariants
.next
	ld a, [hli]
	and a
	ret z
	cp d
	jr nz, .skip
	push bc
	push de
	push hl
	inc hl
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call CheckSpeciesInList ; clobbers bc
	pop hl
	pop de
	pop bc
	jr nc, .skip
	push hl
	ld a, [hli]
	ld [wFXAnimIDLo], a
	ld a, [hl]
	ld [wFXAnimIDHi], a
	pop hl
.skip
	ld a, MOVE_ANIM_VARIANT_SIZE - 1
	add l
	ld l, a
	jr nc, .next
	inc h
	jr .next

MACRO anim_variant
; move, animation, Pokemon that use it
	db \1
	dw \2, \3
ENDM

DEF MOVE_ANIM_VARIANT_SIZE EQU 5

MoveAnimVariants:
; If a Pokemon is in several of a move's lists, the last one wins.
	anim_variant GROWTH_WORK_UP, ANIM_WORK_UP, WorkUpUsers
	anim_variant CEASELESS_EDGE_STONE_AXE, ANIM_STONE_AXE, StoneAxeUsers
	anim_variant CEASELESS_EDGE_STONE_AXE, ANIM_FOCUS_PUNCH, FocusPunchUsers
	anim_variant SCARY_FACE_STRING_SHOT, ANIM_STRING_SHOT, StringShotUsers
	anim_variant AMNESIA, ANIM_SPELL_WARD, SpellbindUsers
	anim_variant ROOST, ANIM_ARCANE_BLOOM, SpellbindUsers
	anim_variant FORESIGHT, ANIM_AURORA_VEIL, AuroraVeilUsers
	anim_variant TAILWIND, ANIM_MAGNET_RISE, MagnetRiseUsers
	anim_variant BELLY_DRUM, ANIM_POWER_TRICK, PowerTrickUsers
	anim_variant SHELL_SMASH, ANIM_GRUDGE, GrudgeUsers
	anim_variant DAZZLE, ANIM_SEANCE, SeanceUsers
	anim_variant MOONBLAST, ANIM_BOIL, BoilUsers
	anim_variant FLAMETHROWER, ANIM_FREEZE_DRY, FreezeDryUsers
	anim_variant EXTRASENSORY, ANIM_STEEL_EATER, SteelEaterUsers
	anim_variant DREAM_EATER, ANIM_CRYSTAL_BOLT, CrystalBoltUsers
	anim_variant DRAINING_KISS, ANIM_STORM_FRONT, StormFrontUsers
	anim_variant HI_JUMP_KICK, ANIM_DRAGON_TAIL, DragonTailUsers
	anim_variant HI_JUMP_KICK, ANIM_SUPERCELL_SLAM, SupercellSlamUsers
	anim_variant BUBBLE_BEAM, ANIM_LAUGHING_GAS, LaughingGasUsers
	anim_variant WATER_PULSE, ANIM_TERRAIN_PULSE, TerrainPulseUsers
	anim_variant WILD_CHARGE, ANIM_RAGE_FIST, RageFistUsers
	anim_variant HEAL_BELL, ANIM_AROMATHERAPY, AromatherapyUsers
	anim_variant HEAL_BELL, ANIM_MAGUS_ROBE, MagusRobeUsers
	anim_variant MEAN_LOOK_SPIDER_WEB, ANIM_SPIDER_WEB, SpiderWebUsers
	anim_variant FRESH_SNACK_RECOVER, ANIM_FRESH_SNACK, FreshSnackUsers
	anim_variant FRESH_SNACK_RECOVER, ANIM_MILK_DRINK, MilkDrinkUsers
	anim_variant FURY_STRIKES_COMET_PUNCH_FURY_ATTACK, ANIM_COMET_PUNCH, CometPunchUsers
	anim_variant FURY_STRIKES_COMET_PUNCH_FURY_ATTACK, ANIM_FURY_ATTACK, FuryAttackUsers
	anim_variant CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, ANIM_SHADOW_BONE, ShadowBoneUsers
	anim_variant CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, ANIM_SHACKLE_SHOT, ShackleShotUsers
	anim_variant CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, ANIM_AQUA_CUTTER, AquaCutterUsers
	anim_variant CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, ANIM_TRIPLE_ARROWS, TripleArrowsUsers
	anim_variant CRABHAMMER_SHADOW_BONE_AQUA_CUTTER, ANIM_HIGH_HORSEPOWER, HighHorsepowerUsers
	anim_variant PETAL_DANCE_AEROBLAST, ANIM_AEROBLAST, AeroblastUsers
	anim_variant PETAL_DANCE_AEROBLAST, ANIM_HEAT_WAVE, HeatWaveUsers
	anim_variant DIG_PHANTOM_FORCE_DIVE, ANIM_PHANTOM_FORCE, PhantomForceUsers
	anim_variant DIG_PHANTOM_FORCE_DIVE, ANIM_DIVE, DiveUsers
	anim_variant POWER_WHIP_WOOD_HAMMER, ANIM_WOOD_HAMMER, WoodHammerUsers
	anim_variant POWER_WHIP_WOOD_HAMMER, ANIM_MEGAHORN, MegahornUsers
	anim_variant POWER_WHIP_WOOD_HAMMER, ANIM_SACRED_FIRE, SacredFireUsers
	anim_variant INFERNAL_PARADE_BITTER_MALICE, ANIM_BITTER_MALICE, BitterMaliceUsers
	anim_variant INFERNAL_PARADE_BITTER_MALICE, ANIM_BARB_BARRAGE, BarbBarrageUsers
	anim_variant FIRE_SPIN_INFESTATION, ANIM_INFESTATION, InfestationUsers
	anim_variant ROCK_THROW_VINE_WHIP, ANIM_VINE_WHIP, VineWhipUsers
	anim_variant ICE_SHARD_BULLET_PUNCH, ANIM_BULLET_PUNCH, BulletPunchUsers
	anim_variant ICE_SHARD_BULLET_PUNCH, ANIM_ACCELEROCK, AccelerockUsers
	anim_variant SHADOW_SNEAK_MACH_PUNCH, ANIM_MACH_PUNCH, MachPunchUsers
	anim_variant IRON_HEAD_HYPER_FANG, ANIM_HYPER_FANG, HyperFangUsers
	anim_variant FAKE_TEARS_METAL_SOUND, ANIM_METAL_SOUND, MetalSoundUsers
	anim_variant CHARM, ANIM_FEATHER_DANCE, FeatherDanceUsers
	anim_variant BUG_BITE, ANIM_FLIP_TURN, FlipTurnUsers
	anim_variant BUG_BITE, ANIM_PLUCK, PluckUsers
	anim_variant FAKE_OUT, ANIM_FIRST_IMPRESSION, FirstImpressionUsers
	anim_variant FOUL_PLAY, ANIM_BODY_PRESS, BodyPressUsers
	anim_variant CAPTIVATE, ANIM_EERIE_IMPULSE, EerieImpulseUsers
	anim_variant BULK_UP, ANIM_COIL, CoilUsers
	anim_variant FLARE_BLITZ_WAVE_CRASH, ANIM_WAVE_CRASH, WaveCrashUsers
	anim_variant FLARE_BLITZ_WAVE_CRASH, ANIM_VOLT_TACKLE, VoltTackleUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_VICTORY_DANCE, VictoryDanceUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_NO_RETREAT, NoRetreatUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_WYVERN_CRY, WyvernCryUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_DRAGON_CHEER, DragonCheerUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_SHIFT_GEAR, ShiftGearUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_CLANGOROUS_SOUL, ClangorousSoulUsers
	anim_variant QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR, ANIM_TAIL_GLOW, TailGlowUsers
	anim_variant FIERY_DANCE_LUMINA_CRASH_OVERDRIVE, ANIM_LUMINA_CRASH, LuminaCrashUsers
	anim_variant FIERY_DANCE_LUMINA_CRASH_OVERDRIVE, ANIM_OVERDRIVE, OverdriveUsers
	anim_variant FIERY_DANCE_LUMINA_CRASH_OVERDRIVE, ANIM_TORCH_SONG, TorchSongUsers
	anim_variant FIERY_DANCE_LUMINA_CRASH_OVERDRIVE, ANIM_CHILLING_WATER, ChillingWaterUsers
	anim_variant DRAGON_RAGE, ANIM_SONIC_BOOM, SonicBoomUsers
	anim_variant DRAGON_RAGE, ANIM_PSYWAVE, PsywaveUsers
	anim_variant MEGA_DRAIN, ANIM_ASTONISH, AstonishUsers
	anim_variant PSYCHO_CUT, ANIM_PSYCHIC_FANGS, PsychicFangsUsers
	anim_variant SPARK, ANIM_CROSS_POISON, CrossPoisonUsers
	anim_variant CLOSE_COMBAT, ANIM_GLAIVE_RUSH, GlaiveRushUsers
	anim_variant EXTREMESPEED, ANIM_SUPERPOWER, SuperpowerUsers
	anim_variant PECK, ANIM_BRANCH_POKE, BranchPokeUsers
	anim_variant DOUBLE_KICK, ANIM_TRIPLE_KICK, TripleKickUsers
	anim_variant KARATE_CHOP, ANIM_POISON_TAIL, PoisonTailUsers
	anim_variant HEAD_SMASH, ANIM_HEADLONG_RUSH, HeadlongRushUsers
	anim_variant GIGA_IMPACT, ANIM_HYPER_DRILL, HyperDrillUsers
	anim_variant HEAD_SMASH, ANIM_CHLOROBLAST, ChloroblastUsers
	anim_variant SUPER_FANG, ANIM_SOLAR_BLADE, SolarBladeUsers
	anim_variant BONEMERANG_DRAGON_DARTS, ANIM_GRAV_APPLE, GravAppleUsers
	anim_variant EARTH_POWER, ANIM_APPLE_ACID, AppleAcidUsers
	anim_variant KARATE_CHOP, ANIM_POISON_TAIL, PoisonTailUsers
	anim_variant FEINT_ATTACK, ANIM_FLOWER_TRICK, FlowerTrickUsers
	anim_variant RAGE, ANIM_KOWTOW_CLEAVE, KowtowCleaveUsers
	anim_variant RAGE, ANIM_DARKEST_LARIAT, DarkestLariatUsers
	anim_variant RAGE, ANIM_VIKING_CLEAVE, VikingCleaveUsers
	anim_variant RAGE, ANIM_SACRED_SWORD, SacredSwordUsers
	anim_variant VENOSHOCK, ANIM_GRAVEL_STORM, GravelStormUsers
	anim_variant ICICLE_SPEAR, ANIM_WATER_SHURIKEN, WaterShurikenUsers
	anim_variant MAGNITUDE, ANIM_BULLET_SEED, BulletSeedUsers
	anim_variant RAZOR_LEAF, ANIM_SCALE_SHOT, ScaleShotUsers
	anim_variant WRAP, ANIM_MORTAL_SPIN, MortalSpinUsers
	anim_variant COUNTER, ANIM_SHELL_TRAP, ShellTrapUsers
	anim_variant ACID, ANIM_AIR_CUTTER, AirCutterUsers
	anim_variant BUG_BUZZ, ANIM_SPARKLING_ARIA, SparklingAriaUsers
	anim_variant SCALD, ANIM_SCORCHING_SANDS, ScorchingSandsUsers
	anim_variant MYSTIC_FIRE, ANIM_ELECTROWEB, ElectrowebUsers
	anim_variant MYSTIC_FIRE, ANIM_SPIRIT_BREAK, SpiritBreakUsers
	anim_variant POWER_GEM, ANIM_FIERY_WRATH, FieryWrathUsers
	anim_variant POWER_GEM, ANIM_REVELATION_DANCE_FIRE, RevelationDanceFireUsers
	anim_variant POWER_GEM, ANIM_REVELATION_DANCE_ELECTRIC, RevelationDanceElectricUsers
	anim_variant POWER_GEM, ANIM_REVELATION_DANCE_PSYCHIC, RevelationDancePsychicUsers
	anim_variant POWER_GEM, ANIM_REVELATION_DANCE_GHOST, RevelationDanceGhostUsers
	anim_variant POWER_GEM, ANIM_REVELATION_DANCE_FAIRY, RevelationDanceFairyUsers
	anim_variant WING_ATTACK, ANIM_COVET, CovetUsers
	anim_variant PSYSHOCK, ANIM_NIGHT_DAZE, NightDazeUsers
	anim_variant STRANGE_STEAM, ANIM_FREEZING_GLARE, FreezingGlareUsers
	anim_variant STRANGE_STEAM, ANIM_SHELL_SIDE_ARM, ShellSideArmUsers
	anim_variant PLAY_ROUGH, ANIM_THUNDER_KICK, ThunderKickUsers
	anim_variant DIZZY_PUNCH, ANIM_TROP_KICK, TropKickUsers
	anim_variant DIZZY_PUNCH, ANIM_DRAGON_RUSH, DragonRushUsers
	anim_variant ICICLE_CRASH, ANIM_BLAZE_KICK, BlazeKickUsers
	anim_variant AQUA_TAIL, ANIM_MOUNTAIN_GALE, MountainGaleUsers
	anim_variant EMBER, ANIM_POWDER_SNOW, PowderSnowUsers
	anim_variant MUD_SLAP_TWIN_BEAM, ANIM_TWIN_BEAM, TwinBeamUsers
	anim_variant POISONPOWDER_POISON_GAS, ANIM_POISON_GAS, PoisonGasUsers
	anim_variant POISONPOWDER_POISON_GAS, ANIM_TOXIC_THREAD, ToxicThreadUsers
	anim_variant ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND, ANIM_SILVER_WIND, SilverWindUsers
	anim_variant ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND, ANIM_OMINOUS_WIND, OminousWindUsers
	anim_variant STOMP_DIRE_CLAW, ANIM_DIRE_CLAW, DireClawUsers
	anim_variant GIGA_DRAIN_PARABOLIC_CHARGE, ANIM_PARABOLIC_CHARGE, ParabolicChargeUsers
	anim_variant ZAP_CANNON_LIGHT_OF_RUIN, ANIM_LIGHT_OF_RUIN, LightOfRuinUsers
	anim_variant GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER, ANIM_METEOR_ASSAULT, MeteorAssaultUsers
	anim_variant GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER, ANIM_ROCK_WRECKER, RockWreckerUsers
	anim_variant GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER, ANIM_BLOOD_MOON, BloodMoonUsers
	anim_variant GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER, ANIM_HYDRA_BLAST, HydraBlastUsers
	anim_variant THUNDERPUNCH_THUNDER_FANG, ANIM_THUNDERFANG, ElemFangUsers
	anim_variant FIRE_PUNCH_FIRE_FANG, ANIM_FIRE_FANG, ElemFangUsers
	anim_variant ICE_PUNCH_ICE_FANG, ANIM_ICE_FANG, ElemFangUsers
	anim_variant METRO_TRANSFORM, ANIM_TRANSFORM, TransformUsers
	anim_variant SUPERSONIC_CONFUSE_RAY_SWEET_KISS, ANIM_CONFUSE_RAY, ConfuseRayUsers
	anim_variant SUPERSONIC_CONFUSE_RAY_SWEET_KISS, ANIM_SWEET_KISS, SweetKissUsers
	anim_variant SING_HYPNOSIS_SPORE, ANIM_HYPNOSIS, HypnosisUsers
	anim_variant OCTAZOOKA_MIRROR_SHOT, ANIM_MIRROR_SHOT, MirrorShotUsers
	anim_variant OCTAZOOKA_MIRROR_SHOT, ANIM_THROAT_CHOP, ThroatChopUsers
	anim_variant SEISMIC_TOSS_NIGHT_SHADE, ANIM_NIGHT_SHADE, NightShadeUsers
	anim_variant FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST, ANIM_METEOR_SHOWER, MeteorShowerUsers
	anim_variant FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST, ANIM_BOOMBURST, BoomburstUsers
	anim_variant LEECH_LIFE_HORN_LEECH_BITTER_BLADE, ANIM_HORN_LEECH, HornLeechUsers
	anim_variant LEECH_LIFE_HORN_LEECH_BITTER_BLADE, ANIM_BITTER_BLADE, BitterBladeUsers
	anim_variant LEECH_LIFE_HORN_LEECH_BITTER_BLADE, ANIM_DRUM_BEATING, DrumBeatingUsers
	anim_variant HYDRO_PUMP_ARMOR_CANNON, ANIM_ARMOR_CANNON, ArmorCannonUsers
	anim_variant HYDRO_PUMP_ARMOR_CANNON, ANIM_EERIE_SPELL, EerieSpellUsers
	anim_variant HYDRO_PUMP_ARMOR_CANNON, ANIM_CLANGING_SCALES, ClangingScalesUsers
	anim_variant BONEMERANG_DRAGON_DARTS, ANIM_DRAGON_DARTS, DragonDartsUsers
	anim_variant DRAGON_PULSE_POLLEN_PUFF, ANIM_POLLEN_PUFF, PollenPuffUsers
	anim_variant STEEL_WING_PSYSHIELD_BASH, ANIM_PSYSHIELD_BASH, PsyshieldBashUsers
	anim_variant FLAME_CHARGE_ESPER_WING, ANIM_ESPER_WING, EsperWingUsers
	anim_variant FLAME_CHARGE_ESPER_WING, ANIM_TRAILBLAZE, TrailblazeUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_LEAF_BLADE, LeafBladeUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_METEOR_MASH, MeteorMashUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_RAGING_BULL, RagingBullUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_PLASMA_FISTS, PlasmaFistsUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_DRAGON_HAMMER, DragonHammerUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_RAGING_BULL_FIGHTING, RagingBullFightingUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_RAGING_BULL_FIRE, RagingBullFireUsers
	anim_variant DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL, ANIM_RAGING_BULL_WATER, RagingBullWaterUsers
	anim_variant AGILITY_ROCK_POLISH, ANIM_ROCK_POLISH, RockPolishUsers
	anim_variant DOUBLE_SLAP_PIN_MISSILE, ANIM_PIN_MISSILE, PinMissileUsers
	anim_variant DOUBLE_SLAP_PIN_MISSILE, ANIM_TAIL_SLAP, TailSlapUsers
	anim_variant SMOKESCREEN_FLASH, ANIM_FLASH, FlashUsers
	anim_variant SING_HYPNOSIS_SPORE, ANIM_SPORE, SporeUsers
	anim_variant SING_HYPNOSIS_SPORE, ANIM_GRASSWHISTLE, GrassWhistleUsers
	anim_variant BARRIER_IRON_DEFENSE_ACID_ARMOR, ANIM_IRON_DEFENSE, IronDefenseUsers
	anim_variant BARRIER_IRON_DEFENSE_ACID_ARMOR, ANIM_ACID_ARMOR, AcidArmorUsers
	anim_variant BARRIER_IRON_DEFENSE_ACID_ARMOR, ANIM_COTTON_GUARD, CottonGuardUsers
	anim_variant OVERHEAT_LEAF_DRACO, ANIM_DRACO_METEOR, DracoMeteorUsers
	anim_variant OVERHEAT_LEAF_DRACO, ANIM_LEAF_STORM, LeafStormUsers
	anim_variant THUNDER_WAVE_GLARE_STUN_SPORE, ANIM_GLARE, GlareUsers
	anim_variant THUNDER_WAVE_GLARE_STUN_SPORE, ANIM_STUN_SPORE, StunSporeUsers
	anim_variant TACKLE_SCRATCH, ANIM_SCRATCH, ScratchUsers
	anim_variant TACKLE_SCRATCH, ANIM_POUND, PoundUsers
	anim_variant DEFENSE_CURL_WITHDRAW_HARDEN, ANIM_WITHDRAW, WithdrawUsers
	anim_variant DEFENSE_CURL_WITHDRAW_HARDEN, ANIM_HARDEN, HardenUsers
	anim_variant SUNNY_DAY, ANIM_TWILIGHT, TwilightNightUsers
	db 0 ; end
