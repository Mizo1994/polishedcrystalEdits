; significant level values
DEF MAX_LEVEL EQU 100
DEF MIN_LEVEL EQU 2
DEF EGG_LEVEL EQU 1

; maximum moves known per mon
DEF NUM_MOVES EQU 4

; significant stat values
DEF BASE_STAT_LEVEL EQU 7
DEF MAX_STAT_LEVEL EQU 13

DEF TAILWIND_TURNS EQU 4 ; including the turn it is used
DEF WYVERN_CRY_TURNS EQU 4 ; including the turn it is used
DEF MAGNET_RISE_TURNS EQU 4 ; including the turn it is used
DEF CURSE_TURNS EQU 5 ; including the turn it is used
DEF GRUDGE_TURNS EQU CURSE_TURNS ; including the turn it is used
DEF SEANCE_TURNS EQU 5 ; including the turn it is used
DEF MYCELIUM_TRAP_TURNS EQU 5 ; including the turn it is used
DEF MYCELIUM_TRAP_HP EQU 30 ; absorbed when it is used, and again at the end of each turn
DEF DRAGON_CHEER_TURNS EQU 3 ; turns of random stat raises after Dragon Cheer

; turns that sleep lasts
DEF REST_SLEEP_TURNS EQU 2
DEF TREEMON_SLEEP_TURNS EQU 3

; default move priority
DEF BASE_PRIORITY EQU 1

; type effectiveness factors, Q28.4 fixed-point for better doubling/halving
DEF SUPER_EFFECTIVE    EQU 2.0q4 ; $20
DEF EFFECTIVE          EQU 1.0q4 ; $10
DEF NOT_VERY_EFFECTIVE EQU 0.5q4 ; $08
DEF NO_EFFECT          EQU 0.0q4 ; $00

; enemy AI behavior
DEF BASE_AI_SWITCH_SCORE EQU 10

; ability flags
; Source: https://docs.google.com/spreadsheets/d/e/2PACX-1vRmcfT9SNSGFGbx7-HAg9xdiTwI7x-DRTJ4AZbkmhYaSTRlqOX5F7cUBM7CT4p-oLe5RFQxfp5Xiu5t/pubhtml
; NO_COPY is a merge of no role play/receiver/entrain in the above
; table, because they are always identical.
	const_def
	const ABILFLAG_NO_COPY_F ; see above
	const ABILFLAG_NO_TRACE_F ; prevents Trace
	const ABILFLAG_NO_SWAP_F ; prevents Skill Swap and Wandering Spirit
	const ABILFLAG_NO_SUPPRESS_F ; prevents Gastro Acid, Mummy, NGas and Simple Beam
	const ABILFLAG_IGNORABLE_F ; ignored by Mold Breaker
	const ABILFLAG_NO_TRANSFORM_F ; unusable if transformed
	const ABILFLAG_NO_INTIMIDATE_F ; unaffected by Intimidate, Polished only
	; note that Neutralizing Gas cannot suppress Neutralizing Gas, but can be
	; suppressed otherwise. This is implemented as a 9th flag in mainline, but
	; since it only concerns a single ability, is special cased instead.

def ABILFLAG_NO_COPY       EQU 1 << ABILFLAG_NO_COPY_F
def ABILFLAG_NO_TRACE      EQU 1 << ABILFLAG_NO_TRACE_F
def ABILFLAG_NO_SWAP       EQU 1 << ABILFLAG_NO_SWAP_F
def ABILFLAG_NO_SUPPRESS   EQU 1 << ABILFLAG_NO_SUPPRESS_F
def ABILFLAG_IGNORABLE     EQU 1 << ABILFLAG_IGNORABLE_F
def ABILFLAG_NO_TRANSFORM  EQU 1 << ABILFLAG_NO_TRANSFORM_F
def ABILFLAG_NO_INTIMIDATE EQU 1 << ABILFLAG_NO_INTIMIDATE_F

; affection levels (see data/battle/affection_thresholds.asm)
	const_def
	const AFFECTION_LEVEL_0 ; no bonuses
	const AFFECTION_LEVEL_1 ; endure 10%
	const AFFECTION_LEVEL_2 ; endure 15%, heal status 20%
	const AFFECTION_LEVEL_3 ; endure 20%, evasion 10%, critical hit rate x2
DEF NUM_AFFECTION_LEVELS EQU const_value

; wPlayerStatLevels and wEnemyStatLevels indexes (see wram.asm)
; GetStatName arguments (see data/battle/stat_names.asm)
	const_def
	const ATTACK
	const DEFENSE
	const SPEED
	const SP_ATTACK
	const SP_DEFENSE
	const ACCURACY
	const EVASION
DEF NUM_ACTUAL_LEVEL_STATS EQU const_value ; the byte after these is the side's Séance count
	const MULTIPLE_STATS ; used for BattleCommand_Curse
DEF NUM_LEVEL_STATS EQU const_value

; move struct members (see data/moves/moves.asm)
rsreset
DEF MOVE_ANIM     rb ; 0
DEF MOVE_EFFECT   rb ; 1
DEF MOVE_POWER    rb ; 2
DEF MOVE_TYPE     rb ; 3
DEF MOVE_ACC      rb ; 4
DEF MOVE_PP       rb ; 5
DEF MOVE_CHANCE   rb ; 6
DEF MOVE_CATEGORY rb ; 7
DEF MOVE_LENGTH EQU _RS

; power of moves that differ from the one whose slot they share (see
; AdjustBattleMoveType and GetTempMonMovePower)
DEF FIRST_IMPRESSION_POWER EQU 90 ; Fake Out's slot
DEF BODY_PRESS_POWER       EQU 80 ; Foul Play's slot
DEF FLIP_TURN_POWER        EQU 70 ; Bug Bite's slot
DEF HEAT_WAVE_POWER        EQU 95 ; Petal Dance's slot
DEF FOCUS_PUNCH_POWER      EQU 150 ; Ceaseless Edge's slot
DEF SHELL_TRAP_POWER       EQU 150 ; Counter's slot
DEF PLASMA_FISTS_POWER     EQU 100 ; Drill Peck's slot
DEF FLOWER_TRICK_POWER     EQU 70 ; Feint Attack's slot
DEF KOWTOW_CLEAVE_POWER    EQU 85 ; Rage's slot
DEF HYPER_DRILL_POWER      EQU 100 ; Giga Impact's slot
DEF DARKEST_LARIAT_POWER   EQU 85 ; Rage's slot (has to be the same as Kowtow Cleave's)
DEF VIKING_CLEAVE_POWER    EQU 100 ; Rage's slot
DEF SACRED_SWORD_POWER     EQU 90 ; Rage's slot
DEF RAGE_FIST_POWER        EQU 50 ; Wild Charge's slot (before any hits; see RageFistBoost)
DEF SHACKLE_SHOT_POWER     EQU 80 ; Crabhammer's slot
DEF MORTAL_SPIN_POWER      EQU 60 ; Wrap's slot
DEF THROAT_CHOP_POWER      EQU 80 ; Octazooka's slot
DEF WATER_SHURIKEN_POWER   EQU 15 ; Icicle Spear's slot
DEF TAIL_SLAP_POWER        EQU 30 ; Double Slap's slot
DEF BULLET_SEED_POWER      EQU 25 ; Magnitude's slot
DEF SCALE_SHOT_POWER       EQU 25 ; Razor Leaf's slot (has to be the same as Bullet Seed's)
DEF TRIPLE_KICK_POWER      EQU 20 ; Double Kick's slot (the first kick)
DEF TRIPLE_KICK_POWER_STEP EQU 10 ; how much stronger each kick is than the last one
DEF AIR_CUTTER_POWER       EQU 60 ; Acid's slot
DEF ELECTROWEB_POWER       EQU 55 ; Mystic Fire's slot
DEF EERIE_SPELL_POWER      EQU 80 ; Hydro Pump's slot
DEF CLANGING_SCALES_POWER  EQU 110 ; Hydro Pump's slot
DEF BOIL_POWER             EQU 70 ; Moonblast's slot
DEF CHILLING_WATER_POWER   EQU 75 ; Fiery Dance's slot
DEF FREEZE_DRY_POWER       EQU 70 ; Flamethrower's slot
DEF STEEL_EATER_POWER      EQU 70 ; Extrasensory's slot
DEF CRYSTAL_BOLT_POWER     EQU 75 ; Dream Eater's slot
DEF CROSS_POISON_POWER     EQU 70 ; Spark's slot
DEF SUPERPOWER_POWER       EQU 120 ; Extreme Speed's slot
DEF SUPERCELL_SLAM_POWER   EQU 100 ; High Jump Kick's slot
DEF DRAGON_RUSH_POWER      EQU 100 ; Dizzy Punch's slot
DEF DRAGON_TAIL_POWER      EQU 60 ; High Jump Kick's slot
DEF STORM_FRONT_POWER      EQU 65 ; Draining Kiss's slot
DEF NIGHT_DAZE_POWER       EQU 85 ; Psyshock's slot
DEF LAUGHING_GAS_POWER     EQU 60 ; Bubble Beam's slot
DEF TERRAIN_PULSE_POWER    EQU 75 ; Water Pulse's slot
DEF ROCK_WRECKER_POWER     EQU 150 ; Gigaton Hammer's slot (Meteor Assault too)
DEF BLOOD_MOON_POWER       EQU 140 ; Gigaton Hammer's slot
DEF HYDRA_BLAST_POWER      EQU 140 ; Gigaton Hammer's slot (has to be the same as Blood Moon's)
DEF SONIC_BOOM_POWER       EQU 20 ; Dragon Rage's slot (the damage it does)
DEF ASTONISH_POWER         EQU 40 ; Mega Drain's slot
DEF HEADLONG_RUSH_POWER    EQU 120 ; Head Smash's slot
DEF POISON_TAIL_POWER      EQU 60 ; Karate Chop's slot
DEF DEFOG_POWER            EQU 50 ; Minimize's slot
DEF GRAVEL_STORM_POWER     EQU 70 ; Venoshock's slot
DEF SOLAR_BLADE_POWER      EQU 125 ; Super Fang's slot
DEF GRAV_APPLE_POWER       EQU 80 ; Bonemerang's slot
DEF MOUNTAIN_GALE_POWER    EQU 100 ; Aqua Tail's slot
DEF APPLE_ACID_POWER       EQU 80 ; Earth Power's slot
DEF PSYWAVE_POWER          EQU 1 ; Dragon Rage's slot (see GetPsywaveDamage)

; How many hits taken make Rage Fist stronger
DEF MAX_RAGE_FIST_HITS     EQU 6

; Chilling Water's chance to freeze, in percent. It always lowers Attack.
DEF CHILLING_WATER_FREEZE_CHANCE EQU 30

; Poison Tail's chance to poison, in percent. It always lowers Speed.
DEF POISON_TAIL_POISON_CHANCE EQU 30

; Night Daze's chances, in percent. It rolls for each effect separately.
DEF NIGHT_DAZE_ACCURACY_CHANCE EQU 50
DEF NIGHT_DAZE_TWILIGHT_CHANCE EQU 20

DEF TWILIGHT_TURNS         EQU 5

; PP that Eerie Spell takes from the target's last move
DEF EERIE_SPELL_PP_DROP    EQU 3

; PP that Grudge takes from the target's last move at the end of each turn
DEF GRUDGE_PP_DROP         EQU 2

; wPlayerTauntCount and wEnemyTauntCount
DEF TAUNT_COUNT_MASK       EQU %00000111
DEF GLAIVE_RUSH_F          EQU 3 ; not a count: exposed after using Glaive Rush
DEF THROAT_CHOP_COUNT_MASK EQU %11110000
DEF THROAT_CHOP_TURNS EQU 2 ; counts the turn it's used on

; low nybble of w*DisableCount and w*EncoreCount
DEF DISABLE_MIN_TURNS EQU 4
DEF DISABLE_MAX_TURNS EQU 8
DEF ENCORE_MIN_TURNS  EQU 3
DEF ENCORE_MAX_TURNS  EQU 6
; Added to a duration when it's set, and removed by its first tick (after the
; target's move or at end of turn, whichever is first). Thus, the turn that the
; status is inflicted only counts if the target still had to move.
DEF ENCORE_DISABLE_FRESH EQU 7
	assert DISABLE_MAX_TURNS + ENCORE_DISABLE_FRESH <= $f
	assert ENCORE_MAX_TURNS + ENCORE_DISABLE_FRESH <= $f
	assert DISABLE_MIN_TURNS + ENCORE_DISABLE_FRESH > DISABLE_MAX_TURNS
	assert ENCORE_MIN_TURNS + ENCORE_DISABLE_FRESH > DISABLE_MAX_TURNS

; stat constants
; indexes for:
; - wPlayerStats and wEnemyStats (see wram.asm)
; - party_struct and battle_struct members (see macros/ram.asm)
; - GetStatString arguments (see data/battle/stat_strings.asm)
	const_def 1
	const STAT_HP
	const STAT_ATK
	const STAT_DEF
	const STAT_SPE
	const STAT_SATK
	const STAT_SDEF
DEF NUM_STATS EQU const_value - 1
DEF NUM_BATTLE_STATS EQU NUM_STATS - 1 ; don't count HP

; stat abbreviations to be iterated over, for use with DV and EV spreads
; (see data/trainers/macros.asm and engine/battle/read_trainer_party.asm)
DEF STATS$0 EQUS "ALL"
DEF STATS$1 EQUS "HP"
DEF STATS$2 EQUS "ATK"
DEF STATS$3 EQUS "DEF"
DEF STATS$4 EQUS "SPE"
DEF STATS$5 EQUS "SAT"
DEF STATS$6 EQUS "SDF"
DEF EACH_SPREAD_STAT EQU 7 ; `for x, 1, EACH_SPREAD_STAT ... use {STATS{x}}`

; stat formula constants
DEF STAT_MIN_NORMAL EQU 5
DEF STAT_MIN_HP EQU 10

; FarChangeStat arguments (see engine/battle/stats.asm)
	const_def
	const STAT_TARGET_F
	const STAT_LOWER_F
	const STAT_CANMISS_F
	const STAT_SECONDARY_F
	const STAT_SILENT_F
	const STAT_SKIPTEXT_F

DEF STAT_TARGET    EQU 1 << STAT_TARGET_F
DEF STAT_LOWER     EQU 1 << STAT_LOWER_F
DEF STAT_CANMISS   EQU 1 << STAT_CANMISS_F
DEF STAT_SECONDARY EQU 1 << STAT_SECONDARY_F
DEF STAT_SILENT    EQU 1 << STAT_SILENT_F
DEF STAT_SKIPTEXT  EQU 1 << STAT_SKIPTEXT_F

; battle classes (wBattleMode values)
	const_def 1
	const WILD_BATTLE
	const TRAINER_BATTLE

; battle types (wBattleType values)
	const_def
	const BATTLETYPE_NORMAL
	const BATTLETYPE_CANLOSE
	const BATTLETYPE_TUTORIAL
	const BATTLETYPE_FISH
	const BATTLETYPE_TREE
	const BATTLETYPE_ROAMING
	const BATTLETYPE_CONTEST
	const BATTLETYPE_SAFARI
	const BATTLETYPE_GHOST
	const BATTLETYPE_GROTTO
	const BATTLETYPE_INVERSE

	; constants below this is assumed to be unfleeable
	const BATTLETYPE_TRAP
	const BATTLETYPE_FORCEITEM
	const BATTLETYPE_NEVER_SHINY
	const BATTLETYPE_LEGENDARY

; BattleVarPairs indexes (see home/battle_vars.asm)
	const_def
	const BATTLE_VARS_SUBSTATUS1
	const BATTLE_VARS_SUBSTATUS2
	const BATTLE_VARS_SUBSTATUS3
	const BATTLE_VARS_SUBSTATUS4
	const BATTLE_VARS_SUBSTATUS1_OPP
	const BATTLE_VARS_SUBSTATUS2_OPP
	const BATTLE_VARS_SUBSTATUS3_OPP
	const BATTLE_VARS_SUBSTATUS4_OPP
	const BATTLE_VARS_ABILITY
	const BATTLE_VARS_ABILITY_OPP
	const BATTLE_VARS_STATUS
	const BATTLE_VARS_STATUS_OPP
	const BATTLE_VARS_MOVE_ANIM
	const BATTLE_VARS_MOVE_EFFECT
	const BATTLE_VARS_MOVE_POWER
	const BATTLE_VARS_MOVE_ACCURACY
	const BATTLE_VARS_MOVE_TYPE
	const BATTLE_VARS_MOVE_CATEGORY
	const BATTLE_VARS_MOVE
	const BATTLE_VARS_MOVE_OPP
	const BATTLE_VARS_LAST_COUNTER_MOVE
	const BATTLE_VARS_LAST_COUNTER_MOVE_OPP
	const BATTLE_VARS_LAST_MOVE
	const BATTLE_VARS_LAST_MOVE_OPP
	const BATTLE_VARS_CUD_CHEW_BERRY
DEF NUM_BATTLE_VARS EQU const_value

; BattleVarLocations indexes (see home/battle_vars.asm)
	const_def
	const PLAYER_SUBSTATUS_1
	const ENEMY_SUBSTATUS_1
	const PLAYER_SUBSTATUS_2
	const ENEMY_SUBSTATUS_2
	const PLAYER_SUBSTATUS_3
	const ENEMY_SUBSTATUS_3
	const PLAYER_SUBSTATUS_4
	const ENEMY_SUBSTATUS_4
	const PLAYER_ABILITY
	const ENEMY_ABILITY
	const PLAYER_STATUS
	const ENEMY_STATUS
	const PLAYER_MOVE_ANIMATION
	const ENEMY_MOVE_ANIMATION
	const PLAYER_MOVE_EFFECT
	const ENEMY_MOVE_EFFECT
	const PLAYER_MOVE_POWER
	const ENEMY_MOVE_POWER
	const PLAYER_MOVE_ACCURACY
	const ENEMY_MOVE_ACCURACY
	const PLAYER_MOVE_TYPE
	const ENEMY_MOVE_TYPE
	const PLAYER_MOVE_CATEGORY
	const ENEMY_MOVE_CATEGORY
	const PLAYER_CUR_MOVE
	const ENEMY_CUR_MOVE
	const PLAYER_COUNTER_MOVE
	const ENEMY_COUNTER_MOVE
	const PLAYER_LAST_MOVE
	const ENEMY_LAST_MOVE
	const PLAYER_CUD_CHEW_BERRY
	const ENEMY_CUD_CHEW_BERRY
assert const_value % 2 == 0
DEF NUM_BATTLE_VAR_LOCATION_PAIRS EQU const_value / 2

; status condition bit flags
DEF SLP_MASK EQU %111 ; 0-7 turns
	const_def 3
	const PSN
	const BRN
	const FRZ
	const PAR
	const TOX

; set in the confusion counter of a Pokemon that is dazzled instead of confused:
; it hurts itself with its Sp. Atk (see dazzle.asm)
	const_def 7
	const DAZZLED_F

; toxic counter value of a Pokemon just poisoned by PoisonPowder, Poison Gas or
; Toxic Thread
; (the counter is otherwise unused by regular poison, and capped at 15)
DEF FIRST_POISON_TICK EQU $ff

DEF ALL_STATUS EQU (1 << PSN) | (1 << BRN) | (1 << FRZ) | (1 << PAR) | (1 << TOX) | SLP_MASK

; wInAbility bit flags
	const_def
	const ABIL_ACTIVE
	const ABIL_PLAYER_PENDING
	const ABIL_ENEMY_PENDING
	const ABIL_PLAYER_VISIBLE
	const ABIL_ENEMY_VISIBLE

; wPlayerSubStatus1 or wEnemySubStatus1 bit flags
	const_def
	const SUBSTATUS_UNBURDEN
; These share Unburden's bit, because a Pokemon only has one of the abilities at a time
DEF SUBSTATUS_ANTICIPATED EQU SUBSTATUS_UNBURDEN ; Anticipation was used up
DEF SUBSTATUS_SUCTION_USED EQU SUBSTATUS_UNBURDEN ; Suction Cups bound a foe already
	const SUBSTATUS_SHACKLED ; held by Shackle Shot, even as a Ghost type
	const SUBSTATUS_PROTECT
	const SUBSTATUS_IDENTIFIED
	const SUBSTATUS_EMERGENCY_EXIT ; damage took HP to half or less (see HandleEmergencyExits)
	const SUBSTATUS_ENDURE
	const SUBSTATUS_FLASH_FIRE
	const SUBSTATUS_IN_LOVE

; wPlayerSubStatus2 or wEnemySubStatus2 bit flags
	const_def
	const SUBSTATUS_NO_RETREAT ; used No Retreat: can't switch out or flee
	const SUBSTATUS_MINIMIZED
	const SUBSTATUS_FAINTED
	const SUBSTATUS_IN_ABILITY
	const SUBSTATUS_TRANSFORMED
	const SUBSTATUS_LOCK_ON
	const SUBSTATUS_DESTINY_BOND
	const SUBSTATUS_CANT_RUN

; wPlayerSubStatus3 or wEnemySubStatus3 bit flags
	const_def
	const SUBSTATUS_ROLLOUT
	const SUBSTATUS_RAMPAGE
	const SUBSTATUS_IN_LOOP
	const SUBSTATUS_RECHARGE
	const SUBSTATUS_CHARGED
	const SUBSTATUS_UNDERGROUND
	const SUBSTATUS_FLYING
	const SUBSTATUS_CONFUSED

; wPlayerSubStatus4 or wEnemySubStatus4 bit flags
	const_def
	const SUBSTATUS_CURLED
	const SUBSTATUS_PENDING_ITEMLOSS
	const SUBSTATUS_FOCUS_ENERGY
	const SUBSTATUS_ROOST
	const SUBSTATUS_SUBSTITUTE
	const SUBSTATUS_FLINCHED
	const SUBSTATUS_RAGE
	const SUBSTATUS_LEECH_SEED

; wBattleTurnFlags
	const_def
	const TURNFLAG_TOOK_DAMAGE_F
	const TURNFLAG_PLAYER_POWDERED_F
	const TURNFLAG_ENEMY_POWDERED_F

DEF SEMI_INVULNERABLE_MASK EQU 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND

; wPlayerHazards or wEnemyHazards bit masks (stackable)
DEF HAZARDS_STICKY_WEB   EQU %00001000
DEF HAZARDS_SPIKES       EQU %00110000
DEF HAZARDS_TOXIC_SPIKES EQU %11000000
DEF HAZARDS_DRAGON_CHEER EQU %00000111 ; not a hazard: turns of Dragon Cheer left on this side

; wPlayerScreens or wEnemyScreens bit masks (stackable)
DEF SCREENS_REFLECT      EQU %00001111
DEF SCREENS_LIGHT_SCREEN EQU %11110000

; wPlayerWards or wEnemyWards bit masks (stackable)
DEF WARDS_SPELL_WARD  EQU %00001111
DEF WARDS_AURORA_VEIL EQU %11110000

DEF SPELL_WARD_TURNS EQU 4 ; including the turn it is used

; wPlayerWishCount or wEnemyWishCount bit masks
DEF WISH_TURNS        EQU %00000011
DEF WISH_GRUDGE       EQU %00011100 ; not a Wish: turns left of Grudge on this side
DEF WISH_GRUDGE_TURN  EQU 1 << 2 ; one turn of WISH_GRUDGE
DEF WISH_ARCANE_BLOOM EQU %11100000 ; not a side effect: cleared when the Pokemon out changes

; WISH_ARCANE_BLOOM values
DEF ARCANE_BLOOM_PLANTED EQU 1 << 5 ; used this turn
DEF ARCANE_BLOOM_BUDDED  EQU 2 << 5 ; one turn later
DEF ARCANE_BLOOM_READY   EQU 3 << 5 ; raises all stats at the end of the turn
DEF ARCANE_BLOOM_SPENT   EQU 4 << 5 ; has raised them: does nothing more

; wPlayerSeanceCount or wEnemySeanceCount bit masks (stackable): turns left
DEF SIDE_SEANCE        EQU %00001111
DEF SIDE_MYCELIUM_TRAP EQU %11110000
DEF SIDE_MYCELIUM_TRAP_TURN EQU 1 << 4 ; one turn of SIDE_MYCELIUM_TRAP

; wPlayerGuards or wEnemyGuards bit masks (stackable)
DEF GUARD_SAFEGUARD EQU %00001111
DEF GUARD_MIST      EQU %11110000

; wPlayerTailwindCount or wEnemyTailwindCount bit masks (stackable): turns left
DEF SIDE_TAILWIND   EQU %00001111
DEF SIDE_WYVERN_CRY EQU %11110000

; wPlayerSideStatus or wEnemySideStatus bit masks
DEF SIDE_CURSE          EQU %00000111 ; turns left of a Ghost-type's Curse
DEF SIDE_POWER_TRICK_F  EQU 3 ; not a side effect: cleared when the Pokemon out changes
DEF SIDE_POWER_TRICK    EQU 1 << SIDE_POWER_TRICK_F
DEF SIDE_MAGNET_RISE    EQU %01110000 ; turns left of Magnet Rise
DEF SIDE_STEALTH_ROCK_F EQU 7
DEF SIDE_STEALTH_ROCK   EQU 1 << SIDE_STEALTH_ROCK_F

; values in wBattleWeather
	const_def
	const WEATHER_NONE
	const WEATHER_RAIN
	const WEATHER_SUN
	const WEATHER_SANDSTORM
	const WEATHER_HAIL
	const WEATHER_TWILIGHT ; stronger Dragon and Dark moves, no Fairy attacks

; wAttackMissed (higher gives priority)
	const_def 1
	const ATKFAIL_MISSED    ; "<USER>'s attack missed!"
	const ATKFAIL_PROTECT   ; "<TARGET> is protecting itself!"
	const ATKFAIL_ABILITY   ; ability immunity, might have side effects
	const ATKFAIL_GENERIC   ; "But it failed!"
	const ATKFAIL_IMMUNE    ; "It doesn't affect <TARGET>!"
	const ATKFAIL_AFFECTION ; Evaded due to high Affection
	const ATKFAIL_ACCMISS   ; missed from accuracy
	const ATKFAIL_CUSTOM    ; custom message

; wMoveState
	const_def
	const MOVESTATE_PHYSICAL_F ; move is physical (needed for counter)
	const MOVESTATE_SPECIAL_F ; move is special (needed for mirror coat)
	const MOVESTATE_IGNOREABIL_F ; move ignores Abilities (Mold Breaker)
	const MOVESTATE_ENDED_F ; CheckTurn failure flag
	const MOVESTATE_OPP_PHYSICAL_F
	const MOVESTATE_OPP_SPECIAL_F
	const MOVESTATE_OPP_IGNOREABIL_F
	const MOVESTATE_OPP_ENDED_F

DEF MOVESTATE_PHYSICAL       EQU 1 << MOVESTATE_PHYSICAL_F
DEF MOVESTATE_SPECIAL        EQU 1 << MOVESTATE_SPECIAL_F
DEF MOVESTATE_CATEGORY       EQU (MOVESTATE_PHYSICAL | MOVESTATE_SPECIAL)
DEF MOVESTATE_IGNOREABIL     EQU 1 << MOVESTATE_IGNOREABIL_F
DEF MOVESTATE_ENDED          EQU 1 << MOVESTATE_ENDED_F
DEF MOVESTATE_OPP_PHYSICAL   EQU 1 << MOVESTATE_OPP_PHYSICAL_F
DEF MOVESTATE_OPP_SPECIAL    EQU 1 << MOVESTATE_OPP_SPECIAL_F
DEF MOVESTATE_OPP_CATEGORY   EQU (MOVESTATE_OPP_PHYSICAL | MOVESTATE_OPP_SPECIAL)
DEF MOVESTATE_OPP_IGNOREABIL EQU 1 << MOVESTATE_OPP_IGNOREABIL_F
DEF MOVESTATE_OPP_ENDED      EQU 1 << MOVESTATE_OPP_ENDED_F

; wMoveHitState
	const_def
	const MOVEHIT_CRITICAL_F
	const MOVEHIT_SUBSTITUTE_F

DEF MOVEHIT_CRITICAL   EQU 1 << MOVEHIT_CRITICAL_F
DEF MOVEHIT_SUBSTITUTE EQU 1 << MOVEHIT_SUBSTITUTE_F

; wDeferredSwitch
	const_def
	const SWITCH_DEFERRED
	const SWITCH_EXPLICIT
	const SWITCH_TARGET
	const SWITCH_FORCED
	const SWITCH_PURSUIT
	const SWITCH_ITEM
	const SWITCH_OPPITEM
	const SWITCH_BATON_PASS

; wBattleAction
	const_def
	const BATTLEACTION_MOVE1
	const BATTLEACTION_MOVE2
	const BATTLEACTION_MOVE3
	const BATTLEACTION_MOVE4
	const BATTLEACTION_SWITCH1
	const BATTLEACTION_SWITCH2
	const BATTLEACTION_SWITCH3
	const BATTLEACTION_SWITCH4
	const BATTLEACTION_SWITCH5
	const BATTLEACTION_SWITCH6
	const_skip
	const_skip
	const_skip
	const BATTLEACTION_STRUGGLE
	const BATTLEACTION_FORFEIT

; wBattlePlayerAction
	const_def
	const BATTLEPLAYERACTION_USEMOVE
	const BATTLEPLAYERACTION_USEITEM
	const BATTLEPLAYERACTION_SWITCH

; wBattleMenuFlags
	const_def
	const QUICK_B_F
	const QUICK_START_F
	const QUICK_SELECT_F
	const QUICK_PACK_F

DEF QUICK_B      EQU 1 << QUICK_B_F
DEF QUICK_START  EQU 1 << QUICK_START_F
DEF QUICK_SELECT EQU 1 << QUICK_SELECT_F
DEF QUICK_PACK   EQU 1 << QUICK_PACK_F

; wBattleResult
	const_def
	const WIN
	const LOSE
	const DRAW

	const_def 6
	const BATTLERESULT_CAUGHT_POKEMON_F ; 6
	const BATTLERESULT_BOX_FULL_F       ; 7
DEF BATTLERESULT_BITMASK EQU (1 << BATTLERESULT_CAUGHT_POKEMON_F) | (1 << BATTLERESULT_BOX_FULL_F)

; link_battle_record struct
DEF LINK_BATTLE_RECORD_LENGTH EQU 2 + (NAME_LENGTH - 1) + 2 * 3
DEF NUM_LINK_BATTLE_RECORDS EQU 5

; used in data/trainers/dvs.asm
DEF PERFECT_DVS EQUS "$ff, $ff, $ff"
