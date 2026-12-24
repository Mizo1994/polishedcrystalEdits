; Pokemon-specific variants of shared move slots (names, types, accuracy,
; animations, sound-move status). Lives in its own bank to keep "Effect
; Commands" small; the lists are read here via CheckSpeciesInList.

INCLUDE "data/moves/powder_moves.asm"
INCLUDE "data/pokemon/fury_attack_users.asm"
INCLUDE "data/pokemon/comet_punch_users.asm"
INCLUDE "data/pokemon/elem_fang_users.asm"
INCLUDE "data/pokemon/scratch_users.asm"
INCLUDE "data/pokemon/metronome_forms.asm"
INCLUDE "data/pokemon/barrier_forms.asm"
INCLUDE "data/pokemon/sing_forms.asm"
INCLUDE "data/pokemon/confuse_forms.asm"
INCLUDE "data/pokemon/withdraw_harden_users.asm"
INCLUDE "data/pokemon/work_up_users.asm"
INCLUDE "data/pokemon/stone_axe_users.asm"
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
INCLUDE "data/pokemon/meteor_mash_users.asm"
INCLUDE "data/pokemon/raging_bull_users.asm"
INCLUDE "data/pokemon/plasma_fists_users.asm"
INCLUDE "data/pokemon/throat_chop_users.asm"
INCLUDE "data/pokemon/lumina_crash_users.asm"
INCLUDE "data/pokemon/overdrive_users.asm"
INCLUDE "data/pokemon/torch_song_users.asm"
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
INCLUDE "data/pokemon/thunder_kick_users.asm"
INCLUDE "data/pokemon/trop_kick_users.asm"
INCLUDE "data/pokemon/blaze_kick_users.asm"
INCLUDE "data/pokemon/powder_snow_users.asm"
INCLUDE "data/pokemon/trailblaze_users.asm"
INCLUDE "data/pokemon/partner_move_users.asm"
INCLUDE "data/pokemon/parting_shot_users.asm"
INCLUDE "data/pokemon/coaching_users.asm"
INCLUDE "data/pokemon/stun_spore_users.asm"
INCLUDE "data/pokemon/pin_missile_users.asm"
INCLUDE "data/pokemon/grudge_users.asm"
INCLUDE "data/pokemon/seance_users.asm"
INCLUDE "data/pokemon/flip_turn_users.asm"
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
INCLUDE "data/pokemon/magnet_rise_users.asm"
INCLUDE "data/pokemon/electroweb_users.asm"
INCLUDE "data/pokemon/aromatherapy_users.asm"
INCLUDE "data/pokemon/magus_robe_users.asm"
INCLUDE "data/pokemon/flower_trick_users.asm"
INCLUDE "data/pokemon/kowtow_cleave_users.asm"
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
INCLUDE "data/pokemon/laughing_gas_users.asm"
INCLUDE "data/pokemon/twilight_night_users.asm"
INCLUDE "data/pokemon/blood_moon_users.asm"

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
	ld hl, FlashUsers
	jmp CheckSpeciesInList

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
	ld hl, PhantomForceUsers
	jmp CheckSpeciesInList

CheckCurPartyMonIsPartingShotUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in PartingShotUsers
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
	ld hl, PartingShotUsers
	jmp CheckSpeciesInList

CheckCurPartyMonIsCoachingUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in CoachingUsers
	ld hl, CoachingUsers
	jr CheckCurPartyMonInList

CheckCurPartyMonIsDiveUser::
; input: wCurPartyMon = party index
; output: carry if that Pokemon is in DiveUsers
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
	ld hl, DiveUsers
	jmp CheckSpeciesInList

CheckOpponentIsDiveUser::
; Carry if the opponent of the current turn is a Dive user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld hl, wBattleMonSpecies
	call GetOpponentMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, DiveUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsDiveUser::
; Carry if the Pokemon using the current move is a Dive user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, DiveUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckOpponentIsPhantomForceUser::
; Carry if the opponent of the current turn is a Phantom Force user (it is
; the one that vanished). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld hl, wBattleMonSpecies
	call GetOpponentMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, PhantomForceUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsPhantomForceUser::
; Carry if the Pokemon using the current move is a Phantom Force user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, PhantomForceUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsShadowBoneUser::
; Carry if the Pokemon using the current move is a Shadow Bone user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, ShadowBoneUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsShackleShotUser::
; Carry if the Pokemon using the current move is a Shackle Shot user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, ShackleShotUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsTripleArrowsUser::
; Carry if the Pokemon using the current move is a Triple Arrows user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, TripleArrowsUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsMeteorMashUser::
; Carry if the Pokemon using the current move is a Meteor Mash user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, MeteorMashUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsRagingBullUser::
; Carry if the Pokemon using the current move is a Raging Bull user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, RagingBullUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsHighHorsepowerUser::
; Carry if the Pokemon using the current move is a High Horsepower user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, HighHorsepowerUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsSacredFireUser::
; Carry if the Pokemon using the current move is a Sacred Fire user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, SacredFireUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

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
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .base
	call CheckUserIsFocusPunchUser
	ld a, EFFECT_FOCUS_PUNCH
	ret c
	ld a, CEASELESS_EDGE_STONE_AXE
.base
	ld hl, Moves + MOVE_EFFECT
	jmp GetMoveProperty

CheckUserIsAeroblastUser::
; Carry if the Pokemon using the current move is an Aeroblast user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, AeroblastUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsBitterMaliceUser::
; Carry if the Pokemon using the current move is a Bitter Malice user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, BitterMaliceUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsBulletPunchUser::
; Carry if the Pokemon using the current move is a BulletPunch user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, BulletPunchUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsAccelerockUser::
; Carry if the Pokemon using the current move is an Accelerock user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, AccelerockUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsMachPunchUser::
; Carry if the Pokemon using the current move is a MachPunch user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, MachPunchUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

CheckUserIsVineWhipUser::
; Carry if the Pokemon using the current move is a Vine Whip user.
; Preserves bc, de and hl.
	push hl
	push de
	push bc
	call GetMoveUserSpeciesForm
	ld hl, VineWhipUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	pop de
	pop hl
	ret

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

CheckBitterMaliceFreeze::
; Carry if the current move is Infernal Parade's slot used as Bitter Malice
; (its added effect freezes instead of burning).
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp INFERNAL_PARADE_BITTER_MALICE
	jr z, CheckUserIsBitterMaliceUser
	and a
	ret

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
	cp SCARY_FACE_STRING_SHOT
	call z, .ToxicThread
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
	cp THUNDER_WAVE_GLARE_STUN_SPORE
	call z, .GetCaster ; Stun Spore; may change bc
	ld a, [wNamedObjectIndex]
	cp SMOKESCREEN_FLASH
	call z, .GetCaster ; Flash; may change bc
	ld a, [wNamedObjectIndex]
	call GetMoveVariantStats
	ret nc
	ld a, [wNamedObjectIndex]
	call .PartnerMove
	jp c, .set_type
	ld a, [wNamedObjectIndex]
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	call z, .Overdrive
	ld a, [wNamedObjectIndex]
	cp MUD_SLAP_TWIN_BEAM
	call z, .TwinBeam
	ld a, [wNamedObjectIndex]
	cp STOMP_DIRE_CLAW
	call z, .DireClaw
	ld a, [wNamedObjectIndex]
	cp ZAP_CANNON_LIGHT_OF_RUIN
	call z, .LightOfRuin
	ld a, [wNamedObjectIndex]
	cp PETAL_DANCE_AEROBLAST
	call z, .Aeroblast
	ld a, [wNamedObjectIndex]
	cp CEASELESS_EDGE_STONE_AXE
	call z, .FocusPunch
	ld a, [wNamedObjectIndex]
	cp FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	call z, .Boomburst
	ld a, [wNamedObjectIndex]
	cp POWER_WHIP_WOOD_HAMMER
	call z, .SacredFire
	ld a, [wNamedObjectIndex]
	cp SEISMIC_TOSS_NIGHT_SHADE
	call z, .NightShade
	ld a, [wNamedObjectIndex]
	cp MYSTIC_FIRE
	call z, .MysticFire
	ld a, [wNamedObjectIndex]
	cp POWER_GEM
	call z, .FieryWrath
	ld a, [wNamedObjectIndex]
	cp WING_ATTACK
	call z, .Covet
	ld a, [wNamedObjectIndex]
	cp PSYSHOCK
	call z, .NightDaze
	ld a, [wNamedObjectIndex]
	cp STRANGE_STEAM
	call z, .FreezingGlare
	ld a, [wNamedObjectIndex]
	cp PLAY_ROUGH
	call z, .ThunderKick
	ld a, [wNamedObjectIndex]
	cp DIZZY_PUNCH
	call z, .TropKick
	ld a, [wNamedObjectIndex]
	cp ICICLE_CRASH
	call z, .BlazeKick
	ld a, [wNamedObjectIndex]
	cp EMBER
	call z, .PowderSnow
	ld a, [wNamedObjectIndex]
	cp TELEPORT
	call z, .PartingShot
	ld a, [wNamedObjectIndex]
	cp TELEPORT
	call z, .Coaching
	ld a, [wNamedObjectIndex]
	cp SMOKESCREEN_FLASH
	call z, .Flash
	ld a, [wNamedObjectIndex]
	cp DOUBLE_SLAP_PIN_MISSILE
	call z, .TailSlap
	ld a, [wNamedObjectIndex]
	cp TRICK
	call z, .StrengthSap
	ld a, [wNamedObjectIndex]
	cp FAKE_OUT
	call z, .FirstImpression
	ld a, [wNamedObjectIndex]
	cp FOUL_PLAY
	call z, .BodyPress
	ld a, [wNamedObjectIndex]
	cp BUG_BITE
	call z, .FlipTurn
	ld a, [wNamedObjectIndex]
	cp BARRIER_IRON_DEFENSE_ACID_ARMOR
	call z, .CottonGuard
	ld a, [wNamedObjectIndex]
	cp QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	call z, .TailGlow
	ld a, [wNamedObjectIndex]
	cp AMNESIA
	call z, .SpellWard
	ld a, [wNamedObjectIndex]
	cp ROOST
	call z, .ArcaneBloom
	ld a, [wNamedObjectIndex]
	cp FORESIGHT
	call z, .AuroraVeil
	ld a, [wNamedObjectIndex]
	cp BULK_UP
	call z, .Coil
	ld a, [wNamedObjectIndex]
	cp GROWL
	call z, .NobleRoar
	ld a, [wNamedObjectIndex]
	cp TAILWIND
	call z, .MagnetRise
	ld a, [wNamedObjectIndex]
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	call z, .PlasmaFists
	ld a, [wNamedObjectIndex]
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	call z, .ShackleShot
	ld a, [wNamedObjectIndex]
	cp FEINT_ATTACK
	call z, .FlowerTrick
	ld a, [wNamedObjectIndex]
	cp RAGE
	call z, .KowtowCleave
	ld a, [wNamedObjectIndex]
	cp OCTAZOOKA_MIRROR_SHOT
	call z, .ThroatChop
	ld a, [wNamedObjectIndex]
	cp BUG_BUZZ
	call z, .SparklingAria
	ld a, [wNamedObjectIndex]
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	call z, .DrumBeating
	ld a, [wNamedObjectIndex]
	cp ICICLE_SPEAR
	call z, .WaterShuriken
	ld a, [wNamedObjectIndex]
	cp ACID
	call z, .AirCutter
	ld a, [wNamedObjectIndex]
	cp HYDRO_PUMP_ARMOR_CANNON
	call z, .EerieSpell
	ld a, [wNamedObjectIndex]
	cp BELLY_DRUM
	call z, .PowerTrick
	ld a, [wNamedObjectIndex]
	cp SHELL_SMASH
	call z, .Grudge
	ld a, [wNamedObjectIndex]
	cp DAZZLE
	call z, .Seance
	ld a, [wNamedObjectIndex]
	cp SUNNY_DAY
	call z, .TwilightNight
	ld a, [wNamedObjectIndex]
	cp MOONBLAST
	call z, .Boil
	ld a, [wNamedObjectIndex]
	cp FLAMETHROWER
	call z, .FreezeDry
	ld a, [wNamedObjectIndex]
	cp EXTRASENSORY
	call z, .SteelEater
	ld a, [wNamedObjectIndex]
	cp DREAM_EATER
	call z, .CrystalBolt
	ld a, [wNamedObjectIndex]
	cp DRAINING_KISS
	call z, .StormFront
	ld a, [wNamedObjectIndex]
	cp BUBBLE_BEAM
	call z, .LaughingGas
	ld a, [wNamedObjectIndex]
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	call z, .BloodMoon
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
; Fire-type variant) keeps Fiery Dance's effect, but it always happens.
; Preserves de.
	ld a, d
	cp FIRE
	jr z, .TorchSong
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
; Scary Face's slot is Toxic Thread for ToxicThreadUsers: it sharply lowers
; the target's Speed and also poisons it. Preserves bc.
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

.BloodMoon:
; Gigaton Hammer's slot used as Blood Moon (the Normal-type variant): a bit weaker,
; and special unless the physical/special split is off. Preserves de.
	ld a, d
	and a ; cp NORMAL
	ret nz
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
; Power Gem's slot used as Fiery Wrath: a 20% chance to make the target flinch.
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
	push de
	lb de, EFFECT_FREEZE_HIT, 30
	jp .SetEffect

.ThunderKick:
; Play Rough's slot used as Thunder Kick: always lowers Defense.
	push de
	lb de, EFFECT_DEFENSE_DOWN_HIT, 100
	jmp .SetEffect

.TropKick:
; Dizzy Punch's slot used as Trop Kick: always lowers Attack.
	push de
	lb de, EFFECT_ATTACK_DOWN_HIT, 100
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
; get here and keep the effect set above.
	ld a, d
	cp FIGHTING
	ret nz
	push de
	lb de, EFFECT_COACHING, 0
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
	jr .SetEffect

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
; Bug Bite's slot used as Flip Turn: a bit stronger, and switches out after
; hitting instead of eating the target's Berry.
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
; takes PP from the target's last move. The other variant is Armor Cannon.
	ld a, d
	cp PSYCHIC
	ret nz
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], EERIE_SPELL_POWER
	lb de, EFFECT_EERIE_SPELL, 100
	jp .SetEffect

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

.LaughingGas:
; Bubble Beam's slot used as Laughing Gas: weaker, but always lowers Attack and
; Special Attack.
	push de
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], LAUGHING_GAS_POWER
	lb de, EFFECT_LAUGHING_GAS, 100
	jp .SetEffect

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
; Rage's slot used as Kowtow Cleave: stronger, and never misses instead of raising
; a stat.
	push de
	lb de, EFFECT_ALWAYS_HIT, KOWTOW_CLEAVE_POWER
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
	db SCARY_FACE_STRING_SHOT
	dw StringShotUsers
	db BUG, 95
	db SCARY_FACE_STRING_SHOT
	dw ToxicThreadUsers
	db POISON, 100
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
	db STEEL, 85
	db FLARE_BLITZ_WAVE_CRASH
	dw WaveCrashUsers
	db WATER, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw LuminaCrashUsers
	db PSYCHIC, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw OverdriveUsers
	db ELECTRIC, 0
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw TorchSongUsers
	db FIRE, 0
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw MeteorAssaultUsers
	db FIGHTING, 95
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw RockWreckerUsers
	db ROCK, 90
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw BloodMoonUsers
	db NORMAL, 100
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
	db WING_ATTACK
	dw CovetUsers
	db FAIRY, 0
	db PSYSHOCK
	dw NightDazeUsers
	db DARK, 95
	db STRANGE_STEAM
	dw FreezingGlareUsers
	db PSYCHIC, 100
	db PLAY_ROUGH
	dw ThunderKickUsers
	db ELECTRIC, 100
	db DIZZY_PUNCH
	dw TropKickUsers
	db GRASS, 100
	db ICICLE_CRASH
	dw BlazeKickUsers
	db FIRE, 0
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
	db BELLY_DRUM
	dw PowerTrickUsers
	db PSYCHIC, 0
	db SHELL_SMASH
	dw GrudgeUsers
	db GHOST, 0
	db DAZZLE
	dw SeanceUsers
	db GHOST, 0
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
	db BUBBLE_BEAM
	dw LaughingGasUsers
	db POISON, 0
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
	ld d, [hl]
	inc hl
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
	ld a, 0 ; Morning Sun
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
	ld a, 0 ; Morning Sun
	jr nz, .done
.synthesis
	ld a, 2
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserIsVictoryDanceUser::
; Carry if the user's Quiver Dance is Victory Dance (Attack, Defense, Speed).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, VictoryDanceUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsNoRetreatUser::
; Carry if the user's Quiver Dance is No Retreat (all stats, then the user
; is trapped).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, NoRetreatUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsWyvernCryUser::
; Carry if the user's Quiver Dance is Wyvern Cry (Attack, Sp.Atk and Speed,
; then the user's side loses the Flying type's weaknesses).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, WyvernCryUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsDragonCheerUser::
; Carry if the user's Quiver Dance is Dragon Cheer (random stat raises for the
; user's side).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, DragonCheerUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsShiftGearUser::
; Carry if the user's Quiver Dance is Shift Gear (Attack, Speed sharply).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, ShiftGearUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsWorkUpUser::
; Carry if the user's Growth is Work Up (no Sun boost).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, WorkUpUsers
	jmp GetSpeciesAndFormIndexFromHL

SuperEffectiveMoves:
; Moves that are super effective against a type whatever the type chart says.
; The type chart needs an entry for the matchup, even if it's EFFECTIVE.
; move, its type for the variant, defending type
	db MOONBLAST,    FIRE,     WATER  ; Boil
	db FLAMETHROWER, ICE,      WATER  ; Freeze-Dry
	db EXTRASENSORY, POISON,   STEEL  ; Steel Eater
	db DREAM_EATER,  ELECTRIC, GROUND ; Crystal Bolt
	db AURA_SPHERE,  DRAGON,   FAIRY  ; Regal Burst
	db DRAINING_KISS, FLYING,  WATER  ; Storm Front
	db 0 ; end

AdjustTypeMultiplier::
; Change a type chart entry that applies to the current move.
; input: a = multiplier, d = the move's type, e = defending type
; output: a = new multiplier. Preserves bc, de and hl.
	push hl
	push bc
	ld c, a
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld b, a
	ld hl, SuperEffectiveMoves
.loop
	ld a, [hli]
	and a
	jr z, .check_flying
	cp b
	ld a, [hli]
	jr nz, .next
	cp d
	jr nz, .next
	ld a, [hl]
	cp e
	jr z, .super_effective
.next
	inc hl
	jr .loop

.super_effective
	ld c, SUPER_EFFECTIVE
	jr .done

.check_flying
	ld a, c
	cp SUPER_EFFECTIVE
	jr nz, .done
	farcall CheckFlyingWeaknessRemoved
	jr z, .done
	ld c, EFFECTIVE
.done
	ld a, c
	pop bc
	pop hl
	ret

GetSpecialAttackStat::
; output: hl = the stat that a special move uses, on the player's side. That's
; Special Attack, or maybe Attack for Crystal Bolt. Preserves bc and de.
	call CheckCrystalBoltUsesAttack
	ld hl, wBattleMonSpAtk
	ret nc
	ld hl, wBattleMonAttack
	ret

GetSpecialAttackLevels::
; output: hl = the player's and de = the enemy's stat stages for a special move's
; attacking stat (see GetSpecialAttackStat). Preserves bc.
	call CheckCrystalBoltUsesAttack
	ld hl, wPlayerSAtkLevel
	ld de, wEnemySAtkLevel
	ret nc
	ld hl, wPlayerAtkLevel
	ld de, wEnemyAtkLevel
	ret

CheckCrystalBoltUsesAttack:
; Carry if the current move is Crystal Bolt and the user's Attack is higher than
; its Special Attack, stat stages included. Preserves bc, de and hl. Doesn't use
; Multiply because the damage being calculated is kept in its buffers.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	sub EFFECT_CRYSTAL_BOLT
	and a ; clears carry
	jr nz, .done

	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerAtkLevel
	ld de, wPlayerSAtkLevel
	jr z, .got_levels
	ld hl, wEnemyAtkLevel
	ld de, wEnemySAtkLevel
.got_levels
	; To compare Attack * b/c with Special Attack * d/e, compare
	; Attack * (b * e) with Special Attack * (d * c)
	ld a, [hl]
	call .GetStageMultiplier
	push bc
	ld a, [de]
	call .GetStageMultiplier
	ld d, b
	ld e, c
	pop bc
	xor a
.multiply_b_e
	add e
	dec b
	jr nz, .multiply_b_e
	ld b, a
	xor a
.multiply_d_c
	add c
	dec d
	jr nz, .multiply_d_c
	push af
	ld a, b
	ld hl, wBattleMonAttack
	call .MultiplyStat
	ld d, h
	ld e, l
	pop af
	ld hl, wBattleMonSpAtk
	call .MultiplyStat
	; carry if hl (Special Attack) < de (Attack)
	ld a, l
	sub e
	ld a, h
	sbc d
.done
	pop bc
	pop de
	pop hl
	ret

.GetStageMultiplier:
; input: a = stat stage (7 = neutral)
; output: b/c = its multiplier, 2/8 to 8/2. Preserves de and hl.
	lb bc, 2, 2
	sub 7
	ret z
	jr c, .lowered
	add b
	ld b, a
	ret
.lowered
	cpl
	inc a
	add c
	ld c, a
	ret

.MultiplyStat:
; input: hl = stat on the player's side, a = factor (1-64)
; output: hl = the user's stat * a. Preserves de.
	push af
	call GetUserMonAttr
	pop af
	ld b, [hl]
	inc hl
	ld c, [hl]
	ld hl, 0
.add
	add hl, bc
	dec a
	jr nz, .add
	ret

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
; slot does only as Aeroblast; Drill Peck's slot does, except as Meteor Mash or
; Raging Bull; Flame Charge's slot does only as Esper Wing; Mud-Slap's slot
; does only as Twin Beam; Icicle Crash's slot does only as Blaze Kick;
; Acid's slot does only as Air Cutter; Flamethrower's slot does only as Freeze-Dry;
; Ceaseless Edge's slot does, except as Focus Punch.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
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
	ret
.not_drill_peck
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
; Armor Cannon users lower their own Defense and Sp. Def by 1 stage.
	call GetMoveUserSpeciesForm
	ld hl, ArmorCannonUsers
	call GetSpeciesAndFormIndexFromHL
	ret nc
	ld a, STAT_LOWER
	ld b, DEFENSE
	farcall FarChangeStat
	ld a, STAT_LOWER
	ld b, SP_DEFENSE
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
; Dragon Pulse's slot as Pollen Puff, or Gigaton Hammer's slot as Rock
; Wrecker (Bulletproof blocks them). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld hl, PollenPuffUsers
	cp DRAGON_PULSE_POLLEN_PUFF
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

CheckUserIsLeafBladeUser::
; Carry if the user's Drill Peck is Leaf Blade. Preserves bc, de and hl.
	push hl
	ld hl, LeafBladeUsers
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
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, EsperWingUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserIsTwinBeamUser::
; Carry if the user's Mud-Slap is Twin Beam (high critical hit ratio).
	ld hl, wBattleMonSpecies
	call GetUserMonAttr
	ld a, [hl]
	ld bc, wBattleMonForm - wBattleMonSpecies
	add hl, bc
	ld c, a
	ld b, [hl]
	ld hl, TwinBeamUsers
	jmp GetSpeciesAndFormIndexFromHL

CheckUserMoveIsSound::
; Carry if the user's current move is a sound move. Sing and Supersonic are
; sound moves unless the user uses them as Hypnosis, Confuse Ray or Sweet Kiss.
; Quiver Dance's slot is a sound move only as Wyvern Cry, Fiery Dance's only as
; Overdrive or Torch Song, and Future Sight's only as Boomburst.
; Roar's slot is one except as Spellbind, Infernal Parade's is one only as Buzzy
; Buzz, Teleport's only as Parting Shot, and Captivate's only as Eerie Impulse.
; Heal Bell's is one except as Aromatherapy or Magus Robe, and Hydro Pump's only as
; Eerie Spell.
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
	ld hl, WyvernCryUsers
	call GetSpeciesAndFormIndexFromHL
	jp .done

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
	; Hydro Pump's slot is a sound move only as Eerie Spell
	call .GetUserSpecies
	ld hl, EerieSpellUsers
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
	; CheckUserMoveIsSound tells Parting Shot, Coaching and Spellbind by their
	; effects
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
	ld hl, CoachingUsers
	call GetSpeciesAndFormIndexFromHL
	pop hl
	jr nc, .got_effect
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
; slot used as Eerie Spell (none is a bullet/launcher move, so Bulletproof doesn't block them and Mega Launcher doesn't boost
; them). Preserves bc, de and hl.
	push hl
	push de
	push bc
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld de, MirrorShotUsers
	cp OCTAZOOKA_MIRROR_SHOT
	jr z, .octazooka
	ld de, EerieSpellUsers
	cp HYDRO_PUMP_ARMOR_CANNON
	jr z, .check_users
	ld de, LightOfRuinUsers
	cp ZAP_CANNON_LIGHT_OF_RUIN
	jr nz, .no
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
; Air Cutter, or Draining Kiss's slot used as Storm Front (wind moves; see WindMoves). Preserves bc, de and hl.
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
.no
	and a
.done
	pop bc
	pop de
	pop hl
	ret

CheckUserMoveIsPowder::
; Carry if the user's current move is a powder move. Sing is Spore (a powder
; move) for the Pokemon in SporeUsers. PoisonPowder is Poison Gas (not a powder
; move) for the Pokemon in PoisonGasUsers. Thunder Wave is Stun Spore (a powder
; move) for the Pokemon in StunSporeUsers. Preserves bc, de and hl.
	push hl
	push de
	push bc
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
	ld hl, PoisonGasUsers
	call GetSpeciesAndFormIndexFromHL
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
; users. Water Shuriken (Icicle Spear's slot) is special. Expects the player's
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
; Night Shade users' Seismic Toss and Water Shuriken users' Icicle Spear, physical
; for Spirit Break users' Mystic Fire and Throat Chop users' Octazooka. Blood Moon
; (Gigaton Hammer's slot) is special unless the physical/special split is off.
; Preserves everything except a.
	push bc
	push de
	push af
	ld a, [wCurMove]
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr z, .gigaton_hammer
	ld e, SPECIAL
	cp SEISMIC_TOSS_NIGHT_SHADE
	jr z, .check
	cp ICICLE_SPEAR
	jr z, .check
	; Stone Axe and Focus Punch, even with the physical/special split off
	ld e, PHYSICAL
	cp CEASELESS_EDGE_STONE_AXE
	jr z, .check
	call GetSpiritBreakCategory
	jr nz, .keep
.check
	push de
	call GetTempMonMoveVariant
	ld a, d
	pop de
	jr nc, .keep
	cp ELECTRIC ; Electroweb is special like Mystic Fire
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

.gigaton_hammer
	call GetTempMonMoveVariant
	jr nc, .keep
	ld a, d
	and a ; cp NORMAL
	jr nz, .keep
	ld a, [wInitialOptions]
	bit PSS_OPT, a
	jr z, .keep
	ld e, SPECIAL
	jr .variant_category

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

GetTempMonMoveVariant:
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

GetTempMonMoveType::
; Type of [wCurMove] as shown for the Pokemon in wTempMon.
; Preserves everything except a.
	push hl
	push de
	push bc
	call GetTempMonMoveVariant
	ld a, d
	jr c, .got_type
	ld hl, Moves + MOVE_TYPE
	call GetCurMoveProperty
.got_type
	and a ; cp NORMAL
	call z, .ApplyAteAbility
	pop bc
	pop de
	pop hl
	ret

.ApplyAteAbility:
; Pixilate/Galvanize turn damaging Normal moves into Fairy/Electric moves
; (see AteAbilities and GetPlayerMoveDisplayType). Returns the type in a.
	ld hl, Moves + MOVE_CATEGORY
	call GetCurMoveProperty
	cp STATUS
	jr z, .normal
	ld hl, Moves + MOVE_EFFECT
	call GetCurMoveProperty
	cp EFFECT_STATIC_DAMAGE
	jr z, .normal
	cp EFFECT_SUPER_FANG
	jr z, .normal
	ld hl, wTempMonPersonality
	ld a, [wTempMonSpecies]
	ld c, a
	call GetAbility
	ld a, b
	cp PIXILATE
	ld a, FAIRY
	ret z
	ld a, b
	cp GALVANIZE
	ld a, ELECTRIC
	ret z
	ld a, b
	cp REFRIGERATE
	ld a, ICE
	ret z
	ld a, b
	cp PSYCHATE
	ld a, PSYCHIC
	ret z
	ld a, b
	cp METEORATE
	ld a, ROCK
	ret z
.normal
	assert NORMAL == 0
	xor a
	ret

GetTempMonMoveAccuracy::
; Accuracy of [wCurMove] as shown for the Pokemon in wTempMon.
; Preserves everything except a.
	push hl
	push de
	push bc
	call GetTempMonMoveVariant
	ld a, e
	jr c, .variant
.base
	ld hl, Moves + MOVE_ACC
	call GetCurMoveProperty
	jr .done
.variant
	and a
	jr z, .base
.done
	pop bc
	pop de
	pop hl
	ret

GetTempMonMovePower::
; Power of [wCurMove] as shown for the Pokemon in wTempMon.
; Preserves everything except a.
	push hl
	push de
	push bc
	call GetTempMonMoveVariant
	jp nc, .base
	ld a, [wCurMove]
	cp FAKE_OUT
	ld b, FIRST_IMPRESSION_POWER
	jp z, .variant
	cp FOUL_PLAY
	ld b, BODY_PRESS_POWER
	jp z, .variant
	cp BUG_BITE
	ld b, FLIP_TURN_POWER
	jp z, .variant
	cp FEINT_ATTACK
	ld b, FLOWER_TRICK_POWER
	jp z, .variant
	cp RAGE
	ld b, KOWTOW_CLEAVE_POWER
	jp z, .variant
	cp ICICLE_SPEAR
	ld b, WATER_SHURIKEN_POWER
	jp z, .variant
	cp DOUBLE_SLAP_PIN_MISSILE
	jr z, .double_slap
	cp ACID
	ld b, AIR_CUTTER_POWER
	jp z, .variant
	cp PSYSHOCK
	ld b, NIGHT_DAZE_POWER
	jp z, .variant
	cp DRAINING_KISS
	ld b, STORM_FRONT_POWER
	jp z, .variant
	cp BUBBLE_BEAM
	ld b, LAUGHING_GAS_POWER
	jp z, .variant
	cp MOONBLAST
	ld b, BOIL_POWER
	jp z, .variant
	cp FLAMETHROWER
	ld b, FREEZE_DRY_POWER
	jp z, .variant
	cp DREAM_EATER
	ld b, CRYSTAL_BOLT_POWER
	jp z, .variant
	cp EXTRASENSORY
	jr z, .extrasensory
	cp HYDRO_PUMP_ARMOR_CANNON
	jr z, .hydro_pump
	cp PETAL_DANCE_AEROBLAST
	jr z, .petal_dance
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr z, .crabhammer
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	jr z, .drill_peck
	cp OCTAZOOKA_MIRROR_SHOT
	jr z, .octazooka
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr z, .gigaton_power
	cp MYSTIC_FIRE
	jr z, .mystic_fire
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .base
	ld a, d
	cp FIGHTING ; Stone Axe is as strong as Ceaseless Edge
	ld b, FOCUS_PUNCH_POWER
	jr z, .variant
	jr .base
.double_slap
	ld a, d
	and a ; cp NORMAL ; Pin Missile is as strong as Double Slap
	ld b, TAIL_SLAP_POWER
	jr z, .variant
	jr .base
.extrasensory
	ld a, d
	cp POISON ; Glitzy Glow is as strong as Extrasensory
	ld b, STEEL_EATER_POWER
	jr z, .variant
	jr .base
.hydro_pump
	ld a, d
	cp PSYCHIC ; Armor Cannon is as strong as Hydro Pump
	ld b, EERIE_SPELL_POWER
	jr z, .variant
	jr .base
.octazooka
	ld a, d
	cp DARK ; Mirror Shot is as strong as Octazooka
	ld b, THROAT_CHOP_POWER
	jr z, .variant
	jr .base
.gigaton_power
	ld a, d
	and a ; cp NORMAL ; the other variants are as strong as Gigaton Hammer
	ld b, BLOOD_MOON_POWER
	jr z, .variant
	jr .base
.mystic_fire
	ld a, d
	cp ELECTRIC ; Spirit Break is as strong as Mystic Fire
	ld b, ELECTROWEB_POWER
	jr z, .variant
	jr .base
.drill_peck
	ld a, d
	cp ELECTRIC ; the other variants are as strong as Drill Peck
	ld b, PLASMA_FISTS_POWER
	jr z, .variant
	jr .base
.petal_dance
	ld a, d
	cp FIRE ; Aeroblast is as strong as Petal Dance
	ld b, HEAT_WAVE_POWER
	jr z, .variant
	jr .base
.crabhammer
	; the other variants are as strong as Crabhammer
	ld a, [wTempMonSpecies]
	ld c, a
	ld a, [wTempMonForm]
	ld b, a
	ld hl, ShackleShotUsers
	call GetSpeciesAndFormIndexFromHL
	ld b, SHACKLE_SHOT_POWER
	jr c, .variant
.base
	ld hl, Moves + MOVE_POWER
	call GetCurMoveProperty
	jr .done
.variant
	ld a, b
.done
	pop bc
	pop de
	pop hl
	ret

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
	ld a, [hli]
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
	db SCARY_FACE_STRING_SHOT
	dw ToxicThreadUsers, .ToxicThread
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
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw LuminaCrashUsers, .LuminaCrash
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw OverdriveUsers, .Overdrive
	db FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	dw TorchSongUsers, .TorchSong
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw MeteorAssaultUsers, .MeteorAssault
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw RockWreckerUsers, .RockWrecker
	db GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	dw BloodMoonUsers, .BloodMoon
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
	db WING_ATTACK
	dw CovetUsers, .Covet
	db PSYSHOCK
	dw NightDazeUsers, .NightDaze
	db STRANGE_STEAM
	dw FreezingGlareUsers, .FreezingGlare
	db PLAY_ROUGH
	dw ThunderKickUsers, .ThunderKick
	db DIZZY_PUNCH
	dw TropKickUsers, .TropKick
	db ICICLE_CRASH
	dw BlazeKickUsers, .BlazeKick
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
	db THUNDER_WAVE_GLARE_STUN_SPORE
	dw StunSporeUsers, .StunSpore
	db DOUBLE_SLAP_PIN_MISSILE
	dw PinMissileUsers, .PinMissile
	db DOUBLE_SLAP_PIN_MISSILE
	dw TailSlapUsers, .TailSlap
	db BUG_BITE
	dw FlipTurnUsers, .FlipTurn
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
	db BUBBLE_BEAM
	dw LaughingGasUsers, .LaughingGas
	db CAPTIVATE
	dw EerieImpulseUsers, .EerieImpulse
	db BULK_UP
	dw CoilUsers, .Coil
	db GROWL
	dw NobleRoarUsers, .NobleRoar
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
	db 0

.Transform:   db "Transform@"
.Hypnosis:    db "Hypnosis@"
.ConfuseRay:  db "Confuse Ray@"
.SweetKiss:   db "Sweet Kiss@"
.IronDefense: db "Iron Defense@"
.AcidArmor:   db "Acid Armor@"
.Scratch:     db "Scratch@"
.FuryAttack:  db "Fury Attack@"
.CometPunch:  db "Comet Punch@"
.Withdraw:    db "Withdraw@"
.Harden:      db "Harden@"
.WorkUp:      db "Work Up@"
.StoneAxe:    db "Stone Axe@"
.StringShot:  db "String Shot@"
.ToxicThread: db "Toxic Thread@"
.SpiderWeb:   db "Spider Web@"
.DracoMeteor: db "Draco Meteor@"
.LeafStorm:   db "Leaf Storm@"
.Glare:       db "Glare@"
.Spore:       db "Spore@"
.GrassWhistle: db "GrassWhistle@"
.Flash:       db "Flash@"
.NightShade:  db "Night Shade@"
.RockPolish:  db "Rock Polish@"
.MeteorShower: db "MeteorShower@"
.Boomburst:   db "Boomburst@"
.PhantomForce: db "PhantomForce@"
.Dive:        db "Dive@"
.HornLeech:   db "Horn Leech@"
.MirrorShot:  db "Mirror Shot@"
.ThroatChop:  db "Throat Chop@"
.MilkDrink:   db "Milk Drink@"
.Softboiled:  db "Softboiled@"
.DragonDarts: db "Dragon Darts@"
.PollenPuff:  db "Pollen Puff@"
.PsyshieldBash: db "Psyshld Bash@"
.EsperWing:   db "Esper Wing@"
.Trailblaze:  db "Trailblaze@"
.WoodHammer:  db "Wood Hammer@"
.Megahorn:    db "Megahorn@"
.LeafBlade:   db "Leaf Blade@"
.MeteorMash:  db "Meteor Mash@"
.RagingBull:  db "Raging Bull@"
.PlasmaFists: db "PlasmaFists@"
.FlowerTrick: db "FlowerTrick@"
.KowtowCleave: db "KowtowCleave@"
.SparklingAria: db "Sparkle Aria@"
.DrumBeating: db "Drum Beating@"
.WaterShuriken: db "Water Star@" ; shown under this name
.AirCutter:   db "Air Cutter@"
.ShadowBone:  db "Shadow Bone@"
.ShackleShot: db "Shackle Shot@"
.AquaCutter:  db "Aqua Cutter@"
.TripleArrows: db "TripleArrows@"
.HighHorsepower: db "HiHorsePower@"
.ArmorCannon: db "Armor Cannon@"
.Boil:        db "Boil@"
.FreezeDry:   db "Freeze-Dry@"
.SteelEater:  db "Steel Eater@"
.CrystalBolt: db "Crystal Bolt@"
.StormFront:  db "Storm Front@"
.LaughingGas: db "Laughing Gas@"
.EerieSpell:  db "Eerie Spell@"
.BitterBlade: db "Bitter Blade@"
.FireFang:    db "Fire Fang@"
.MorningSun:  db "Morning Sun@"
.Moonlight:   db "Moonlight@"
.Synthesis:   db "Synthesis@"
.IceFang:     db "Ice Fang@"
.ThunderFang: db "Thunder Fang@"
.BitterMalice: db "BitterMalice@"
.Infestation: db "Infestation@"
.VineWhip:    db "Vine Whip@"
.WaveCrash:   db "Wave Crash@"
.LuminaCrash: db "Lumina Crash@"
.Overdrive:   db "Overdrive@"
.TorchSong:   db "Torch Song@"
.ScorchingSands: db "Scorch Sands@"
.SpiritBreak: db "Spirit Break@"
.FieryWrath:  db "Fiery Wrath@"
.Covet:       db "Covet@"
.NightDaze:   db "Night Daze@"
.FreezingGlare: db "Freeze Glare@"
.ThunderKick: db "Thunder Kick@"
.TropKick:    db "Trop Kick@"
.BlazeKick:   db "Blaze Kick@"
.PowderSnow:  db "Powder Snow@"
.ZippyZap: db "Zippy Zap@"
.FloatyFall: db "Floaty Fall@"
.SplishySplash: db "SplishSplash@"
.BouncyBubble: db "BouncyBubble@"
.BuzzyBuzz: db "Buzzy Buzz@"
.SizzlySlide: db "Sizzly Slide@"
.GlitzyGlow: db "Glitzy Glow@"
.BaddyBad: db "Baddy Bad@"
.SappySeed: db "Sappy Seed@"
.FreezyFrost: db "Freezy Frost@"
.SparklySwirl: db "SparklySwirl@"
.RegalBurst:  db "Regal Burst@"
.PartingShot: db "Parting Shot@"
.Coaching:    db "Coaching@"
.StunSpore:   db "Stun Spore@"
.PinMissile:  db "Pin Missile@"
.TailSlap:    db "Tail Slap@"
.FlipTurn:    db "Flip Turn@"
.FirstImpression: db "FirstImpress@"
.BodyPress:   db "Body Press@"
.StrengthSap: db "Strength Sap@"
.PowerTrick:  db "Power Trick@"
.Grudge:      db "Grudge@"
.Seance:      db "Séance@"
.TwilightNight: db "TwilightNite@"
.EerieImpulse: db "EerieImpulse@"
.CottonGuard: db "Cotton Guard@"
.TailGlow:    db "Tail Glow@"
.HeatWave:    db "Heat Wave@"
.FocusPunch:  db "Focus Punch@"
.SpellWard:   db "Spell Ward@"
.ArcaneBloom: db "Arcane Bloom@"
.AuroraVeil:  db "Aurora Veil@"
.Coil:        db "Coil@"
.NobleRoar:   db "Noble Roar@"
.MagnetRise:  db "Magnet Rise@"
.Electroweb:  db "Electroweb@"
.Aromatherapy: db "Aromatherapy@"
.MagusRobe:   db "Magus Robe@"
.MeteorAssault: db "MeteorAssult@"
.RockWrecker: db "Rock Wrecker@"
.BloodMoon:   db "Blood Moon@"
.BulletPunch: db "Bullet Punch@"
.Accelerock:  db "Accelerock@"
.MachPunch:   db "Mach Punch@"
.HyperFang:   db "Hyper Fang@"
.MetalSound:  db "Metal Sound@"
.VictoryDance: db "VictoryDance@"
.NoRetreat:   db "No Retreat@"
.WyvernCry:   db "Wyvern Cry@"
.DragonCheer: db "Dragon Cheer@"
.ShiftGear:   db "Shift Gear@"
.TwinBeam:    db "Twin Beam@"
.PoisonGas:   db "Poison Gas@"
.SilverWind:  db "Silver Wind@"
.OminousWind: db "Ominous Wind@"
.DireClaw:    db "Dire Claw@"
.ParabolicCharge: db "ParabolicZap@"
.LightOfRuin: db "LightofRuin@"
.SacredFire:  db "Sacred Fire@"
.Aeroblast:   db "Aeroblast@"
.Spellbind:   db "Spellbind@"

GetMetronomeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Metronome, 1 Transform.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, TransformUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	xor a
	ret

GetFutureSightFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Future Sight, 1 Meteor Shower,
; 2 Boomburst.
	ld hl, BoomburstUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	ld hl, MeteorShowerUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 1
	ret c
	xor a
	ret

CheckUserIsMeteorShowerUser::
; Carry if the Pokemon that cast (or is applying) Future Sight is a Meteor
; Shower user. Preserves bc, de and hl.
	push hl
	ld hl, MeteorShowerUsers
	jmp _CheckMoveUserInList

GetDigFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dig, 1 Phantom Force, 2 Dive.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, PhantomForceUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	ld hl, DiveUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 2
	ret c
	xor a
	ret

GetBarrierFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Barrier, 1 Iron Defense, 2 Acid Armor,
; 3 Cotton Guard.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, IronDefenseUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	push bc
	ld hl, AcidArmorUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 2
	ret c
	ld hl, CottonGuardUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 3
	ret c
	xor a
	ret


GetDrillPeckFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Drill Peck, 1 Leaf Blade,
; 2 Meteor Mash, 3 Raging Bull, 4 Plasma Fists.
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
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, HornLeechUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	push bc
	ld hl, BitterBladeUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 2
	ret c
	ld hl, DrumBeatingUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 3
	ret c
	xor a
	ret

GetHydroPumpFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Hydro Pump, 1 Armor Cannon,
; 2 Eerie Spell.
	ld hl, ArmorCannonUsers
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, EerieSpellUsers
	call GetListMovesFormIndex
	add a
	ret

GetFlameChargeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Flame Charge, 1 Esper Wing,
; 2 Trailblaze.
	ld hl, EsperWingUsers
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, TrailblazeUsers
	call GetListMovesFormIndex
	add a
	ret

GetCrabhammerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Crabhammer, 1 Triple Arrows,
; 2 Shadow Bone, 3 Aqua Cutter, 4 High Horsepower, 5 Shackle Shot.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, TripleArrowsUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	push bc
	ld hl, ShadowBoneUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 2
	ret c
	push bc
	ld hl, AquaCutterUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 3
	ret c
	push bc
	ld hl, HighHorsepowerUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 4
	ret c
	ld hl, ShackleShotUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 5
	ret c
	xor a
	ret

GetPowerWhipFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Power Whip, 1 Wood Hammer,
; 2 Megahorn, 3 Sacred Fire.
	ld a, [wListMovesSpecies]
	ld c, a
	ld a, [wListMovesForm]
	ld b, a
	push bc
	ld hl, WoodHammerUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 1
	ret c
	push bc
	ld hl, MegahornUsers
	call GetSpeciesAndFormIndexFromHL
	pop bc
	ld a, 2
	ret c
	ld hl, SacredFireUsers
	call GetSpeciesAndFormIndexFromHL
	ld a, 3
	ret c
	xor a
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

GetInfernalParadeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Infernal Parade, 1 Bitter Malice.
	ld hl, BitterMaliceUsers
	jr GetListMovesFormIndex

GetRockThrowFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Rock Throw, 1 Vine Whip.
	ld hl, VineWhipUsers
	jr GetListMovesFormIndex

GetElemFangFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 elemental Punch, 1 elemental Fang.
	ld hl, ElemFangUsers
	jr GetListMovesFormIndex

GetFieryDanceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fiery Dance, 1 Lumina Crash,
; 2 Overdrive, 3 Torch Song.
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
	jr GetListMovesFormIndex

GetAncientPowerFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 AncientPower, 1 Silver Wind,
; 2 Ominous Wind.
	ld hl, OminousWindUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, SilverWindUsers
	jr GetListMovesFormIndex

GetScaryFaceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Scary Face/String Shot,
; 1 Toxic Thread.
	ld hl, ToxicThreadUsers
	jr GetListMovesFormIndex

GetCeaselessEdgeFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Ceaseless Edge, 1 Stone Axe,
; 2 Focus Punch.
	ld hl, FocusPunchUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, StoneAxeUsers
	jr GetListMovesFormIndex

GetZapCannonFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Zap Cannon, 1 Light of Ruin.
	ld hl, LightOfRuinUsers
	jr GetListMovesFormIndex

GetPetalDanceFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Petal Dance, 1 Aeroblast,
; 2 Heat Wave.
	ld hl, HeatWaveUsers
	call GetListMovesFormIndex
	add a
	ret nz
	ld hl, AeroblastUsers
	jr GetListMovesFormIndex

GetMudSlapFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Mud-Slap, 1 Twin Beam.
	ld hl, TwinBeamUsers
	jr GetListMovesFormIndex

GetPoisonPowderFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 PoisonPowder, 1 Poison Gas.
	ld hl, PoisonGasUsers
	jr GetListMovesFormIndex

GetStompFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Stomp, 1 Dire Claw.
	ld hl, DireClawUsers
	jr GetListMovesFormIndex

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
; Uses wListMovesSpecies/Form. Returns a = 0 Strange Steam, 1 Freeze Glare.
	ld hl, FreezingGlareUsers
	jmp GetListMovesFormIndex

GetPlayRoughFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Play Rough, 1 Thunder Kick.
	ld hl, ThunderKickUsers
	jmp GetListMovesFormIndex

GetDizzyPunchFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Dizzy Punch, 1 Trop Kick.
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
; Uses wListMovesSpecies/Form. Returns a = 0 Power Gem, 1 Fiery Wrath.
	ld hl, FieryWrathUsers
	jmp GetListMovesFormIndex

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
; 2 No Retreat, 3 Wyvern Cry, 4 Dragon Cheer, 5 Shift Gear, 6 Tail Glow.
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
; 2 Rock Wrecker, 3 Blood Moon.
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
; Uses wListMovesSpecies/Form. Returns a = 0 Teleport, 1 Parting Shot, 2 Coaching.
	ld hl, PartingShotUsers
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, CoachingUsers
	call GetListMovesFormIndex
	add a
	ret

GetSmokescreenFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Smokescreen, 1 Flash.
	ld hl, FlashUsers
	jmp GetListMovesFormIndex

GetDoubleSlapFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Double Slap, 1 Pin Missile,
; 2 Tail Slap.
	ld hl, PinMissileUsers
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, TailSlapUsers
	call GetListMovesFormIndex
	add a
	ret

GetFakeOutFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Fake Out, 1 First Impression.
	ld hl, FirstImpressionUsers
	jmp GetListMovesFormIndex

GetFeintAttackFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Feint Attack, 1 Flower Trick.
	ld hl, FlowerTrickUsers
	jmp GetListMovesFormIndex

GetRageFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Rage, 1 Kowtow Cleave.
	ld hl, KowtowCleaveUsers
	jmp GetListMovesFormIndex

GetBugBuzzFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bug Buzz, 1 Sparkling Aria.
	ld hl, SparklingAriaUsers
	jmp GetListMovesFormIndex

GetBugBiteFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bug Bite, 1 Flip Turn.
	ld hl, FlipTurnUsers
	jmp GetListMovesFormIndex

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
	call GetListMovesFormIndex
	and a
	ret nz
	ld hl, MagusRobeUsers
	call GetListMovesFormIndex
	add a
	ret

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

GetBubbleBeamFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Bubble Beam, 1 Laughing Gas.
	ld hl, LaughingGasUsers
	jmp GetListMovesFormIndex

GetCaptivateFormIndex::
; Uses wListMovesSpecies/Form. Returns a = 0 Captivate, 1 Eerie Impulse.
	ld hl, EerieImpulseUsers
	jmp GetListMovesFormIndex

_BattleCommand_taunt:
; The target can only use damaging moves for 3 turns (4 if it already moved
; this turn, since the end of this turn ticks one off).
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyTauntCount
	jr z, .got_count
	ld hl, wPlayerTauntCount
.got_count
	ld a, [hl]
	and TAUNT_COUNT_MASK
	jr nz, .failed
	push hl
	call GetOpponentIgnorableAbility
	pop hl
	cp OBLIVIOUS
	jr z, .oblivious
	; a = 1 if the target already moved this turn
	ld a, [wEnemyGoesFirst]
	ld b, a
	ldh a, [hBattleTurn]
	xor b
	add 3
	or [hl] ; keep Throat Chop's count
	ld [hl], a
	farcall AnimateCurrentMove
	ld hl, TauntEffectText
	call StdBattleTextbox
	farjp CheckOpponentMentalHerb

.oblivious
	farcall BeginAndShowOpponentAbility
	ld hl, DoesntAffectText
	call StdBattleTextbox
	farjp EndAbility

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

_BattleCommand_throatchop:
; The target can't use sound moves for the rest of this turn and the next one.
; Doesn't start over if it's already in effect.
	ld a, [wEffectFailed]
	and a
	ret nz
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyTauntCount
	jr z, .got_count
	ld hl, wPlayerTauntCount
.got_count
	ld a, [hl]
	and THROAT_CHOP_COUNT_MASK
	ret nz
	ld a, [hl]
	or THROAT_CHOP_TURNS << 4
	ld [hl], a
	ret

_BattleCommand_spellbind:
; Gives the target a random status problem and takes 1/3 of its max HP. Fails if
; the target is behind a Substitute, already has a status problem or is immune
; to all of them.
	ld a, [wAttackMissed]
	and a
	jmp nz, .failed
	farcall CheckSubstituteOpp
	jmp nz, .failed
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	jmp nz, .failed

	; bypass ineffectiveness checks to avoid residual results from last attack
	ld a, EFFECTIVE
	ld [wTypeModifier], a
	xor a
	ld [wEffectFailed], a

	; Find which status problems the target can get: bit 0 = badly poisoned,
	; 1 = paralyzed, 2 = asleep, 3 = frozen, 4 = burned. Each has the same
	; chance; ones the target is immune to are left out of the roll.
	ld e, 0
	push de
	ld b, 1 ; ignore Substitute
	farcall CanPoisonTarget
	pop de
	jr nz, .no_poison
	set 0, e
.no_poison
	push de
	ld b, 1
	farcall CanParalyzeTarget
	pop de
	jr nz, .no_paralyze
	set 1, e
.no_paralyze
	push de
	ld b, 1
	farcall CanSleepTarget
	pop de
	jr nz, .no_sleep
	set 2, e
.no_sleep
	push de
	ld b, 1
	farcall CanFreezeTarget
	pop de
	jr nz, .no_freeze
	set 3, e
.no_freeze
	push de
	ld b, 1
	farcall CanBurnTarget
	pop de
	jr nz, .no_burn
	set 4, e
.no_burn
	ld a, e
	and a
	jmp z, .failed

	push de
	farcall AnimateCurrentMove
	pop de

.roll
	ld a, 5
	call BattleRandomRange
	ld c, a
	ld b, a
	inc b
	ld a, e
.shift
	rrca
	dec b
	jr nz, .shift
	jr nc, .roll ; not possible, roll again

	ld a, c
	and a
	jr z, .poison
	ld b, 1 << PAR
	dec a
	jr z, .got_status
	dec a
	jr z, .sleep
	ld b, 1 << FRZ
	dec a
	jr z, .got_status
	ld b, 1 << BRN
	jr .got_status

.sleep
	; sleep for 1-6 turns, as in BattleCommand_sleep
	ld a, 6
	call BattleRandomRange
	add 2
	ld b, a
	jr .got_status

.poison
	; fresh toxic counter (as in BattleCommand_toxic)
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyToxicCount
	jr z, .got_toxic_count
	ld hl, wPlayerToxicCount
.got_toxic_count
	ld [hl], 0
	ld b, 1 << PSN | 1 << TOX
.got_status
	farcall StatusTarget

	; Magic Guard only blocks the damage
	call SwitchTurn
	call GetTrueUserIgnorableAbility
	cp MAGIC_GUARD
	jmp z, SwitchTurn
	call SwitchTurn
	xor a
	ld [wNumHits], a
	ld de, ANIM_SPELLBIND_HURT
	farcall PlayBattleAnimDE_OnlyIfVisible
	call SwitchTurn
	call GetThirdMaxHP
	farcall SubtractHPFromUser
	ld hl, HurtBySpellbindText
	call StdBattleTextbox
	jmp SwitchTurn

.failed
	farcall AnimateFailedMove
	farjp PrintButItFailed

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
	ld a, [wFXAnimIDLo]
	cp GROWTH_WORK_UP
	ld de, ANIM_WORK_UP
	ld hl, WorkUpUsers
	jp z, .check_species_list
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .not_ceaseless_edge
	ld de, ANIM_STONE_AXE
	ld hl, StoneAxeUsers
	call .check_species_list
	ld de, ANIM_FOCUS_PUNCH
	ld hl, FocusPunchUsers
	jp .check_species_list
.not_ceaseless_edge
	cp SCARY_FACE_STRING_SHOT
	jr nz, .not_scary_face
	; Scary Face's slot is String Shot or Toxic Thread
	ld de, ANIM_TOXIC_THREAD
	ld hl, ToxicThreadUsers
	call .check_species_list
	ld de, ANIM_STRING_SHOT
	ld hl, StringShotUsers
	jp .check_species_list
.not_scary_face
	cp AMNESIA
	ld de, ANIM_SPELL_WARD
	ld hl, SpellbindUsers
	jp z, .check_species_list
	cp ROOST
	ld de, ANIM_ARCANE_BLOOM
	ld hl, SpellbindUsers
	jp z, .check_species_list
	cp FORESIGHT
	ld de, ANIM_AURORA_VEIL
	ld hl, AuroraVeilUsers
	jp z, .check_species_list
	cp TAILWIND
	ld de, ANIM_MAGNET_RISE
	ld hl, MagnetRiseUsers
	jp z, .check_species_list
	cp BELLY_DRUM
	ld de, ANIM_POWER_TRICK
	ld hl, PowerTrickUsers
	jp z, .check_species_list
	cp SHELL_SMASH
	ld de, ANIM_GRUDGE
	ld hl, GrudgeUsers
	jp z, .check_species_list
	cp DAZZLE
	ld de, ANIM_SEANCE
	ld hl, SeanceUsers
	jp z, .check_species_list
	cp SUNNY_DAY
	jp z, .sunny_day
	cp MOONBLAST
	ld de, ANIM_BOIL
	ld hl, BoilUsers
	jp z, .check_species_list
	cp FLAMETHROWER
	ld de, ANIM_FREEZE_DRY
	ld hl, FreezeDryUsers
	jp z, .check_species_list
	cp EXTRASENSORY
	ld de, ANIM_STEEL_EATER
	ld hl, SteelEaterUsers
	jp z, .check_species_list
	cp DREAM_EATER
	ld de, ANIM_CRYSTAL_BOLT
	ld hl, CrystalBoltUsers
	jp z, .check_species_list
	cp DRAINING_KISS
	ld de, ANIM_STORM_FRONT
	ld hl, StormFrontUsers
	jp z, .check_species_list
	cp BUBBLE_BEAM
	ld de, ANIM_LAUGHING_GAS
	ld hl, LaughingGasUsers
	jp z, .check_species_list
	cp HEAL_BELL
	jr nz, .not_heal_bell
	ld de, ANIM_AROMATHERAPY
	ld hl, AromatherapyUsers
	call .check_species_list
	ld de, ANIM_MAGUS_ROBE
	ld hl, MagusRobeUsers
	jp .check_species_list
.not_heal_bell
	cp MEAN_LOOK_SPIDER_WEB
	ld de, ANIM_SPIDER_WEB
	ld hl, SpiderWebUsers
	jp z, .check_species_list
	cp FRESH_SNACK_RECOVER
	jr nz, .not_recover
	; Recover's slot is Fresh Snack (Milk Drink animation for Miltank)
	ld de, ANIM_FRESH_SNACK
	ld hl, FreshSnackUsers
	call .check_species_list
	ld de, ANIM_MILK_DRINK
	ld hl, MilkDrinkUsers
	jp .check_species_list
.not_recover
	cp FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	jr nz, .not_fury_strikes
	ld de, ANIM_COMET_PUNCH
	ld hl, CometPunchUsers
	call .check_species_list
	ld de, ANIM_FURY_ATTACK
	ld hl, FuryAttackUsers
	jp .check_species_list
.not_fury_strikes
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .not_crabhammer
	ld de, ANIM_SHADOW_BONE
	ld hl, ShadowBoneUsers
	call .check_species_list
	ld de, ANIM_SHACKLE_SHOT
	ld hl, ShackleShotUsers
	call .check_species_list
	ld de, ANIM_AQUA_CUTTER
	ld hl, AquaCutterUsers
	call .check_species_list
	ld de, ANIM_TRIPLE_ARROWS
	ld hl, TripleArrowsUsers
	call .check_species_list
	ld de, ANIM_HIGH_HORSEPOWER
	ld hl, HighHorsepowerUsers
	jp .check_species_list
.not_crabhammer
	cp PETAL_DANCE_AEROBLAST
	jr nz, .not_petal_dance
	ld de, ANIM_AEROBLAST
	ld hl, AeroblastUsers
	call .check_species_list
	ld de, ANIM_HEAT_WAVE
	ld hl, HeatWaveUsers
	jp .check_species_list
.not_petal_dance
	cp DIG_PHANTOM_FORCE_DIVE
	jr nz, .not_dig
	ld de, ANIM_PHANTOM_FORCE
	ld hl, PhantomForceUsers
	call .check_species_list
	ld de, ANIM_DIVE
	ld hl, DiveUsers
	jp .check_species_list
.not_dig
	cp POWER_WHIP_WOOD_HAMMER
	jr nz, .not_power_whip
	ld de, ANIM_WOOD_HAMMER
	ld hl, WoodHammerUsers
	call .check_species_list
	ld de, ANIM_MEGAHORN
	ld hl, MegahornUsers
	call .check_species_list
	ld de, ANIM_SACRED_FIRE
	ld hl, SacredFireUsers
	jp .check_species_list
.not_power_whip
	cp INFERNAL_PARADE_BITTER_MALICE
	ld de, ANIM_BITTER_MALICE
	ld hl, BitterMaliceUsers
	jp z, .check_species_list
	cp FIRE_SPIN_INFESTATION
	ld de, ANIM_INFESTATION
	ld hl, InfestationUsers
	jp z, .check_species_list
	cp ROCK_THROW_VINE_WHIP
	ld de, ANIM_VINE_WHIP
	ld hl, VineWhipUsers
	jp z, .check_species_list
	cp ICE_SHARD_BULLET_PUNCH
	jr nz, .not_ice_shard
	ld de, ANIM_BULLET_PUNCH
	ld hl, BulletPunchUsers
	call .check_species_list
	ld de, ANIM_ACCELEROCK
	ld hl, AccelerockUsers
	jp .check_species_list
.not_ice_shard
	cp SHADOW_SNEAK_MACH_PUNCH
	ld de, ANIM_MACH_PUNCH
	ld hl, MachPunchUsers
	jp z, .check_species_list
	cp IRON_HEAD_HYPER_FANG
	ld de, ANIM_HYPER_FANG
	ld hl, HyperFangUsers
	jp z, .check_species_list
	cp FAKE_TEARS_METAL_SOUND
	ld de, ANIM_METAL_SOUND
	ld hl, MetalSoundUsers
	jp z, .check_species_list
	cp ROAR_SPELLBIND
	jr nz, .not_roar
	; go by the effect, so moves bounced with Magic Bounce look right
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_SPELLBIND
	ret nz
	ld a, LOW(ANIM_SPELLBIND)
	ld [wFXAnimIDLo], a
	ld a, HIGH(ANIM_SPELLBIND)
	ld [wFXAnimIDHi], a
	ret
.not_roar
	cp TELEPORT
	jr nz, .not_teleport
	; go by the effect here too, and for Growl's and Trick's slots
	ld b, EFFECT_PARTING_SHOT
	ld de, ANIM_PARTING_SHOT
	call .check_effect
	ld b, EFFECT_COACHING
	ld de, ANIM_COACHING
	jr .check_effect
.not_teleport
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
	cp BUG_BITE
	ld de, ANIM_FLIP_TURN
	ld hl, FlipTurnUsers
	jp z, .check_species_list
	cp FAKE_OUT
	ld de, ANIM_FIRST_IMPRESSION
	ld hl, FirstImpressionUsers
	jp z, .check_species_list
	cp FOUL_PLAY
	ld de, ANIM_BODY_PRESS
	ld hl, BodyPressUsers
	jp z, .check_species_list
	cp CAPTIVATE
	ld de, ANIM_EERIE_IMPULSE
	ld hl, EerieImpulseUsers
	jp z, .check_species_list
	cp BULK_UP
	ld de, ANIM_COIL
	ld hl, CoilUsers
	jp z, .check_species_list
	cp FLARE_BLITZ_WAVE_CRASH
	ld de, ANIM_WAVE_CRASH
	ld hl, WaveCrashUsers
	jp z, .check_species_list
	cp QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	jr nz, .not_quiver_dance
	ld de, ANIM_VICTORY_DANCE
	ld hl, VictoryDanceUsers
	call .check_species_list
	ld de, ANIM_NO_RETREAT
	ld hl, NoRetreatUsers
	call .check_species_list
	ld de, ANIM_WYVERN_CRY
	ld hl, WyvernCryUsers
	call .check_species_list
	ld de, ANIM_DRAGON_CHEER
	ld hl, DragonCheerUsers
	call .check_species_list
	ld de, ANIM_SHIFT_GEAR
	ld hl, ShiftGearUsers
	call .check_species_list
	ld de, ANIM_TAIL_GLOW
	ld hl, TailGlowUsers
	jp .check_species_list
.not_quiver_dance
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	jr nz, .not_fiery_dance
	ld de, ANIM_LUMINA_CRASH
	ld hl, LuminaCrashUsers
	call .check_species_list
	ld de, ANIM_OVERDRIVE
	ld hl, OverdriveUsers
	call .check_species_list
	ld de, ANIM_TORCH_SONG
	ld hl, TorchSongUsers
	jp .check_species_list
.not_fiery_dance
	cp FEINT_ATTACK
	ld de, ANIM_FLOWER_TRICK
	ld hl, FlowerTrickUsers
	jp z, .check_species_list
	cp RAGE
	ld de, ANIM_KOWTOW_CLEAVE
	ld hl, KowtowCleaveUsers
	jp z, .check_species_list
	cp ICICLE_SPEAR
	ld de, ANIM_WATER_SHURIKEN
	ld hl, WaterShurikenUsers
	jp z, .check_species_list
	cp ACID
	ld de, ANIM_AIR_CUTTER
	ld hl, AirCutterUsers
	jp z, .check_species_list
	cp BUG_BUZZ
	ld de, ANIM_SPARKLING_ARIA
	ld hl, SparklingAriaUsers
	jp z, .check_species_list
	cp SCALD
	ld de, ANIM_SCORCHING_SANDS
	ld hl, ScorchingSandsUsers
	jp z, .check_species_list
	cp MYSTIC_FIRE
	ld de, ANIM_ELECTROWEB
	ld hl, ElectrowebUsers
	call z, .check_species_list
	cp MYSTIC_FIRE
	ld de, ANIM_SPIRIT_BREAK
	ld hl, SpiritBreakUsers
	jp z, .check_species_list
	cp POWER_GEM
	ld de, ANIM_FIERY_WRATH
	ld hl, FieryWrathUsers
	jp z, .check_species_list
	cp WING_ATTACK
	ld de, ANIM_COVET
	ld hl, CovetUsers
	jp z, .check_species_list
	cp PSYSHOCK
	ld de, ANIM_NIGHT_DAZE
	ld hl, NightDazeUsers
	jp z, .check_species_list
	cp STRANGE_STEAM
	ld de, ANIM_FREEZING_GLARE
	ld hl, FreezingGlareUsers
	jp z, .check_species_list
	cp PLAY_ROUGH
	ld de, ANIM_THUNDER_KICK
	ld hl, ThunderKickUsers
	jp z, .check_species_list
	cp DIZZY_PUNCH
	ld de, ANIM_TROP_KICK
	ld hl, TropKickUsers
	jp z, .check_species_list
	cp ICICLE_CRASH
	ld de, ANIM_BLAZE_KICK
	ld hl, BlazeKickUsers
	jp z, .check_species_list
	cp EMBER
	ld de, ANIM_POWDER_SNOW
	ld hl, PowderSnowUsers
	jp z, .check_species_list
	cp MUD_SLAP_TWIN_BEAM
	ld de, ANIM_TWIN_BEAM
	ld hl, TwinBeamUsers
	jp z, .check_species_list
	cp POISONPOWDER_POISON_GAS
	ld de, ANIM_POISON_GAS
	ld hl, PoisonGasUsers
	jp z, .check_species_list
	cp ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	jr nz, .not_ancientpower
	ld de, ANIM_SILVER_WIND
	ld hl, SilverWindUsers
	call .check_species_list
	ld de, ANIM_OMINOUS_WIND
	ld hl, OminousWindUsers
	jp .check_species_list
.not_ancientpower
	cp STOMP_DIRE_CLAW
	ld de, ANIM_DIRE_CLAW
	ld hl, DireClawUsers
	jp z, .check_species_list
	cp GIGA_DRAIN_PARABOLIC_CHARGE
	ld de, ANIM_PARABOLIC_CHARGE
	ld hl, ParabolicChargeUsers
	jp z, .check_species_list
	cp ZAP_CANNON_LIGHT_OF_RUIN
	ld de, ANIM_LIGHT_OF_RUIN
	ld hl, LightOfRuinUsers
	jp z, .check_species_list
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr nz, .not_gigaton_hammer
	ld de, ANIM_METEOR_ASSAULT
	ld hl, MeteorAssaultUsers
	call .check_species_list
	ld de, ANIM_ROCK_WRECKER
	ld hl, RockWreckerUsers
	call .check_species_list
	ld de, ANIM_BLOOD_MOON
	ld hl, BloodMoonUsers
	jp .check_species_list
.not_gigaton_hammer
	cp THUNDERPUNCH_THUNDER_FANG
	ld de, ANIM_THUNDERFANG
	ld hl, ElemFangUsers
	jp z, .check_species_list
	cp FIRE_PUNCH_FIRE_FANG
	ld de, ANIM_FIRE_FANG
	ld hl, ElemFangUsers
	jp z, .check_species_list
	cp ICE_PUNCH_ICE_FANG
	ld de, ANIM_ICE_FANG
	ld hl, ElemFangUsers
	jp z, .check_species_list
	cp METRO_TRANSFORM
	ld de, ANIM_TRANSFORM
	ld hl, TransformUsers
	call z, .check_species_list
	cp SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	ld de, ANIM_CONFUSE_RAY
	ld hl, ConfuseRayUsers
	call z, .check_species_list
	cp SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	ld de, ANIM_SWEET_KISS
	ld hl, SweetKissUsers
	call z, .check_species_list
	cp SING_HYPNOSIS_SPORE
	ld de, ANIM_HYPNOSIS
	ld hl, HypnosisUsers
	call z, .check_species_list
	cp OCTAZOOKA_MIRROR_SHOT
	ld de, ANIM_MIRROR_SHOT
	ld hl, MirrorShotUsers
	call z, .check_species_list
	cp OCTAZOOKA_MIRROR_SHOT
	ld de, ANIM_THROAT_CHOP
	ld hl, ThroatChopUsers
	call z, .check_species_list
	cp SEISMIC_TOSS_NIGHT_SHADE
	ld de, ANIM_NIGHT_SHADE
	ld hl, NightShadeUsers
	call z, .check_species_list
	cp FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	ld de, ANIM_METEOR_SHOWER
	ld hl, MeteorShowerUsers
	call z, .check_species_list
	cp FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	ld de, ANIM_BOOMBURST
	ld hl, BoomburstUsers
	call z, .check_species_list
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	ld de, ANIM_HORN_LEECH
	ld hl, HornLeechUsers
	call z, .check_species_list
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	ld de, ANIM_BITTER_BLADE
	ld hl, BitterBladeUsers
	call z, .check_species_list
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	ld de, ANIM_DRUM_BEATING
	ld hl, DrumBeatingUsers
	call z, .check_species_list
	cp HYDRO_PUMP_ARMOR_CANNON
	ld de, ANIM_ARMOR_CANNON
	ld hl, ArmorCannonUsers
	call z, .check_species_list
	cp HYDRO_PUMP_ARMOR_CANNON
	ld de, ANIM_EERIE_SPELL
	ld hl, EerieSpellUsers
	call z, .check_species_list
	cp BONEMERANG_DRAGON_DARTS
	ld de, ANIM_DRAGON_DARTS
	ld hl, DragonDartsUsers
	call z, .check_species_list
	cp DRAGON_PULSE_POLLEN_PUFF
	ld de, ANIM_POLLEN_PUFF
	ld hl, PollenPuffUsers
	call z, .check_species_list
	cp STEEL_WING_PSYSHIELD_BASH
	ld de, ANIM_PSYSHIELD_BASH
	ld hl, PsyshieldBashUsers
	call z, .check_species_list
	cp FLAME_CHARGE_ESPER_WING
	ld de, ANIM_ESPER_WING
	ld hl, EsperWingUsers
	call z, .check_species_list
	cp FLAME_CHARGE_ESPER_WING
	ld de, ANIM_TRAILBLAZE
	ld hl, TrailblazeUsers
	call z, .check_species_list
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	jr nz, .not_drill_peck
	ld de, ANIM_LEAF_BLADE
	ld hl, LeafBladeUsers
	call .check_species_list
	ld de, ANIM_METEOR_MASH
	ld hl, MeteorMashUsers
	call .check_species_list
	ld de, ANIM_RAGING_BULL
	ld hl, RagingBullUsers
	call .check_species_list
	ld de, ANIM_PLASMA_FISTS
	ld hl, PlasmaFistsUsers
	call .check_species_list
	; each Paldean breed's Raging Bull has its own impact
	ld de, ANIM_RAGING_BULL_FIGHTING
	ld hl, RagingBullFightingUsers
	call .check_species_list
	ld de, ANIM_RAGING_BULL_FIRE
	ld hl, RagingBullFireUsers
	call .check_species_list
	ld de, ANIM_RAGING_BULL_WATER
	ld hl, RagingBullWaterUsers
	jp .check_species_list ; no other move can match after Drill Peck's slot
.not_drill_peck
	cp AGILITY_ROCK_POLISH
	ld de, ANIM_ROCK_POLISH
	ld hl, RockPolishUsers
	call z, .check_species_list
	cp DOUBLE_SLAP_PIN_MISSILE
	ld de, ANIM_PIN_MISSILE
	ld hl, PinMissileUsers
	call z, .check_species_list
	cp DOUBLE_SLAP_PIN_MISSILE
	ld de, ANIM_TAIL_SLAP
	ld hl, TailSlapUsers
	call z, .check_species_list
	cp SMOKESCREEN_FLASH
	ld de, ANIM_FLASH
	ld hl, FlashUsers
	call z, .check_species_list
	cp SING_HYPNOSIS_SPORE
	ld de, ANIM_SPORE
	ld hl, SporeUsers
	call z, .check_species_list
	cp SING_HYPNOSIS_SPORE
	ld de, ANIM_GRASSWHISTLE
	ld hl, GrassWhistleUsers
	jp z, .check_species_list
	cp BARRIER_IRON_DEFENSE_ACID_ARMOR
	ld de, ANIM_IRON_DEFENSE
	ld hl, IronDefenseUsers
	call z, .check_species_list
	cp BARRIER_IRON_DEFENSE_ACID_ARMOR
	ld de, ANIM_ACID_ARMOR
	ld hl, AcidArmorUsers
	call z, .check_species_list
	cp BARRIER_IRON_DEFENSE_ACID_ARMOR
	ld de, ANIM_COTTON_GUARD
	ld hl, CottonGuardUsers
	jp z, .check_species_list
	cp OVERHEAT_LEAF_DRACO
	ld de, ANIM_DRACO_METEOR
	ld hl, DracoMeteorUsers
	call z, .check_species_list
	cp OVERHEAT_LEAF_DRACO
	ld de, ANIM_LEAF_STORM
	ld hl, LeafStormUsers
	call z, .check_species_list
	cp THUNDER_WAVE_GLARE_STUN_SPORE
	ld de, ANIM_GLARE
	ld hl, GlareUsers
	call z, .check_species_list
	cp THUNDER_WAVE_GLARE_STUN_SPORE
	ld de, ANIM_STUN_SPORE
	ld hl, StunSporeUsers
	jp z, .check_species_list
	cp TACKLE_SCRATCH
	ld de, ANIM_SCRATCH
	ld hl, ScratchUsers
	jp z, .check_species_list
	cp DEFENSE_CURL_WITHDRAW_HARDEN
	ret nz

	; Defense Curl has 3 variations
	ld de, ANIM_WITHDRAW
	ld hl, WithdrawUsers
	call .check_species_list
	ld de, ANIM_HARDEN
	ld hl, HardenUsers
	jr .check_species_list

.sunny_day
	; Drought plays this animation too, and it's always Sunny Day's
	ld a, [wInAbility]
	and a
	jr nz, .reload_anim_id
	ld de, ANIM_TWILIGHT
	ld hl, TwilightNightUsers
	; fallthrough
.check_species_list
	push hl
	call GetMoveUserSpeciesForm
	pop hl
	call CheckSpeciesInList
	jr nc, .reload_anim_id
	ld a, e
	ld [wFXAnimIDLo], a
	ld a, d
	ld [wFXAnimIDHi], a
.reload_anim_id
	; leave a = [wFXAnimIDLo] for the next comparison in the chain
	ld a, [wFXAnimIDLo]
	ret
