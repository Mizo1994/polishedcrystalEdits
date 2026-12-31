TMHMPocket:
	ld a, TRUE
	ldh [hInMenu], a
	call TMHM_PocketLoop
	ld a, FALSE ; no-optimize a = 0
	ldh [hInMenu], a
	ret nc
	call PlaceHollowCursor
	ld a, [wCurTMHM]
	scf
	ret

TMHM_PocketLoop:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	call TMHM_DisplayPocketItems
	ld a, 2
	ld [w2DMenuCursorInitY], a
	ld a, 7
	ld [w2DMenuCursorInitX], a
	ld a, 1
	ld [w2DMenuNumCols], a
	ld a, 5
	sub d
	inc a
	cp 6
	jr nz, .okay
	dec a
.okay
	ld [w2DMenuNumRows], a
	ld a, $c
	ld [w2DMenuFlags1], a
	xor a
	ld [w2DMenuFlags2], a
	ld a, $20
	ld [w2DMenuCursorOffsets], a
	ld a, PAD_A | PAD_B | PAD_START | PAD_CTRL_PAD
	ld [wMenuJoypadFilter], a
	ld a, [wTMHMPocketCursor]
	and $7f
	inc a
	ld [wMenuCursorY], a
	ld a, $1
	ld [wMenuCursorX], a
	jr TMHM_ShowTMMoveDescription

TMHM_JoypadLoop:
	call DoMenuJoypadLoop
	ld b, a
	push hl
	ld hl, wTMHMPocketCursor
	ld a, $80
	and [hl]
	ld [hl], a
	ld a, [wMenuCursorY]
	dec a
	or [hl]
	ld [hl], a
	pop hl
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld a, [w2DMenuFlags2]
	bit 7, a
	jmp nz, TMHM_ScrollPocket
	ld a, b
	ld [wMenuJoypad], a
	bit B_PAD_START, a
	jr nz, TMHM_SortMenu
	bit B_PAD_A, a
	jr nz, TMHM_ChooseTMorHM
	bit B_PAD_B, a
	jr nz, TMHM_ExitPack
	and PAD_RIGHT | PAD_LEFT
	ret nz
TMHM_ShowTMMoveDescription:
	call TMHM_GetCurrentTMHM
	hlcoord 0, 12
	lb bc, 4, SCREEN_WIDTH - 2
	call Textbox
	ld a, [wCurTMHM]
	cp NUM_TMS + NUM_HMS + 1
	jr nc, .Cancel
	ld [wTempTMHM], a
	farcall GetTMHMMove
	farcall LoadTMHMIconPalette
	call SetDefaultBGPAndOBP
	ld a, [wTempTMHM]
	ld [wCurMove], a
	hlcoord 1, 14
	call PrintTMHMMoveDesc
	farcall LoadTMHMIcon
	jr TMHM_JoypadLoop

.Cancel:
	farcall ClearTMHMIcon
	jr TMHM_JoypadLoop

TMHM_SortMenu:
	or 1
	ret

TMHM_ChooseTMorHM:
	call TMHM_PlaySFX_ReadText2
	call CountTMsHMs ; This stores the count to wNumSetBits.
	ld a, [wMenuCursorY]
	dec a
	ld b, a
	ld a, [wTMHMPocketScrollPosition]
	add b
	ld b, a
	ld a, [wNumSetBits]
	cp b
	jr z, _TMHM_ExitPack ; our cursor was hovering over CANCEL
TMHM_GetCurrentTMHM:
	call TMHM_GetCurrentPocketPosition
	ld a, [wMenuCursorY]
	ld b, a
.loop
	inc c
	ld a, c
	cp NUM_TMS + NUM_HMS + 1
	jr nc, .okay
	call InnerCheckTMHM
	jr z, .loop
	dec b
	jr nz, .loop
	ld a, c
.okay
	call TMHM_GetAlpha
	ld [wCurTMHM], a
	ret

TMHM_ExitPack:
	call TMHM_PlaySFX_ReadText2
_TMHM_ExitPack:
	ld a, $2
	ld [wMenuJoypad], a
	and a
	ret

TMHM_ScrollPocket:
	ld a, b
	bit 7, a
	jr nz, .skip
	ld hl, wTMHMPocketScrollPosition
	ld a, [hl]
	and a
	jmp z, TMHM_JoypadLoop
	dec [hl]
	call TMHM_DisplayPocketItems
	jmp TMHM_ShowTMMoveDescription

.skip
	call TMHM_GetCurrentPocketPosition
	ld b, 5
.loop
	inc c
	ld a, c
	cp NUM_TMS + NUM_HMS + 1
	jmp nc, TMHM_JoypadLoop
	call InnerCheckTMHM
	jr z, .loop
	dec b
	jr nz, .loop
	ld hl, wTMHMPocketScrollPosition
	inc [hl]
	call TMHM_DisplayPocketItems
	jmp TMHM_ShowTMMoveDescription

TMHM_DisplayPocketItems:
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	jmp z, Tutorial_TMHMPocket

	hlcoord 5, 2
	lb bc, 10, 15
	call ClearBox
	call TMHM_GetCurrentPocketPosition
	ld d, $5
.loop2
	inc c
	ld a, c
	cp NUM_TMS + NUM_HMS + 1
	jr nc, .NotTMHM
	call InnerCheckTMHM
	jr z, .loop2
	ld b, a
	ld a, c
	call TMHM_GetAlpha
	ld [wTempTMHM], a
	push hl
	push de
	push bc
	call TMHMPocket_GetCurrentLineCoord
	push hl
	ld a, [wTempTMHM]
	cp NUM_TMS + 1
	jr nc, .HM
	ld de, wTempTMHM
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	jr .okay

.HM:
	push af
	sub NUM_TMS
	ld [wTempTMHM], a
	ld a, '<BOLDH>'
	ld [hli], a
	ld de, wTextDecimalByte
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum
	pop af
	ld [wTempTMHM], a
.okay
	farcall GetTMHMMove
	ld a, [wTempTMHM]
	ld [wPutativeTMHMMove], a
	call GetTMHMMoveName
	pop hl
	ld bc, 3
	add hl, bc
	push hl
	rst PlaceString
	pop hl
	pop bc
	pop de
	pop hl
	dec d
	jr nz, .loop2
	ret

.NotTMHM:
	call TMHMPocket_GetCurrentLineCoord
	inc hl
	inc hl
	inc hl
	push de
	ld de, TMHM_String_Cancel
	rst PlaceString
	pop de
	ret

TMHMPocket_GetCurrentLineCoord:
	hlcoord 5, 0
	ld bc, 2 * SCREEN_WIDTH
	ld a, 6
	sub d
	ld e, a
	; AddNTimes
.loop
	add hl, bc
	dec e
	jr nz, .loop
	ret

TMHM_String_Cancel:
	db "Cancel@"

TMHM_GetCurrentPocketPosition:
	ld a, [wTMHMPocketScrollPosition]
	ld b, a
	inc b
	ld c, -1
.loop
	inc c
	ld a, c
	cp NUM_TMS + NUM_HMS + 1
	jr z, .cancel
	call InnerCheckTMHM
	jr z, .loop
.cancel
	dec b
	jr nz, .loop
	dec c
	ret

Tutorial_TMHMPocket:
	hlcoord 9, 3
	push de
	ld de, TMHM_String_Cancel
	rst PlaceString
	pop de
	ret

TMHM_PlaySFX_ReadText2:
	push de
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	pop de
	ret

CountTMsHMs:
	ld hl, wTMsHMs
	ld b, wTMsHMsEnd - wTMsHMs
	jmp CountSetBits

TMHM_CheckSorting:
; Returns z if we should sort TMs numerically, nz if alphabetically
	push hl
	ld hl, wTMHMPocketCursor
	bit 7, [hl]
	pop hl
	ret

TMHM_GetAlpha:
; If alpha mode is enabled, convert ordered alphanumeric to internal TM number
	call TMHM_CheckSorting
	ret z
	push bc
	ld c, a
	ld b, 0
	dec c
	ld hl, TMHMListAlpha
	add hl, bc
	ld a, [hl]
	pop bc
	inc a
	ret

InnerCheckTMHM:
	and a
	ret z
	call TMHM_GetAlpha
	push bc
	push de
	dec a
	ld e, a
	ld d, 0
	ld b, CHECK_FLAG
	ld hl, wTMsHMs
	call FlagAction
	ld a, c
	pop de
	pop bc
	and a
	ret

PrintTMHMMoveDesc:
; The shared Smokescreen/Flash slot is always Flash as a TM.
	ld a, [wCurSpecies]
	cp SMOKESCREEN_FLASH
	jr nz, PrintMoveDesc
	ld de, FlashDescription
	rst PlaceString
	ret

PrintMoveDesc:
	push hl
	ld a, [wCurSpecies]
	call GetMoveDesc
	ld d, h
	ld e, l
	pop hl
	rst PlaceString
	ret

; input: a = move ID
PrintMoveDescInBattle:
	call GetMoveDesc
	jmp BattleTextbox

GetMoveDesc:
	; Let's Go partner moves share other moves' slots
	push bc
	push de
	push af
	farcall GetPartnerMoveIndex
	jr nc, .not_partner_move
	pop af
	ld e, d
	ld d, 0
	ld hl, PartnerMoveDescriptions
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	pop bc
	ret

.not_partner_move
	pop af
	pop de
	pop bc
	cp DIG_PHANTOM_FORCE_DIVE
	jr nz, .not_dig
	; Dig's slot doubles as Phantom Force
	farcall GetDigFormIndex
	and a
	ld hl, DigDescription
	ret z
	dec a
	ld hl, PhantomForceDescription
	ret z
	ld hl, DiveDescription
	ret

.not_dig
	cp FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	jr nz, .not_future_sight
	; Future Sight's slot doubles as Meteor Shower and Boomburst
	farcall GetFutureSightFormIndex
	and a
	ld hl, FutureSightDescription
	ret z
	dec a
	ld hl, MeteorShowerDescription
	ret z
	ld hl, BoomburstDescription
	ret

.not_future_sight
	cp FRESH_SNACK_RECOVER
	jr nz, .not_recover
	; Recover's slot doubles as Fresh Snack
	farcall GetRecoverFormIndex
	and a
	ld hl, RecoverDescription
	ret z
	ld hl, FreshSnackDescription
	ret

.not_recover
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	jr nz, .not_drill_peck
	; Drill Peck's slot doubles as Leaf Blade, Meteor Mash, Raging Bull,
	; Plasma Fists and Dragon Hammer
	farcall GetDrillPeckFormIndex
	and a
	ld hl, DrillPeckDescription
	ret z
	dec a
	ld hl, LeafBladeDescription
	ret z
	dec a
	ld hl, MeteorMashDescription
	ret z
	dec a
	ld hl, RagingBullDescription
	ret z
	dec a
	ld hl, PlasmaFistsDescription
	ret z
	ld hl, DragonHammerDescription
	ret

.not_drill_peck
	cp FLAME_CHARGE_ESPER_WING
	jr nz, .not_flame_charge
	; Flame Charge's slot doubles as Esper Wing and Trailblaze
	farcall GetFlameChargeFormIndex
	dec a
	ld hl, EsperWingDescription
	ret z
	; Trailblaze shares Flame Charge's description
	ld hl, FlameChargeDescription
	ret

.not_flame_charge
	cp LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	jr nz, .not_leech_life
	; Leech Life's slot doubles as Horn Leech, Bitter Blade and Drum Beating
	farcall GetLeechLifeFormIndex
	and a
	ld hl, LeechLifeDescription
	ret z
	dec a
	ld hl, HornLeechDescription
	ret z
	dec a
	ld hl, BitterBladeDescription
	ret z
	ld hl, DrumBeatingDescription
	ret

.not_leech_life
	cp HYDRO_PUMP_ARMOR_CANNON
	jr nz, .not_hydro_pump
	; Hydro Pump's slot doubles as Armor Cannon, Eerie Spell and Clanging Scales
	farcall GetHydroPumpFormIndex
	and a
	ld hl, HydroPumpDescription
	ret z
	dec a
	ld hl, ArmorCannonDescription
	ret z
	dec a
	ld hl, EerieSpellDescription
	ret z
	ld hl, ClangingScalesDescription
	ret

.not_hydro_pump
	cp POWER_WHIP_WOOD_HAMMER
	jr nz, .not_power_whip
	; Power Whip's slot doubles as Wood Hammer, Megahorn and Sacred Fire
	farcall GetPowerWhipFormIndex
	and a
	ld hl, PowerWhipDescription
	ret z
	dec a
	ld hl, WoodHammerDescription
	ret z
	dec a
	ld hl, MegahornDescription
	ret z
	ld hl, SacredFireDescription
	ret

.not_power_whip
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jr nz, .not_crabhammer
	; Crabhammer's slot doubles as Triple Arrows, Shadow Bone, Aqua Cutter,
	; High Horsepower and Shackle Shot
	farcall GetCrabhammerFormIndex
	and a
	ld hl, CrabhammerDescription
	ret z
	dec a
	ld hl, TripleArrowsDescription
	ret z
	dec a
	ld hl, ShadowBoneDescription
	ret z
	dec a
	ld hl, AquaCutterDescription
	ret z
	dec a
	ld hl, HighHorsepowerDescription
	ret z
	ld hl, ShackleShotDescription
	ret

.not_crabhammer
	cp INFERNAL_PARADE_BITTER_MALICE
	jr nz, .not_infernal_parade
	; Infernal Parade's slot doubles as Bitter Malice and Barb Barrage
	farcall GetInfernalParadeFormIndex
	and a
	ld hl, InfernalParadeDescription
	ret z
	dec a
	ld hl, BitterMaliceDescription
	ret z
	ld hl, BarbBarrageDescription
	ret

.not_infernal_parade
	cp FIRE_SPIN_INFESTATION
	jr nz, .not_fire_spin
	; Fire Spin's slot doubles as Infestation
	farcall GetFireSpinFormIndex
	and a
	ld hl, FireSpinDescription
	ret z
	ld hl, InfestationDescription
	ret

.not_fire_spin
	cp ROCK_THROW_VINE_WHIP
	jr nz, .not_rock_throw
	; Rock Throw's slot doubles as Vine Whip
	farcall GetRockThrowFormIndex
	and a
	ld hl, RockThrowDescription
	ret z
	ld hl, VineWhipDescription
	ret

.not_rock_throw
	cp ICE_SHARD_BULLET_PUNCH
	jr nz, .not_ice_shard
	; Ice Shard's slot doubles as Bullet Punch and Accelerock
	farcall GetIceShardFormIndex
	and a
	ld hl, IceShardDescription
	ret z
	dec a
	ld hl, BulletPunchDescription
	ret z
	ld hl, AccelerockDescription
	ret

.not_ice_shard
	cp SHADOW_SNEAK_MACH_PUNCH
	jr nz, .not_shadow_sneak
	; Shadow Sneak's slot doubles as Mach Punch
	farcall GetShadowSneakFormIndex
	and a
	ld hl, ShadowSneakDescription
	ret z
	ld hl, MachPunchDescription
	ret

.not_shadow_sneak
	cp FAKE_TEARS_METAL_SOUND
	jr nz, .not_fake_tears
	; Fake Tears' slot doubles as Metal Sound
	farcall GetFakeTearsFormIndex
	and a
	ld hl, FakeTearsDescription
	ret z
	ld hl, MetalSoundDescription
	ret

.not_fake_tears
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr nz, .not_gigaton_hammer
	; Gigaton Hammer's slot doubles as Meteor Assault, Rock Wrecker,
	; Blood Moon and Hydra Blast
	farcall GetGigatonHammerFormIndex
	and a
	ld hl, GigatonHammerDescription
	ret z
	dec a
	ld hl, MeteorAssaultDescription
	ret z
	dec a
	ld hl, RockWreckerDescription
	ret z
	dec a
	ld hl, BloodMoonDescription
	ret z
	ld hl, HydraBlastDescription
	ret

.not_gigaton_hammer
	cp QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	jr nz, .not_quiver_dance
	; Quiver Dance's slot doubles as Victory Dance, No Retreat, Wyvern Cry,
	; Dragon Cheer, Shift Gear, Tail Glow and Clangorous Soul
	farcall GetQuiverDanceFormIndex
	and a
	ld hl, QuiverDanceDescription
	ret z
	dec a
	ld hl, VictoryDanceDescription
	ret z
	dec a
	ld hl, NoRetreatDescription
	ret z
	dec a
	ld hl, WyvernCryDescription
	ret z
	dec a
	ld hl, DragonCheerDescription
	ret z
	dec a
	ld hl, ShiftGearDescription
	ret z
	dec a
	ld hl, TailGlowDescription
	ret z
	ld hl, ClangorousSoulDescription
	ret

.not_quiver_dance
	cp FIRE_PUNCH_FIRE_FANG
	jr z, .elem_fang
	cp ICE_PUNCH_ICE_FANG
	jr z, .elem_fang
	cp THUNDERPUNCH_THUNDER_FANG
	jr nz, .not_elem_punch
.elem_fang
	; The elemental Punch slots are Fangs (with a flinch chance) for ElemFangUsers
	push af
	farcall GetElemFangFormIndex
	and a
	jr z, .elem_punch
	pop af
	cp FIRE_PUNCH_FIRE_FANG
	ld hl, FireFangDescription
	ret z
	cp ICE_PUNCH_ICE_FANG
	ld hl, IceFangDescription
	ret z
	ld hl, ThunderFangDescription
	ret

.elem_punch
	pop af
	jmp .regular

.not_elem_punch
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	jr nz, .not_fiery_dance
	; Fiery Dance's slot doubles as Lumina Crash, Overdrive, Torch Song
	; and Chilling Water
	farcall GetFieryDanceFormIndex
	and a
	ld hl, FieryDanceDescription
	ret z
	dec a
	ld hl, LuminaCrashDescription
	ret z
	dec a
	ld hl, OverdriveDescription
	ret z
	dec a
	ld hl, TorchSongDescription
	ret z
	ld hl, ChillingWaterDescription
	ret

.not_fiery_dance
	cp CEASELESS_EDGE_STONE_AXE
	jr nz, .not_ceaseless_edge
	; Ceaseless Edge's slot doubles as Stone Axe and Focus Punch
	farcall GetCeaselessEdgeFormIndex
	and a
	ld hl, CeaselessEdgeDescription
	ret z
	dec a
	ld hl, StoneAxeDescription
	ret z
	ld hl, FocusPunchDescription
	ret

.not_ceaseless_edge
	cp MUD_SLAP_TWIN_BEAM
	jr nz, .not_mud_slap
	; Mud-Slap's slot doubles as Twin Beam
	farcall GetMudSlapFormIndex
	and a
	ld hl, MudSlapDescription
	ret z
	ld hl, TwinBeamDescription
	ret

.not_mud_slap
	cp POISONPOWDER_POISON_GAS
	jr nz, .not_poisonpowder
	; PoisonPowder's slot doubles as Poison Gas and Toxic Thread
	farcall GetPoisonPowderFormIndex
	and a
	ld hl, PoisonpowderDescription
	ret z
	dec a
	ld hl, PoisonGasDescription
	ret z
	ld hl, ToxicThreadDescription
	ret

.not_poisonpowder
	cp ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	jr nz, .not_ancientpower
	; AncientPower's slot doubles as Silver Wind and Ominous Wind
	farcall GetAncientPowerFormIndex
	and a
	ld hl, AncientpowerDescription
	ret z
	dec a
	ld hl, SilverWindDescription
	ret z
	ld hl, OminousWindDescription
	ret

.not_ancientpower
	cp STOMP_DIRE_CLAW
	jr nz, .not_stomp
	; Stomp's slot doubles as Dire Claw
	farcall GetStompFormIndex
	and a
	ld hl, StompDescription
	ret z
	ld hl, DireClawDescription
	ret

.not_stomp
	cp MYSTIC_FIRE
	jr nz, .not_mystic_fire
	; Mystic Fire's slot doubles as Spirit Break and Electroweb
	farcall GetMysticFireFormIndex
	and a
	ld hl, MysticFireDescription
	ret z
	dec a
	ld hl, SpiritBreakDescription
	ret z
	ld hl, ElectrowebDescription
	ret

.not_mystic_fire
	cp OCTAZOOKA_MIRROR_SHOT
	jr nz, .not_octazooka
	; Octazooka's slot doubles as Throat Chop (Mirror Shot shares its description)
	farcall GetOctazookaFormIndex
	and a
	ld hl, OctazookaDescription
	ret z
	ld hl, ThroatChopDescription
	ret

.not_octazooka
	cp POWER_GEM
	jr nz, .not_power_gem
	; Power Gem's slot doubles as Fiery Wrath (Dark Pulse's description) and
	; Revelation Dance
	farcall GetPowerGemFormIndex
	and a
	ld hl, PowerGemDescription
	ret z
	dec a
	ld hl, DarkPulseDescription
	ret z
	ld hl, RevelationDanceDescription
	ret

.not_power_gem
	cp WING_ATTACK
	jr nz, .not_wing_attack
	; Wing Attack's slot doubles as Covet (Thief's description)
	farcall GetWingAttackFormIndex
	and a
	ld hl, WingAttackDescription
	ret z
	ld hl, ThiefDescription
	ret

.not_wing_attack
	cp PSYSHOCK
	jr nz, .not_psyshock
	; Psyshock's slot doubles as Night Daze
	farcall GetPsyshockFormIndex
	and a
	ld hl, PsyshockDescription
	ret z
	ld hl, NightDazeDescription
	ret

.not_psyshock
	cp STRANGE_STEAM
	jr nz, .not_strange_steam
	; Strange Steam's slot doubles as Freeze Glare and Shell Side Arm
	farcall GetStrangeSteamFormIndex
	and a
	ld hl, StrangeSteamDescription
	ret z
	dec a
	ld hl, FreezingGlareDescription
	ret z
	ld hl, ShellSideArmDescription
	ret

.not_strange_steam
	cp PLAY_ROUGH
	jr nz, .not_play_rough
	; Play Rough's slot doubles as Thunder Kick
	farcall GetPlayRoughFormIndex
	and a
	ld hl, PlayRoughDescription
	ret z
	ld hl, ThunderKickDescription
	ret

.not_play_rough
	cp DIZZY_PUNCH
	jr nz, .not_dizzy_punch
	; Dizzy Punch's slot doubles as Trop Kick and Dragon Rush
	farcall GetDizzyPunchFormIndex
	and a
	ld hl, DizzyPunchDescription
	ret z
	dec a
	ld hl, TropKickDescription
	ret z
	ld hl, DragonRushDescription
	ret

.not_dizzy_punch
	cp ICICLE_CRASH
	jr nz, .not_icicle_crash
	; Icicle Crash's slot doubles as Blaze Kick
	farcall GetIcicleCrashFormIndex
	and a
	ld hl, IcicleCrashDescription
	ret z
	ld hl, BlazeKickDescription
	ret

.not_icicle_crash
	cp EMBER
	jr nz, .not_ember
	; Ember's slot doubles as Powder Snow
	farcall GetEmberFormIndex
	and a
	ld hl, EmberDescription
	ret z
	ld hl, PowderSnowDescription
	ret

.not_ember
	cp ICICLE_SPEAR
	jr nz, .not_icicle_spear
	; Icicle Spear's slot doubles as Water Shuriken
	farcall GetIcicleSpearFormIndex
	and a
	ld hl, IcicleSpearDescription
	ret z
	ld hl, WaterShurikenDescription
	ret

.not_icicle_spear
	cp MAGNITUDE
	jr nz, .not_magnitude
	; Magnitude's slot doubles as Bullet Seed
	farcall GetMagnitudeFormIndex
	and a
	ld hl, MagnitudeDescription
	ret z
	ld hl, BulletSeedDescription
	ret

.not_magnitude
	cp RAZOR_LEAF
	jr nz, .not_razor_leaf
	; Razor Leaf's slot doubles as Scale Shot
	farcall GetRazorLeafFormIndex
	and a
	ld hl, RazorLeafDescription
	ret z
	ld hl, ScaleShotDescription
	ret

.not_razor_leaf
	cp ACID
	jr nz, .not_acid
	; Acid's slot doubles as Air Cutter
	farcall GetAcidFormIndex
	and a
	ld hl, AcidDescription
	ret z
	ld hl, AirCutterDescription
	ret

.not_acid
	cp TELEPORT
	jr nz, .not_teleport
	; Teleport's slot doubles as Parting Shot, Coaching, Chilly Reception
	; and Fairy Dust
	farcall GetTeleportFormIndex
	and a
	ld hl, TeleportDescription
	ret z
	dec a
	ld hl, PartingShotDescription
	ret z
	dec a
	ld hl, CoachingDescription
	ret z
	dec a
	ld hl, ChillyReceptionDescription
	ret z
	ld hl, FairyDustDescription
	ret

.not_teleport
	cp SMOKESCREEN_FLASH
	jr nz, .not_smokescreen
	; Smokescreen's slot doubles as Flash
	farcall GetSmokescreenFormIndex
	and a
	ld hl, SmokescreenDescription
	ret z
	ld hl, FlashDescription
	ret

.not_smokescreen
	cp DOUBLE_SLAP_PIN_MISSILE
	jr nz, .not_double_slap
	; Double Slap's slot doubles as Pin Missile and Tail Slap
	farcall GetDoubleSlapFormIndex
	and a
	ld hl, DoubleSlapDescription
	ret z
	dec a
	ld hl, PinMissileDescription
	ret z
	ld hl, TailSlapDescription
	ret

.not_double_slap
	cp DOUBLE_KICK
	jr nz, .not_double_kick
	; Double Kick's slot doubles as Triple Kick
	farcall GetDoubleKickFormIndex
	and a
	ld hl, DoubleKickDescription
	ret z
	ld hl, TripleKickDescription
	ret

.not_double_kick
	cp FAKE_OUT
	jr nz, .not_fake_out
	; Fake Out's slot doubles as First Impression
	farcall GetFakeOutFormIndex
	and a
	ld hl, FakeOutDescription
	ret z
	ld hl, FirstImpressionDescription
	ret

.not_fake_out
	cp FEINT_ATTACK
	jr nz, .not_feint_attack
	; Feint Attack's slot doubles as Flower Trick
	farcall GetFeintAttackFormIndex
	and a
	ld hl, FeintAttackDescription
	ret z
	ld hl, FlowerTrickDescription
	ret

.not_feint_attack
	cp RAGE
	jr nz, .not_rage
	; Rage's slot doubles as Kowtow Cleave, Darkest Lariat, VikingCleave and
	; Sacred Sword
	farcall GetRageFormIndex
	and a
	ld hl, RageDescription
	ret z
	dec a
	ld hl, KowtowCleaveDescription
	ret z
	dec a
	ld hl, DarkestLariatDescription
	ret z
	dec a
	ld hl, VikingCleaveDescription
	ret z
	ld hl, SacredSwordDescription
	ret

.not_rage
	cp DRAGON_RAGE
	jr nz, .not_dragon_rage
	; Dragon Rage's slot doubles as Sonic Boom and Psywave
	farcall GetDragonRageFormIndex
	and a
	ld hl, DragonRageDescription
	ret z
	dec a
	ld hl, SonicboomDescription
	ret z
	ld hl, PsywaveDescription
	ret

.not_dragon_rage
	cp MEGA_DRAIN
	jr nz, .not_mega_drain
	; Mega Drain's slot doubles as Astonish
	farcall GetMegaDrainFormIndex
	and a
	ld hl, MegaDrainDescription
	ret z
	ld hl, AstonishDescription
	ret

.not_mega_drain
	cp PSYCHO_CUT
	jr nz, .not_psycho_cut
	; Psycho Cut's slot doubles as Psychic Fangs
	farcall GetPsychoCutFormIndex
	and a
	ld hl, XScissorDescription
	ret z
	ld hl, PsychicFangsDescription
	ret

.not_psycho_cut
	cp CLOSE_COMBAT
	jr nz, .not_close_combat
	; Close Combat's slot doubles as Glaive Rush
	farcall GetCloseCombatFormIndex
	and a
	ld hl, CloseCombatDescription
	ret z
	ld hl, GlaiveRushDescription
	ret

.not_close_combat
	cp SPARK
	jr nz, .not_spark
	; Spark's slot doubles as Cross Poison
	farcall GetSparkFormIndex
	and a
	ld hl, SparkDescription
	ret z
	ld hl, CrossPoisonDescription
	ret

.not_spark
	cp EXTREMESPEED
	jr nz, .not_extremespeed
	; Extreme Speed's slot doubles as Superpower
	farcall GetExtremeSpeedFormIndex
	and a
	ld hl, ExtremespeedDescription
	ret z
	ld hl, SuperpowerDescription
	ret

.not_extremespeed
	cp PECK
	jr nz, .not_peck
	; Peck's slot doubles as Branch Poke
	farcall GetPeckFormIndex
	and a
	ld hl, PeckDescription
	ret z
	ld hl, BranchPokeDescription
	ret

.not_peck
	cp WRAP
	jr nz, .not_wrap
	; Wrap's slot doubles as Mortal Spin
	farcall GetWrapFormIndex
	and a
	ld hl, WrapDescription
	ret z
	ld hl, MortalSpinDescription
	ret

.not_wrap
	cp KARATE_CHOP
	jr nz, .not_karate_chop
	; Karate Chop's slot doubles as Poison Tail
	farcall GetKarateChopFormIndex
	and a
	ld hl, KarateChopDescription
	ret z
	ld hl, PoisonTailDescription
	ret

.not_karate_chop
	cp HEAD_SMASH
	jr nz, .not_head_smash
	; Head Smash's slot doubles as Chloroblast and Headlong Rush
	farcall GetHeadSmashFormIndex
	and a
	ld hl, HeadSmashDescription
	ret z
	dec a
	ld hl, HeadlongRushDescription
	ret nz
	ld hl, ChloroblastDescription
	ret

.not_head_smash
	cp FLARE_BLITZ_WAVE_CRASH
	jr nz, .not_flare_blitz
	; Flare Blitz's slot doubles as Volt Tackle (and Wave Crash, described alike)
	farcall GetFlareBlitzFormIndex
	and a
	ld hl, FlareBlitzDescription
	ret z
	ld hl, VoltTackleDescription
	ret

.not_flare_blitz
	cp SUPER_FANG
	jr nz, .not_super_fang
	; Super Fang's slot doubles as Solar Blade
	farcall GetSuperFangFormIndex
	and a
	ld hl, SuperFangDescription
	ret z
	ld hl, SolarBladeDescription
	ret

.not_super_fang
	cp GIGA_IMPACT
	jr nz, .not_giga_impact
	; Giga Impact's slot doubles as Hyper Drill
	farcall GetGigaImpactFormIndex
	and a
	ld hl, GigaImpactDescription
	ret z
	ld hl, HyperDrillDescription
	ret

.not_giga_impact
	cp BONEMERANG_DRAGON_DARTS
	jr nz, .not_bonemerang
	; Bonemerang's slot doubles as Grav Apple (and Dragon Darts, described alike)
	farcall GetBonemerangFormIndex
	and a
	ld hl, BonemerangDescription
	ret z
	ld hl, GravAppleDescription
	ret

.not_bonemerang
	cp EARTH_POWER
	jr nz, .not_earth_power
	; Earth Power's slot doubles as Apple Acid
	farcall GetEarthPowerFormIndex
	and a
	ld hl, EarthPowerDescription
	ret z
	ld hl, AppleAcidDescription
	ret

.not_earth_power
	cp BUG_BUZZ
	jr nz, .not_bug_buzz
	; Bug Buzz's slot doubles as Sparkling Aria
	farcall GetBugBuzzFormIndex
	and a
	ld hl, BugBuzzDescription
	ret z
	ld hl, SparklingAriaDescription
	ret

.not_bug_buzz
	cp BUG_BITE
	jr nz, .not_bug_bite
	; Bug Bite's slot doubles as Flip Turn and Pluck
	farcall GetBugBiteFormIndex
	and a
	ld hl, BugBiteDescription
	ret z
	dec a
	ld hl, FlipTurnDescription
	ret z
	ld hl, PluckDescription
	ret

.not_bug_bite
	cp FOUL_PLAY
	jr nz, .not_foul_play
	; Foul Play's slot doubles as Body Press
	farcall GetFoulPlayFormIndex
	and a
	ld hl, FoulPlayDescription
	ret z
	ld hl, BodyPressDescription
	ret

.not_foul_play
	cp TRICK
	jr nz, .not_trick
	; Trick's slot doubles as Strength Sap
	farcall GetTrickFormIndex
	and a
	ld hl, TrickDescription
	ret z
	ld hl, StrengthSapDescription
	ret

.not_trick
	cp SHELL_SMASH
	jr nz, .not_shell_smash
	; Shell Smash's slot doubles as Grudge
	farcall GetShellSmashFormIndex
	and a
	ld hl, ShellSmashDescription
	ret z
	ld hl, GrudgeDescription
	ret

.not_shell_smash
	cp DAZZLE
	jr nz, .not_dazzle
	; Dazzle's slot doubles as Séance
	farcall GetDazzleFormIndex
	and a
	ld hl, DazzleDescription
	ret z
	ld hl, SeanceDescription
	ret

.not_dazzle
	cp STICKY_WEB
	jr nz, .not_sticky_web
	; Sticky Web's slot doubles as Mycelium Trap
	farcall GetStickyWebFormIndex
	and a
	ld hl, StickyWebDescription
	ret z
	ld hl, MyceliumTrapDescription
	ret

.not_sticky_web
	cp BELLY_DRUM
	jr nz, .not_belly_drum
	; Belly Drum's slot doubles as Power Trick
	farcall GetBellyDrumFormIndex
	and a
	ld hl, BellyDrumDescription
	ret z
	ld hl, PowerTrickDescription
	ret

.not_belly_drum
	cp COUNTER
	jr nz, .not_counter
	; Counter's slot doubles as Shell Trap
	farcall GetCounterFormIndex
	and a
	ld hl, CounterDescription
	ret z
	ld hl, ShellTrapDescription
	ret

.not_counter
	cp SUNNY_DAY
	jr nz, .not_sunny_day
	; Sunny Day's slot doubles as Twilight Night
	farcall GetSunnyDayFormIndex
	and a
	ld hl, SunnyDayDescription
	ret z
	ld hl, TwilightNightDescription
	ret

.not_sunny_day
	cp MOONBLAST
	jr nz, .not_moonblast
	; Moonblast's slot doubles as Boil
	farcall GetMoonblastFormIndex
	and a
	ld hl, MoonblastDescription
	ret z
	ld hl, BoilDescription
	ret

.not_moonblast
	cp FLAMETHROWER
	jr nz, .not_flamethrower
	; Flamethrower's slot doubles as Freeze-Dry
	farcall GetFlamethrowerFormIndex
	and a
	ld hl, FlamethrowerDescription
	ret z
	ld hl, FreezeDryDescription
	ret

.not_flamethrower
	cp EXTRASENSORY
	jr nz, .not_extrasensory
	; Extrasensory's slot doubles as Steel Eater
	farcall GetExtrasensoryFormIndex
	and a
	ld hl, ExtrasensoryDescription
	ret z
	ld hl, SteelEaterDescription
	ret

.not_extrasensory
	cp DREAM_EATER
	jr nz, .not_dream_eater
	; Dream Eater's slot doubles as Crystal Bolt
	farcall GetDreamEaterFormIndex
	and a
	ld hl, DreamEaterDescription
	ret z
	ld hl, CrystalBoltDescription
	ret

.not_dream_eater
	cp BUBBLE_BEAM
	jr nz, .not_bubble_beam
	; Bubble Beam's slot doubles as Laughing Gas
	farcall GetBubbleBeamFormIndex
	and a
	ld hl, BubbleBeamDescription
	ret z
	ld hl, LaughingGasDescription
	ret

.not_bubble_beam
	cp WATER_PULSE
	jr nz, .not_water_pulse
	; Water Pulse's slot doubles as Terrain Pulse
	farcall GetWaterPulseFormIndex
	and a
	ld hl, WaterPulseDescription
	ret z
	ld hl, TerrainPulseDescription
	ret

.not_water_pulse
	cp WILD_CHARGE
	jr nz, .not_wild_charge
	; Wild Charge's slot doubles as Rage Fist
	farcall GetWildChargeFormIndex
	and a
	ld hl, WildChargeDescription
	ret z
	ld hl, RageFistDescription
	ret

.not_wild_charge
	cp DRAINING_KISS
	jr nz, .not_draining_kiss
	; Draining Kiss's slot doubles as Storm Front
	farcall GetDrainingKissFormIndex
	and a
	ld hl, DrainKissDescription
	ret z
	ld hl, StormFrontDescription
	ret

.not_draining_kiss
	cp HI_JUMP_KICK
	jr nz, .not_hi_jump_kick
	; High Jump Kick's slot doubles as Dragon Tail and Supercell Slam
	farcall GetHiJumpKickFormIndex
	and a
	ld hl, HiJumpKickDescription
	ret z
	dec a
	ld hl, DragonTailDescription
	ret z
	ld hl, SupercellSlamDescription
	ret

.not_hi_jump_kick
	cp CAPTIVATE
	jr nz, .not_captivate
	; Captivate's slot doubles as Eerie Impulse
	farcall GetCaptivateFormIndex
	and a
	ld hl, CaptivateDescription
	ret z
	ld hl, EerieImpulseDescription
	ret

.not_captivate
	cp BULK_UP
	jr nz, .not_bulk_up
	; Bulk Up's slot doubles as Coil
	farcall GetBulkUpFormIndex
	and a
	ld hl, BulkUpDescription
	ret z
	ld hl, CoilDescription
	ret

.not_bulk_up
	cp GROWL
	jr nz, .not_growl
	; Growl's slot doubles as Noble Roar
	farcall GetGrowlFormIndex
	and a
	ld hl, GrowlDescription
	ret z
	ld hl, NobleRoarDescription
	ret

.not_growl
	cp GIGA_DRAIN_PARABOLIC_CHARGE
	jr nz, .not_giga_drain
	; Giga Drain's slot doubles as Parabolic Charge
	farcall GetGigaDrainFormIndex
	and a
	ld hl, GigaDrainDescription
	ret z
	ld hl, ParabolicChargeDescription
	ret

.not_giga_drain
	cp ZAP_CANNON_LIGHT_OF_RUIN
	jr nz, .not_zap_cannon
	; Zap Cannon's slot doubles as Light of Ruin
	farcall GetZapCannonFormIndex
	and a
	ld hl, ZapCannonDescription
	ret z
	ld hl, LightOfRuinDescription
	ret

.not_zap_cannon
	cp PETAL_DANCE_AEROBLAST
	jr nz, .not_petal_dance
	; Petal Dance's slot doubles as Aeroblast and Heat Wave
	farcall GetPetalDanceFormIndex
	and a
	ld hl, PetalDanceDescription
	ret z
	dec a
	ld hl, AeroblastDescription
	ret z
	ld hl, HeatWaveDescription
	ret

.not_petal_dance
	cp ROAR_SPELLBIND
	jr nz, .not_roar
	; Roar's slot doubles as Spellbind
	farcall GetRoarFormIndex
	and a
	ld hl, RoarDescription
	ret z
	ld hl, SpellbindDescription
	ret

.not_roar
	cp AMNESIA
	jr nz, .not_amnesia
	; Amnesia's slot doubles as Spell Ward
	farcall GetRoarFormIndex ; Spell Ward users are the Spellbind users
	and a
	ld hl, AmnesiaDescription
	ret z
	ld hl, SpellWardDescription
	ret

.not_amnesia
	cp ROOST
	jr nz, .not_roost
	; Roost's slot doubles as Arcane Bloom
	farcall GetRoarFormIndex ; Arcane Bloom users are the Spellbind users
	and a
	ld hl, RoostDescription
	ret z
	ld hl, ArcaneBloomDescription
	ret

.not_roost
	cp TAILWIND
	jr nz, .not_tailwind
	; Tailwind's slot doubles as Magnet Rise
	farcall GetTailwindFormIndex
	and a
	ld hl, TailwindDescription
	ret z
	ld hl, MagnetRiseDescription
	ret

.not_tailwind
	cp HEAL_BELL
	jr nz, .not_heal_bell
	; Heal Bell's slot doubles as Aromatherapy and Magus Robe
	farcall GetHealBellFormIndex
	and a
	ld hl, HealBellDescription
	ret z
	dec a
	ld hl, AromatherapyDescription
	ret z
	ld hl, MagusRobeDescription
	ret

.not_heal_bell
	cp AQUA_TAIL
	jr nz, .not_aqua_tail
	; Aqua Tail's slot doubles as Mountain Gale
	farcall GetAquaTailFormIndex
	and a
	ld hl, AquaTailDescription
	ret z
	ld hl, MountainGaleDescription
	ret

.not_aqua_tail
	cp VENOSHOCK
	jr nz, .not_venoshock
	; Venoshock's slot doubles as Gravel Storm
	farcall GetVenoshockFormIndex
	and a
	ld hl, VenoshockDescription
	ret z
	ld hl, GravelStormDescription
	ret

.not_venoshock
	cp TAUNT
	jr nz, .not_taunt
	; Taunt's slot doubles as Powder Dust
	farcall GetTauntFormIndex
	and a
	ld hl, TauntDescription
	ret z
	ld hl, PowderDustDescription
	ret

.not_taunt
	cp MINIMIZE
	jr nz, .not_minimize
	; Minimize's slot doubles as Defog and Baneful Bunker
	farcall GetMinimizeFormIndex
	and a
	ld hl, MinimizeDescription
	ret z
	dec a
	ld hl, DefogDescription
	ret z
	ld hl, BanefulBunkerDescription
	ret

.not_minimize
	cp FORESIGHT
	jr nz, .not_foresight
	; Foresight's slot doubles as Aurora Veil
	farcall GetForesightFormIndex
	and a
	ld hl, ForesightDescription
	ret z
	ld hl, AuroraVeilDescription
	ret

.not_foresight
	cp METRO_TRANSFORM
	jr z, .metronome
	cp BARRIER_IRON_DEFENSE_ACID_ARMOR
	jr nz, .regular
	; Barrier's slot doubles as Iron Defense, Acid Armor and Cotton Guard
	farcall GetBarrierFormIndex
	dec a
	ld hl, IronDefenseDescription
	ret z
	dec a
	ld hl, AcidArmorDescription
	ret z
	dec a
	ld hl, CottonGuardDescription
	ret z
	ld hl, BarrierDescription
	ret

.metronome
	; Metronome's slot doubles as Transform (Ditto)
	farcall GetMetronomeFormIndex
	dec a
	ld hl, TransformDescription
	ret z
	ld hl, MetronomeDescription
	ret

.regular
	dec a
	ld c, a
	ld b, 0
	ld hl, MoveDescriptions
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

AskTeachTMHM:
	ld hl, wOptions1
	ld a, [hl]
	push af
	res NO_TEXT_SCROLL, [hl]
	ld a, [wCurTMHM]
	ld [wTempTMHM], a
	farcall GetTMHMMove
	ld a, [wTempTMHM]
	ld [wPutativeTMHMMove], a
	call GetTMHMMoveName
	call CopyName1
	ld hl, Text_BootedTM ; Booted up a TM
	ld a, [wCurTMHM]
	cp HM01 + 1
	jr c, .TM

	ld hl, Text_BootedHM ; Booted up an HM
.TM:
	call PrintText
	ld de, SFX_CHOOSE_PC_OPTION
	call WaitPlaySFX
	call TextCommand_PROMPT_BUTTON
	ld hl, Text_ItContained
	call PrintText
	call YesNoBox
	pop bc
	ld a, b
	ld [wOptions1], a
	ret

ChooseMonToLearnTMHM:
	ld hl, wStringBuffer2
	ld de, wTMHMMoveNameBackup
	ld bc, MOVE_NAME_LENGTH
	rst CopyBytes
	call ClearBGPalettes
ChooseMonToLearnTMHM_NoRefresh:
	farcall LoadPartyMenuGFX
	farcall InitPartyMenuWithCancel
	farcall InitPartyMenuGFX
	ld a, [wPutativeTMHMMove]
	and a
	ld a, PARTYMENUACTION_TEACH_TMHM
	jr nz, .got_text
	ld a, PARTYMENUACTION_MOVE_RELEARNER
.got_text
	ld [wPartyMenuActionText], a
.loopback
	farcall WritePartyMenuTilemap
	farcall PlacePartyMenuText
	call ApplyTilemapInVBlank
	call SetDefaultBGPAndOBP
	call DelayFrame
	farcall PartyMenuSelect
	ret c
	push af
	ld a, MON_IS_EGG
	call GetPartyParamLocationAndValue
	bit MON_IS_EGG_F, a
	pop bc ; now contains the former contents of af
	jr nz, .egg
	push bc
	ld hl, wTMHMMoveNameBackup
	ld de, wStringBuffer2
	ld bc, MOVE_NAME_LENGTH
	rst CopyBytes
	pop af ; now contains the original contents of af
	ret

.egg
	push hl
	push de
	push bc
	push af
	ld de, SFX_WRONG
	call PlaySFX
	call WaitSFX
	pop af
	pop bc
	pop de
	pop hl
	jr .loopback

TeachTMHM:
	ld a, MON_FORM
	call GetPartyParamLocationAndValue
	and SPECIESFORM_MASK
	ld [wCurForm], a
	farcall CanLearnTMHMMove

	push bc
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	pop bc

	ld a, c
	and a
	jr nz, .compatible
	push de
	ld de, SFX_WRONG
	call PlaySFX
	pop de
	ld hl, Text_TMHMNotCompatible
	call PrintText
	jr .nope

.compatible
	call KnowsMove
	jr c, .nope

; Keep the TM flag set while learning either a TM or HM.
	ld hl, wForgettingMove
	set LEARNING_TM_F, [hl]
	farcall LearnMove
	ld hl, wForgettingMove
	res LEARNING_TM_F, [hl]
	ld a, b
	and a
	jr z, .nope

	ld a, [wCurTMHM]
	call IsHM
	ret c

	ld c, HAPPINESS_LEARNMOVE
	farcall ChangeHappiness
	jr .learned_move

.nope
	and a
	ret

.learned_move
	scf
	ret

_GetTMHMName::
; Get TM/HM name by item id wNamedObjectIndex.
	push hl
	push de
	push bc
	ld a, [wNamedObjectIndex]
	push af

; TM/HM prefix
	cp HM01
	push af
	jr c, .TM

	ld hl, .HMText
	ld bc, .HMTextEnd - .HMText
	jr .copy

.TM:
	ld hl, .TMText
	ld bc, .TMTextEnd - .TMText

.copy
	ld de, wStringBuffer1
	rst CopyBytes

; TM/HM number
	ld a, [wNamedObjectIndex]
	ld c, a

; HM numbers start from 51, not 1
	pop af
	ld a, c
	jr c, .not_hm
	sub NUM_TMS
.not_hm
	inc a

; Divide and mod by 10 to get the top and bottom digits respectively
	ld b, '0'
.mod10
	sub 10
	jr c, .done_mod
	inc b
	jr .mod10
.done_mod
	add 10

	push af
	ld a, b
	ld [de], a
	inc de
	pop af

	ld b, '0'
	add b
	ld [de], a

; End the string
	inc de
	ld a, '@'
	ld [de], a

	pop af
	ld [wNamedObjectIndex], a
	pop bc
	pop de
	pop hl
	ld de, wStringBuffer1
	ret

.TMText:
	db "TM"
.TMTextEnd:
	db "@"

.HMText:
	db "HM"
.HMTextEnd:
	db "@"

IsHM::
	cp HM01
	jr c, .NotHM
	scf
	ret
.NotHM:
	and a
	ret

KnowsMove:
	ld a, MON_MOVES
	call GetPartyParamLocationAndValue
	ld a, [wPutativeTMHMMove]
	ld b, a
	ld c, NUM_MOVES
.loop
	ld a, [hli]
	cp b
	jr z, .knows_move
	dec c
	jr nz, .loop
	and a
	ret

.knows_move
	ld hl, .Text_knows
	call PrintText
	scf
	ret

.Text_knows:
	; knows @ .
	text_farend _KnowsMoveText
Text_BootedTM:
	; Booted up a TM.
	text_farend _BootedTMText
Text_BootedHM:
	; Booted up an HM.
	text_farend _BootedHMText
Text_ItContained:
	; It contained @ . Teach @ to a #MON?
	text_farend _ContainedMoveText
Text_TMHMNotCompatible:
	; is not compatible with @ . It can't learn @ .
	text_farend _TMHMNotCompatibleText
INCLUDE "data/moves/tmhm_order.asm"
