; move ids
; indexes for:
; - Moves (see data/moves/moves.asm)
; - MoveNames (see data/moves/names.asm)
; - MoveDescriptions (see data/moves/descriptions.asm)
; - BattleAnimations (see data/moves/animation_pointers.asm)
	const_def
	const NO_MOVE       ; $00
	const ACROBATICS    ; $01
	const KARATE_CHOP   ; $02 (Poison Tail for PoisonTailUsers)
	const DOUBLE_SLAP_PIN_MISSILE ; $03 (Double Slap; Pin Missile or Tail Slap for some Pokemon)
	const AERIAL_ACE    ; $04
	const DRAGON_CLAW   ; $05
	const PAY_DAY       ; $06
	const FIRE_PUNCH_FIRE_FANG    ; $07
	const ICE_PUNCH_ICE_FANG     ; $08
	const THUNDERPUNCH_THUNDER_FANG  ; $09
	const HEAD_SMASH    ; $0a (Chloroblast for ChloroblastUsers, Headlong Rush for HeadlongRushUsers; ported from 10bit-moves; uses the old Iron Defense slot)
	const X_SCISSOR     ; $0b
	const NIGHT_SLASH   ; $0c
	const AIR_SLASH     ; $0d
	const SWORDS_DANCE  ; $0e
	const CUT           ; $0f
	const GUST          ; $10
	const WING_ATTACK   ; $11 (Covet for CovetUsers)
	const SUCKER_PUNCH  ; $12
	const FLY           ; $13
	const DAZZLINGLEAM  ; $14
	const VOLT_SWITCH   ; $15
	const GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; $16 (Meteor Assault, Rock Wrecker, Blood Moon or Hydra Blast for some Pokemon)
	const STOMP_DIRE_CLAW ; $17 (Stomp; Dire Claw for some Pokemon)
	const DOUBLE_KICK   ; $18 (Triple Kick for TripleKickUsers)
	const FLARE_BLITZ_WAVE_CRASH ; $19 (Flare Blitz; Wave Crash or Volt Tackle for some Pokemon)
	const STONE_EDGE    ; $1a
	const FOCUS_BLAST   ; $1b
	const TOXIC_SPIKES  ; $1c
	const HEADBUTT      ; $1d
	const SNARL        ; $1e
	const TRICK         ; $1f
	const HEX           ; $20
	const TACKLE_SCRATCH ; $21 (Tackle, Scratch for ScratchUsers or Pound for PoundUsers)
	const BODY_SLAM     ; $22
	const WRAP          ; $23 (Mortal Spin for MortalSpinUsers)
	const QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; $24 (Victory Dance, No Retreat, Wyvern Cry, Dragon Cheer, Shift Gear or Clangorous Soul for some Pokemon)
	const THRASH        ; $25
	const DOUBLE_EDGE   ; $26
	const HAIL          ; $27
	const POISON_STING  ; $28
	const U_TURN        ; $29
	const FLATTER       ; $2a
	const LEER          ; $2b
	const BITE          ; $2c
	const GROWL         ; $2d (Noble Roar for NobleRoarUsers)
	const ROAR_SPELLBIND ; $2e (Spellbind for some Pokemon)
	const SING_HYPNOSIS_SPORE          ; $2f
	const SUPERSONIC_CONFUSE_RAY_SWEET_KISS    ; $30
	const FELL_STINGER  ; $31 (new move; uses the old Sonic Boom/Acid Armor free slot)
	const DISABLE       ; $32
	const ACID          ; $33 (Air Cutter for AirCutterUsers)
	const EMBER         ; $34 (Powder Snow for PowderSnowUsers)
	const FLAMETHROWER  ; $35 (Freeze-Dry for FreezeDryUsers)
	const CALM_MIND     ; $36
	const WATER_GUN     ; $37
	const HYDRO_PUMP_ARMOR_CANNON    ; $38 (Eerie Spell for EerieSpellUsers, Clanging Scales for ClangingScalesUsers)
	const SURF          ; $39
	const ICE_BEAM      ; $3a
	const BLIZZARD      ; $3b
	const PSYBEAM       ; $3c
	const BUBBLE_BEAM   ; $3d (Laughing Gas for LaughingGasUsers)
	const AURORA_BEAM   ; $3e
	const HYPER_BEAM    ; $3f
	const PECK          ; $40 (Branch Poke for BranchPokeUsers)
	const DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; $41 (Leaf Blade, Meteor Mash, Raging Bull, Plasma Fists or Dragon Hammer for some Pokemon)
	const CLOSE_COMBAT  ; $42 (Glaive Rush for GlaiveRushUsers)
	const LOW_KICK      ; $43
	const COUNTER       ; $44 (Shell Trap for ShellTrapUsers)
	const SEISMIC_TOSS_NIGHT_SHADE  ; $45
	const STRENGTH      ; $46
	const ABSORB        ; $47
	const MEGA_DRAIN    ; $48 (Astonish for AstonishUsers)
	const LEECH_SEED    ; $49
	const GROWTH_WORK_UP        ; $4a
	const RAZOR_LEAF    ; $4b (Scale Shot for ScaleShotUsers)
	const SOLAR_BEAM    ; $4c
	const POISONPOWDER_POISON_GAS ; $4d (PoisonPowder; Poison Gas or Toxic Thread for some Pokemon)
	const DAZZLE        ; $4e (Séance for SeanceUsers)
	const SLEEP_POWDER  ; $4f
	const PETAL_DANCE_AEROBLAST ; $50 (Aeroblast or Heat Wave for some Pokemon)
	const DRILL_RUN     ; $51
	const DRAGON_RAGE   ; $52 (Sonic Boom or Psywave for some Pokemon)
	const FIRE_SPIN_INFESTATION ; $53
	const THUNDERSHOCK  ; $54
	const THUNDERBOLT   ; $55
	const THUNDER_WAVE_GLARE_STUN_SPORE ; $56 (Thunder Wave; Glare or Stun Spore for some Pokemon)
	const THUNDER       ; $57
	const ROCK_THROW_VINE_WHIP ; $58
	const EARTHQUAKE    ; $59
	const AVALANCHE     ; $5a
	const DIG_PHANTOM_FORCE_DIVE           ; $5b
	const TOXIC         ; $5c
	const CONFUSION     ; $5d
	const PSYCHIC_M     ; $5e
	const INFERNAL_PARADE_BITTER_MALICE ; $5f (Barb Barrage for BarbBarrageUsers)
	const HONE_CLAWS    ; $60
	const AGILITY_ROCK_POLISH       ; $61
	const QUICK_ATTACK  ; $62
	const RAGE          ; $63 (Kowtow Cleave for KowtowCleaveUsers, Darkest Lariat for DarkestLariatUsers, VikingCleave for VikingCleaveUsers, Sacred Sword for SacredSwordUsers)
	const TELEPORT      ; $64 (Parting Shot, Coaching, Chilly Reception or Fairy Dust for some Pokemon)
	const STICKY_WEB    ; $65 (Mycelium Trap for MyceliumTrapUsers; was a free slot; Night Shade is now SEISMIC_TOSS_NIGHT_SHADE for Night Shade users)
	const DRAGON_PULSE_POLLEN_PUFF  ; $66
	const SCREECH       ; $67
	const DOUBLE_TEAM   ; $68
	const FRESH_SNACK_RECOVER       ; $69
	const ROCK_BLAST    ; $6a
	const MINIMIZE      ; $6b (Defog for DefogUsers, Baneful Bunker for BanefulBunkerUsers)
	const SMOKESCREEN_FLASH ; $6c (Flash for Flash users)
	const PSYCHO_CUT ; $6d (Psychic Fangs for PsychicFangsUsers)
	const AQUA_TAIL     ; $6e (Mountain Gale for MountainGaleUsers)
	const DEFENSE_CURL_WITHDRAW_HARDEN  ; $6f
	const BARRIER_IRON_DEFENSE_ACID_ARMOR       ; $70
	const LIGHT_SCREEN  ; $71
	const HAZE          ; $72
	const REFLECT       ; $73
	const FOCUS_ENERGY  ; $74
	const FLASH_CANNON  ; $75
	const METRO_TRANSFORM     ; $76
	const SCALD         ; $77 (Scorching Sands for ScorchingSandsUsers)
	const TRICK_ROOM    ; $78
	const SKILL_SWAP    ; $79
	const LICK          ; $7a
	const GUNK_SHOT     ; $7b
	const VENOSHOCK     ; $7c (Gravel Storm for GravelStormUsers)
	const EARTH_POWER   ; $7d (Apple Acid for AppleAcidUsers)
	const FIRE_BLAST    ; $7e
	const WATERFALL     ; $7f
	const ICICLE_CRASH  ; $80 (Blaze Kick for BlazeKickUsers)
	const SWIFT         ; $81
	const IRON_HEAD_HYPER_FANG ; $82 (Hyper Fang for some Pokemon)
	const ICICLE_SPEAR  ; $83 (Water Shuriken for WaterShurikenUsers)
	const BULLDOZE      ; $84
	const AMNESIA       ; $85 (Spell Ward for SpellbindUsers)
	const ROOST         ; $86 (Arcane Bloom for SpellbindUsers)
	const TAUNT         ; $87 (new move; uses the old Fresh Snack slot, Fresh Snack is now FRESH_SNACK_RECOVER; Powder Dust for PowderDustUsers)
	const HI_JUMP_KICK  ; $88 (Dragon Tail for DragonTailUsers, Supercell Slam for SupercellSlamUsers)
	const WISH          ; $89 (was a free slot; Mirror Shot is now OCTAZOOKA_MIRROR_SHOT for Mirror Shot users)
	const DREAM_EATER   ; $8a (Crystal Bolt for CrystalBoltUsers)
	const POISON_JAB    ; $8b
	const FAKE_TEARS_METAL_SOUND ; $8c (Metal Sound for some Pokemon)
	const LEECH_LIFE_HORN_LEECH_BITTER_BLADE    ; $8d (Drum Beating for DrumBeatingUsers)
	const DRAINING_KISS ; $8e (Storm Front for StormFrontUsers)
	const BRAVE_BIRD    ; $8f
	const FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; $90 (Lumina Crash, Overdrive, Torch Song or Chilling Water for some Pokemon)
	const WATER_PULSE   ; $91 (Terrain Pulse for TerrainPulseUsers)
	const DIZZY_PUNCH   ; $92 (Trop Kick for TropKickUsers, Dragon Rush for DragonRushUsers)
	const POISON_FANG   ; $93
	const STRANGE_STEAM ; $94 (Freeze Glare for FreezingGlareUsers, Shell Side Arm for ShellSideArmUsers)
	const EXTRASENSORY  ; $95 (Steel Eater for SteelEaterUsers)
	const SIGNAL_BEAM  ; $96
	const DRAGON_DANCE  ; $97
	const CRABHAMMER_SHADOW_BONE_AQUA_CUTTER    ; $98
	const EXPLOSION     ; $99
	const FURY_STRIKES_COMET_PUNCH_FURY_ATTACK  ; $9a
	const BONEMERANG_DRAGON_DARTS    ; $9b (Dragon Darts or Grav Apple for some Pokemon)
	const REST          ; $9c
	const ROCK_SLIDE    ; $9d
	const CAPTIVATE     ; $9e
	const BULK_UP       ; $9f (Coil for CoilUsers)
	const OVERHEAT_LEAF_DRACO ; $a0 (Overheat; Leaf Storm for Grass, Draco Meteor for Dragon)
	const TRI_ATTACK    ; $a1
	const SUPER_FANG    ; $a2 (Solar Blade for SolarBladeUsers)
	const SLASH         ; $a3
	const SUBSTITUTE    ; $a4
	const GIGA_IMPACT   ; $a5 (Hyper Drill for HyperDrillUsers)
	const SKETCH        ; $a6
	const DRAIN_PUNCH   ; $a7
	const THIEF         ; $a8
	const WILL_O_WISP   ; $a9
	const ZEN_HEADBUTT  ; $aa
	const FACADE        ; $ab
	const FLAME_CHARGE_ESPER_WING  ; $ac
	const HYPER_VOICE   ; $ad
	const CURSE         ; $ae
	const GYRO_BALL     ; $af
	const ENERGY_BALL   ; $b0
	const TAILWIND      ; $b1 (new move; uses the old Aeroblast slot; Magnet Rise for MagnetRiseUsers)
	const SEED_BOMB     ; $b2
	const REVERSAL      ; $b3
	const SHADOW_SNEAK_MACH_PUNCH ; $b4 (Mach Punch for some Pokemon)
	const ICE_SHARD_BULLET_PUNCH ; $b5 (Bullet Punch for some Pokemon)
	const PROTECT       ; $b6
	const FAKE_OUT      ; $b7
	const SCARY_FACE_STRING_SHOT ; $b8 (String Shot for bug Pokemon)
	const FEINT_ATTACK  ; $b9 (Flower Trick for FlowerTrickUsers)
	const SHOCKWAVE   ; $ba
	const BELLY_DRUM    ; $bb (Power Trick for PowerTrickUsers)
	const SLUDGE_BOMB   ; $bc
	const MUD_SLAP_TWIN_BEAM ; $bd (Mud-Slap; Twin Beam for some Pokemon)
	const OCTAZOOKA_MIRROR_SHOT     ; $be (Mirror Shot or Throat Chop for some Pokemon)
	const SPIKES        ; $bf
	const ZAP_CANNON_LIGHT_OF_RUIN    ; $c0
	const FORESIGHT     ; $c1 (Aurora Veil for AuroraVeilUsers)
	const DESTINY_BOND  ; $c2
	const PERISH_SONG   ; $c3
	const ICY_WIND      ; $c4
	const POWER_GEM     ; $c5 (Fiery Wrath for FieryWrathUsers, Revelation Dance for RevelationDanceUsers)
	const WILD_CHARGE   ; $c6 (Rage Fist for RageFistUsers)
	const POWER_WHIP_WOOD_HAMMER    ; $c7
	const OUTRAGE       ; $c8
	const SANDSTORM     ; $c9
	const GIGA_DRAIN_PARABOLIC_CHARGE ; $ca (Giga Drain; Parabolic Charge for some Pokemon)
	const ENDURE        ; $cb
	const CHARM         ; $cc (Feather Dance for FeatherDanceUsers)
	const ROLLOUT       ; $cd
	const CEASELESS_EDGE_STONE_AXE ; $ce (Ceaseless Edge; Stone Axe or Focus Punch for some Pokemon)
	const SWAGGER       ; $cf
	const SHELL_SMASH   ; $d0 (Grudge for GrudgeUsers)
	const SPARK         ; $d1 (Cross Poison for CrossPoisonUsers)
	const BUG_BITE      ; $d2 (Flip Turn for FlipTurnUsers, Pluck for PluckUsers)
	const STEEL_WING_PSYSHIELD_BASH    ; $d3
	const MEAN_LOOK_SPIDER_WEB ; $d4 (Spider Web for the Spinarak line)
	const ATTRACT       ; $d5
	const SLEEP_TALK    ; $d6
	const HEAL_BELL     ; $d7 (Aromatherapy or Magus Robe for some Pokemon)
	const RETURN        ; $d8
	const PSYSHOCK      ; $d9 (Night Daze for NightDazeUsers)
	const BUG_BUZZ      ; $da (Sparkling Aria for SparklingAriaUsers)
	const SAFEGUARD     ; $db
	const PAIN_SPLIT    ; $dc
	const FOUL_PLAY     ; $dd (was Sacred Fire, now in Power Whip's slot)
	const MAGNITUDE     ; $de (Bullet Seed for BulletSeedUsers)
	const DYNAMICPUNCH  ; $df
	const MYSTIC_FIRE   ; $e0 (Spirit Break for SpiritBreakUsers, Electroweb for ElectrowebUsers; was Megahorn, which now shares Power Whip's slot)
	const DRAGONBREATH  ; $e1
	const BATON_PASS    ; $e2
	const ENCORE        ; $e3
	const PURSUIT       ; $e4
	const RAPID_SPIN    ; $e5
	const SHADOW_CLAW   ; $e6
	const IRON_TAIL     ; $e7
	const METAL_CLAW    ; $e8
	const AURA_SPHERE   ; $e9 (Regal Burst for EeveePartnerMoveUsers)
	const HEALINGLIGHT  ; $ea
	const HURRICANE     ; $eb
	const KNOCK_OFF     ; $ec
	const HIDDEN_POWER  ; $ed
	const CROSS_CHOP    ; $ee
	const AQUA_JET      ; $ef
	const RAIN_DANCE    ; $f0
	const SUNNY_DAY     ; $f1 (Twilight Night for TwilightNightUsers)
	const CRUNCH        ; $f2
	const MIRROR_COAT   ; $f3
	const NASTY_PLOT    ; $f4
	const EXTREMESPEED  ; $f5 (Superpower for SuperpowerUsers)
	const ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; $f6 (Silver Wind or Ominous Wind for some Pokemon)
	const SHADOW_BALL   ; $f7
	const FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST  ; $f8
	const ROCK_SMASH    ; $f9
if !DEF(FAITHFUL)
DEF BRICK_BREAK EQU ROCK_SMASH
endc
	const WHIRLPOOL     ; $fa
	const DARK_PULSE    ; $fb
	const MOONBLAST     ; $fc (Boil for BoilUsers)
	const PLAY_ROUGH    ; $fd (Thunder Kick for ThunderKickUsers)
	const DISARM_VOICE  ; $fe
	const STRUGGLE      ; $ff
DEF NUM_ATTACKS EQU const_value - 1

; givepoke special move: a chance of a random egg move, like for wild Pokémon
; (never a real gift move, so it can share its value with Struggle)
DEF EGG_MOVE_CHANCE EQU STRUGGLE
; Battle animations use the same constants as the moves up to this point
	; These animations don't play if battle anims are disabled.
	const_next $100
	; Pseudo-moves (replaces default move anim for certain species)
	const ANIM_FURY_ATTACK        ; $100
	const ANIM_MILK_DRINK         ; $101
	const ANIM_WITHDRAW           ; $102
	const ANIM_THUNDERFANG        ; $103
	const ANIM_FIRE_FANG          ; $104
	const ANIM_ICE_FANG           ; $105
	const ANIM_HARDEN             ; $106
	const ANIM_SCRATCH            ; $107
	const ANIM_IRON_DEFENSE       ; $108 (Barrier move ID)
	const ANIM_ACID_ARMOR         ; $109 (Barrier move ID)
	const ANIM_HYPNOSIS           ; $10a (Sing move ID)
	const ANIM_CONFUSE_RAY        ; $10b (Supersonic move ID)
	const ANIM_SWEET_KISS         ; $10c (Supersonic move ID)
	const ANIM_TRANSFORM          ; $108 (Metronome move ID, Ditto)
	const ANIM_WORK_UP            ; (Growth move ID)
	const ANIM_STONE_AXE          ; (Ceaseless Edge move ID, Kleavor)
	const ANIM_STRING_SHOT        ; (Scary Face move ID)
	const ANIM_SPIDER_WEB         ; (Mean Look move ID)
	const ANIM_DRACO_METEOR       ; (Overheat move ID, Dragon types)
	const ANIM_LEAF_STORM         ; (Overheat move ID, Grass types)
	const ANIM_GLARE              ; (Thunder Wave move ID, Glare users)
	const ANIM_SPORE              ; (Sing move ID, Spore users)
	const ANIM_FLASH              ; (Smokescreen move ID, Flash users)
	const ANIM_NIGHT_SHADE        ; (Seismic Toss move ID, Night Shade users)
	const ANIM_MIRROR_SHOT        ; (Octazooka move ID, Mirror Shot users)
	const ANIM_METEOR_SHOWER      ; (Future Sight move ID, Meteor Shower users)
	const ANIM_HORN_LEECH         ; (Leech Life move ID, Horn Leech users)
	const ANIM_ROCK_POLISH        ; (Agility move ID, Rock Polish users)
	const ANIM_WISH_HEAL          ; (played when a Wish comes true)
	const ANIM_COMET_PUNCH        ; (Fury Strikes move ID, Comet Punch users)
	const ANIM_PHANTOM_FORCE      ; (Dig move ID, Phantom Force users)
	const ANIM_DIVE               ; (Dig move ID, Dive users)
	const ANIM_FRESH_SNACK        ; (Recover move ID, Fresh Snack users)
	const ANIM_DRAGON_DARTS       ; (Bonemerang move ID, Dragon Darts users)
	const ANIM_POLLEN_PUFF        ; (Dragon Pulse move ID, Pollen Puff users)
	const ANIM_PSYSHIELD_BASH     ; (Steel Wing move ID, Psyshield Bash users)
	const ANIM_ESPER_WING         ; (Flame Charge move ID, Esper Wing users)
	const ANIM_LEAF_BLADE         ; (Drill Peck move ID, Leaf Blade users)
	const ANIM_SHADOW_BONE        ; (Crabhammer move ID, Shadow Bone users)
	const ANIM_AQUA_CUTTER        ; (Crabhammer move ID, Aqua Cutter users)
	const ANIM_TRIPLE_ARROWS      ; (Crabhammer move ID, Triple Arrows users)
	const ANIM_HIGH_HORSEPOWER    ; (Crabhammer move ID, High Horsepower users)
	const ANIM_WOOD_HAMMER        ; (Power Whip move ID, Wood Hammer users)
	const ANIM_ARMOR_CANNON       ; (Hydro Pump move ID, Armor Cannon users)
	const ANIM_BITTER_BLADE       ; (Leech Life move ID, Bitter Blade users)
	const ANIM_MEGAHORN           ; (Power Whip move ID, Megahorn users)
	const ANIM_BITTER_MALICE      ; (Infernal Parade move ID, Bitter Malice users)
	const ANIM_INFESTATION        ; (Fire Spin move ID, Infestation users)
	const ANIM_VINE_WHIP          ; (Rock Throw move ID, Vine Whip users)
	const ANIM_WAVE_CRASH         ; (Flare Blitz move ID, Wave Crash users)
	const ANIM_METEOR_ASSAULT     ; (Gigaton Hammer move ID, Meteor Assault users)
	const ANIM_ROCK_WRECKER       ; (Gigaton Hammer move ID, Rock Wrecker users)
	const ANIM_BLOOD_MOON         ; (Gigaton Hammer move ID, Blood Moon users)
	const ANIM_HYDRA_BLAST        ; (Gigaton Hammer move ID, Hydra Blast users)
	const ANIM_BULLET_PUNCH       ; (Ice Shard move ID, Bullet Punch users)
	const ANIM_MACH_PUNCH         ; (Shadow Sneak move ID, Mach Punch users)
	const ANIM_HYPER_FANG         ; (Iron Head move ID, Hyper Fang users)
	const ANIM_ACCELEROCK         ; (Ice Shard move ID, Accelerock users)
	const ANIM_METAL_SOUND        ; (Fake Tears move ID, Metal Sound users)
	const ANIM_VICTORY_DANCE      ; (Quiver Dance move ID, Victory Dance users)
	const ANIM_NO_RETREAT         ; (Quiver Dance move ID, No Retreat users)
	const ANIM_WYVERN_CRY         ; (Quiver Dance move ID, Wyvern Cry users)
	const ANIM_DRAGON_CHEER       ; (Quiver Dance move ID, Dragon Cheer users)
	const ANIM_SHIFT_GEAR         ; (Quiver Dance move ID, Shift Gear users)
	const ANIM_CLANGOROUS_SOUL    ; (Quiver Dance move ID, Clangorous Soul users)
	const ANIM_CLANGING_SCALES    ; (Hydro Pump move ID, Clanging Scales users)
	const ANIM_METEOR_MASH        ; (Drill Peck move ID, Meteor Mash users)
	const ANIM_RAGING_BULL        ; (Drill Peck move ID, Raging Bull users: Normal)
	const ANIM_RAGING_BULL_FIGHTING ; (Drill Peck move ID, Paldean Combat Tauros)
	const ANIM_RAGING_BULL_FIRE   ; (Drill Peck move ID, Paldean Blaze Tauros)
	const ANIM_RAGING_BULL_WATER  ; (Drill Peck move ID, Paldean Aqua Tauros)
	const ANIM_LUMINA_CRASH       ; (Fiery Dance move ID, Lumina Crash users)
	const ANIM_TWIN_BEAM          ; (Mud-Slap move ID, Twin Beam users)
	const ANIM_POISON_GAS         ; (PoisonPowder move ID, Poison Gas users)
	const ANIM_SILVER_WIND        ; (AncientPower move ID, Silver Wind users)
	const ANIM_OMINOUS_WIND       ; (AncientPower move ID, Ominous Wind users)
	const ANIM_DIRE_CLAW          ; (Stomp move ID, Dire Claw users)
	const ANIM_TOXIC_THREAD       ; (PoisonPowder move ID, Toxic Thread users)
	const ANIM_BOOMBURST          ; (Future Sight move ID, Boomburst users)
	const ANIM_PARABOLIC_CHARGE   ; (Giga Drain move ID, Parabolic Charge users)
	const ANIM_LIGHT_OF_RUIN      ; (Zap Cannon move ID, Light of Ruin users)
	const ANIM_GRASSWHISTLE       ; (Sing move ID, GrassWhistle users)
	const ANIM_SACRED_FIRE        ; (Power Whip move ID, Sacred Fire users)
	const ANIM_AEROBLAST          ; (Petal Dance move ID, Aeroblast users)
	const ANIM_OVERDRIVE          ; (Fiery Dance move ID, Overdrive users)
	const ANIM_SPELLBIND          ; (Roar move ID, Spellbind users)
	const ANIM_SPELLBIND_HURT     ; Spellbind's damage
	const ANIM_STEALTH_ROCK       ; Stone Axe setting Stealth Rock
	const ANIM_SCORCHING_SANDS    ; (Scald move ID, Scorching Sands users)
	const ANIM_SPIRIT_BREAK       ; (Mystic Fire move ID, Spirit Break users)
	const ANIM_FIERY_WRATH        ; (Power Gem move ID, Fiery Wrath users)
	const ANIM_COVET              ; (Wing Attack move ID, Covet users)
	const ANIM_NIGHT_DAZE         ; (Psyshock move ID, Night Daze users)
	const ANIM_TWILIGHT           ; Night Daze starting Twilight, and Twilight Night
	const ANIM_FREEZING_GLARE     ; (Strange Steam move ID, Freeze Glare users)
	const ANIM_THUNDER_KICK       ; (Play Rough move ID, Thunder Kick users)
	const ANIM_TROP_KICK          ; (Dizzy Punch move ID, Trop Kick users)
	const ANIM_BLAZE_KICK         ; (Icicle Crash move ID, Blaze Kick users)
	const ANIM_POWDER_SNOW        ; (Ember move ID, Powder Snow users)
	const ANIM_TRAILBLAZE         ; (Flame Charge move ID, Trailblaze users)
	; Let's Go partner moves (see PartnerMoves)
	const ANIM_ZIPPY_ZAP          ; (LICK move ID)
	const ANIM_FLOATY_FALL        ; (DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL move ID)
	const ANIM_SPLISHY_SPLASH     ; (FLASH_CANNON move ID)
	const ANIM_BOUNCY_BUBBLE      ; (MEGA_DRAIN move ID)
	const ANIM_BUZZY_BUZZ         ; (INFERNAL_PARADE_BITTER_MALICE move ID)
	const ANIM_SIZZLY_SLIDE       ; (LOW_KICK move ID)
	const ANIM_GLITZY_GLOW        ; (EXTRASENSORY move ID)
	const ANIM_BADDY_BAD          ; (AIR_SLASH move ID)
	const ANIM_SAPPY_SEED         ; (CRABHAMMER_SHADOW_BONE_AQUA_CUTTER move ID)
	const ANIM_FREEZY_FROST       ; (FLASH_CANNON move ID)
	const ANIM_SPARKLY_SWIRL      ; (STRANGE_STEAM move ID)
	const ANIM_PARTING_SHOT       ; (TELEPORT move ID, PartingShot users)
	const ANIM_FLIP_TURN          ; (BUG_BITE move ID, FlipTurn users)
	const ANIM_FIRST_IMPRESSION   ; (FAKE_OUT move ID, FirstImpression users)
	const ANIM_BODY_PRESS         ; (FOUL_PLAY move ID, BodyPress users)
	const ANIM_STRENGTH_SAP       ; (TRICK move ID, StrengthSap users)
	const ANIM_EERIE_IMPULSE      ; (CAPTIVATE move ID, EerieImpulse users)
	const ANIM_COTTON_GUARD       ; (Barrier move ID, Cotton Guard users)
	const ANIM_TAIL_GLOW          ; (Quiver Dance move ID, Tail Glow users)
	const ANIM_HEAT_WAVE          ; (Petal Dance move ID, Heat Wave users)
	const ANIM_FOCUS_PUNCH        ; (Ceaseless Edge move ID, Focus Punch users)
	const ANIM_SPELL_WARD         ; (AMNESIA move ID, Spellbind users)
	const ANIM_AURORA_VEIL        ; (FORESIGHT move ID, Aurora Veil users)
	const ANIM_COIL               ; (Bulk Up move ID, Coil users)
	const ANIM_NOBLE_ROAR         ; (Growl move ID, Noble Roar users)
	const ANIM_MAGNET_RISE        ; (Tailwind move ID, Magnet Rise users)
	const ANIM_ELECTROWEB         ; (Mystic Fire move ID, Electroweb users)
	const ANIM_AROMATHERAPY       ; (Heal Bell move ID, Aromatherapy users)
	const ANIM_PLASMA_FISTS       ; (Drill Peck move ID, Plasma Fists users)
	const ANIM_SHACKLE_SHOT       ; (Crabhammer move ID, Shackle Shot users)
	const ANIM_SHACKLE_SHOT_HURT  ; Shackle Shot's chains hurting each turn
	const ANIM_FLOWER_TRICK       ; (Feint Attack move ID, Flower Trick users)
	const ANIM_THROAT_CHOP        ; (Octazooka move ID, Throat Chop users)
	const ANIM_SPARKLING_ARIA     ; (Bug Buzz move ID, Sparkling Aria users)
	const ANIM_TORCH_SONG         ; (Fiery Dance move ID, Torch Song users)
	const ANIM_DRUM_BEATING       ; (Leech Life move ID, Drum Beating users)
	const ANIM_WATER_SHURIKEN     ; (Icicle Spear move ID, Water Shuriken users)
	const ANIM_AIR_CUTTER         ; (Acid move ID, Air Cutter users)
	const ANIM_EERIE_SPELL        ; (Hydro Pump move ID, Eerie Spell users)
	const ANIM_POWER_TRICK        ; (Belly Drum move ID, Power Trick users)
	const ANIM_BOIL               ; (Moonblast move ID, Boil users)
	const ANIM_FREEZE_DRY         ; (Flamethrower move ID, Freeze-Dry users)
	const ANIM_STEEL_EATER        ; (Extrasensory move ID, Steel Eater users)
	const ANIM_CRYSTAL_BOLT       ; (Dream Eater move ID, Crystal Bolt users)
	const ANIM_ARCANE_BLOOM       ; (Roost move ID, Spellbind users)
	const ANIM_ARCANE_BLOOM_BOOST ; Arcane Bloom raising all stats
	const ANIM_REGAL_BURST        ; (Aura Sphere move ID, Eevee and its evolutions)
	const ANIM_STORM_FRONT        ; (Draining Kiss move ID, Storm Front users)
	const ANIM_LAUGHING_GAS       ; (Bubble Beam move ID, Laughing Gas users)
	const ANIM_REGAL_SHIELD_BREAK ; Regal Shield's barrier taking a hit
	const ANIM_COACHING           ; (Teleport move ID, Coaching users)
	const ANIM_CHILLY_RECEPTION   ; (Teleport move ID, Chilly Reception users)
	const ANIM_FAIRY_DUST         ; (Teleport move ID, Fairy Dust users)
	const ANIM_POWDER_DUST        ; (Taunt move ID, Powder Dust users)
	const ANIM_POWDER_EXPLOSION   ; Powder Dust going off
	const ANIM_STUN_SPORE         ; (Thunder Wave move ID, Stun Spore users)
	const ANIM_PIN_MISSILE        ; (Double Slap move ID, Pin Missile users)
	const ANIM_TAIL_SLAP          ; (Double Slap move ID, Tail Slap users)
	const ANIM_GRUDGE             ; (Shell Smash move ID, Grudge users)
	const ANIM_UNDER_GRUDGE       ; Grudge taking PP at the end of a turn
	const ANIM_SEANCE             ; (Dazzle move ID, Séance users)
	const ANIM_SEANCE_DRAIN       ; Séance draining HP at the end of a turn
	const ANIM_MYCELIUM_TRAP      ; (Sticky Web move ID, Mycelium Trap users)
	const ANIM_MYCELIUM_TRAP_ABSORB ; Mycelium Trap absorbing HP at the end of a turn
	const ANIM_MAGUS_ROBE         ; (Heal Bell move ID, Magus Robe users)
	const ANIM_KOWTOW_CLEAVE      ; (Rage move ID, Kowtow Cleave users)
	const ANIM_REVELATION_DANCE_FIRE     ; (Power Gem move ID, Revelation Dance users)
	const ANIM_REVELATION_DANCE_ELECTRIC ; "
	const ANIM_REVELATION_DANCE_PSYCHIC  ; "
	const ANIM_REVELATION_DANCE_GHOST    ; "
	const ANIM_REVELATION_DANCE_FAIRY    ; "
	const ANIM_FEATHER_DANCE      ; (Charm move ID, Feather Dance users)
	const ANIM_SONIC_BOOM         ; (Dragon Rage move ID, Sonic Boom users)
	const ANIM_PSYWAVE            ; (Dragon Rage move ID, Psywave users)
	const ANIM_PSYCHIC_FANGS      ; (Psycho Cut move ID, Psychic Fangs users)
	const ANIM_GLAIVE_RUSH        ; (Close Combat move ID, Glaive Rush users)
	const ANIM_DARKEST_LARIAT     ; (Rage move ID, Darkest Lariat users)
	const ANIM_ASTONISH           ; (Mega Drain move ID, Astonish users)
	const ANIM_BRANCH_POKE        ; (Peck move ID, Branch Poke users)
	const ANIM_HYPER_DRILL        ; (Giga Impact move ID, Hyper Drill users)
	const ANIM_POISON_TAIL        ; (Karate Chop move ID, Poison Tail users)
	const ANIM_POUND              ; (Tackle move ID, Pound users)
	const ANIM_SHELL_SIDE_ARM     ; (Strange Steam move ID, Shell Side Arm users)
	const ANIM_TRIPLE_KICK        ; (Double Kick move ID, Triple Kick users)
	const ANIM_CHLOROBLAST        ; (Head Smash move ID, Chloroblast users)
	const ANIM_SOLAR_BLADE        ; (Super Fang move ID, Solar Blade users)
	const ANIM_BARB_BARRAGE       ; (Infernal Parade move ID, Barb Barrage users)
	const ANIM_GRAV_APPLE         ; (Bonemerang move ID, Grav Apple users)
	const ANIM_APPLE_ACID         ; (Earth Power move ID, Apple Acid users)
	const ANIM_VOLT_TACKLE        ; (Flare Blitz move ID, Volt Tackle users)
	const ANIM_MOUNTAIN_GALE      ; (Aqua Tail move ID, Mountain Gale users)
	const ANIM_CHILLING_WATER     ; (Fiery Dance move ID, Chilling Water users)
	const ANIM_VIKING_CLEAVE      ; (Rage move ID, VikingCleave users)
	const ANIM_SACRED_SWORD       ; (Rage move ID, Sacred Sword users)
	const ANIM_BULLET_SEED        ; (Magnitude move ID, Bullet Seed users)
	const ANIM_SCALE_SHOT         ; (Razor Leaf move ID, Scale Shot users)
	const ANIM_HEADLONG_RUSH      ; (Head Smash move ID, Headlong Rush users)
	const ANIM_DRAGON_HAMMER      ; (Drill Peck move ID, Dragon Hammer users)
	const ANIM_GRAVEL_STORM       ; (Venoshock move ID, Gravel Storm users)
	const ANIM_PLUCK              ; (Bug Bite move ID, Pluck users)
	const ANIM_DEFOG              ; (Minimize move ID, Defog users)
	const ANIM_MORTAL_SPIN        ; (Wrap move ID, Mortal Spin users)
	const ANIM_DRAGON_TAIL        ; (High Jump Kick move ID, Dragon Tail users)
	const ANIM_CROSS_POISON       ; (Spark move ID, Cross Poison users)
	const ANIM_SUPERPOWER         ; (Extreme Speed move ID, Superpower users)
	const ANIM_DRAGON_RUSH        ; (Dizzy Punch move ID, Dragon Rush users)
	const ANIM_SUPERCELL_SLAM     ; (High Jump Kick move ID, Supercell Slam users)
	const ANIM_TERRAIN_PULSE      ; (Water Pulse move ID, Terrain Pulse users)
	const ANIM_RAGE_FIST          ; (Wild Charge move ID, Rage Fist users)
	const ANIM_BANEFUL_BUNKER     ; (Minimize move ID, Baneful Bunker users)
	const ANIM_SHELL_TRAP         ; (Counter move ID, Shell Trap users)
	const ANIM_SHELL_TRAP_SET     ; (played when the trap is set)
	const ANIM_DAZZLED            ; ANIM_CONFUSED for a dazzled Pokemon

	const ANIM_SLP                ; $114
	const ANIM_BRN                ; $115
	const ANIM_PSN                ; $116
	const ANIM_SAP                ; $117
	const ANIM_FRZ                ; $118
	const ANIM_PAR                ; $119
	const ANIM_IN_LOVE            ; $11a
	const ANIM_IN_SANDSTORM       ; $11b
	const ANIM_IN_HAIL            ; $11c
	const ANIM_UNDER_CURSE        ; $11d
	const ANIM_CONFUSED           ; $11e
	const ANIM_STAT_UP            ; $11f
	const ANIM_STAT_DOWN          ; $120
	const ANIM_SHARPEN            ; $121

	; These animations play no matter the battle animation settings
	const ANIM_THROW_POKE_BALL    ; $122
	const ANIM_SEND_OUT_MON       ; $123
	const ANIM_RETURN_MON         ; $124
	const ANIM_GHOST_TRANSFORM    ; $125

	; Generic "hit" animations
	const ANIM_MISS               ; $126
	const ANIM_ENEMY_DAMAGE       ; $127
	const ANIM_PLAYER_DAMAGE      ; $128
	const ANIM_HIT_CONFUSION      ; $129
	const ANIM_HELD_ITEM_TRIGGER  ; $12a

DEF ANIM_AFFECTION EQU ANIM_IN_LOVE ; just an alias for now
DEF NUM_BATTLE_ANIMS EQU const_value - 1
DEF FIRST_UNCONDITIONAL_ANIM EQU ANIM_THROW_POKE_BALL

; wNumHits uses offsets from ANIM_MISS
	const_def
	const BATTLEANIM_NONE
	const BATTLEANIM_ENEMY_DAMAGE
	const BATTLEANIM_PLAYER_DAMAGE
	const BATTLEANIM_HIT_CONFUSION

; wElemTutorFilter values
; The elemental punches and fangs share move slots (see ElemFangUsers), so the
; Goldenrod tutor limits which Pokemon can be taught when one is picked.
	const_def 1
	const ELEM_TUTOR_FANGS   ; 1
	const ELEM_TUTOR_PUNCHES ; 2
