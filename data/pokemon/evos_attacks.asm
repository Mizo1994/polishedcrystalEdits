DEF EVOS_ATTACKS_STATE EQU -1
DEF EVOS_ATTACKS_LAST_LEVEL EQU -1
DEF EVOS_ATTACKS_CURRENT_MON EQUS ""
DEF EVOS_ATTACKS_FIRST EQU 1

MACRO evo_data
	if EVOS_ATTACKS_STATE == 0
		if !EVOS_ATTACKS_FIRST
			db -1 ; end of previous mon's moves
		endc
		REDEF EVOS_ATTACKS_FIRST EQU 0
		{EVOS_ATTACKS_CURRENT_MON}EvosAttacks:
	endc
	assert EVOS_ATTACKS_STATE != 2, "{EVOS_ATTACKS_CURRENT_MON} has evo_data after its learnset!"
	REDEF EVOS_ATTACKS_STATE EQU 1
	db \1 ; evolution type
	if \1 == EVOLVE_PARTY
		dp \2, PLAIN_FORM ; parameter
	else
		db \2 ; parameter
	endc
	if \1 == EVOLVE_STAT || \1 == EVOLVE_HOLDING
		db \3 ; ATK_*_DEF | time of day
		shift
	endc
	if _NARG > 3
		dp \3, \4
	else
		dp \3, PLAIN_FORM
	endc
ENDM

MACRO evos_attacks
	REDEF EVOS_ATTACKS_CURRENT_MON EQUS "\1"
	assert EVOS_ATTACKS_STATE != 0, "Empty learnset preceding {EVOS_ATTACKS_CURRENT_MON}!"
	REDEF EVOS_ATTACKS_STATE EQU 0
	REDEF EVOS_ATTACKS_LAST_LEVEL EQU -1
ENDM

; For split banks, adds a terminator and resets tracking
MACRO end_evos_attacks
	assert EVOS_ATTACKS_STATE != 0, "Empty learnset for {EVOS_ATTACKS_CURRENT_MON}!"
	db -1
	REDEF EVOS_ATTACKS_STATE EQU -1
	REDEF EVOS_ATTACKS_FIRST EQU 1
ENDM

MACRO learnset
	REDEF EVOS_ATTACKS_FIRST EQU 0
	if \1 < EVOS_ATTACKS_LAST_LEVEL
		warn "{EVOS_ATTACKS_CURRENT_MON} learns \2 at a lower level than previous move!"
	endc
	if EVOS_ATTACKS_LAST_LEVEL == -1 && \1 != 1
		warn "{EVOS_ATTACKS_CURRENT_MON} learns its first move at level \1 instead of level 1!"
	endc
	if \1 < 1 || \1 > 100
		warn "{EVOS_ATTACKS_CURRENT_MON} learns a move at level \1, which should be impossible!"
	endc
	REDEF EVOS_ATTACKS_LAST_LEVEL EQU \1
	if EVOS_ATTACKS_STATE != 2
		if EVOS_ATTACKS_STATE == 0
			{EVOS_ATTACKS_CURRENT_MON}EvosAttacks:
		endc
		db -1 ; end of evolutions and, if there were no evos, previous mon's moves
	endc
	REDEF EVOS_ATTACKS_STATE EQU 2
	db \1 ; level
	db \2 ; move
ENDM


; The evolution move table and the pointer table live in their own floating
; sections so that bank 6 only holds the level-up data itself.
SECTION "Evolution Moves", ROMX

INCLUDE "data/pokemon/evolution_moves.asm"

SECTION "Evolution Attack Pointers", ROMX

INCLUDE "data/pokemon/evos_attacks_pointers.asm"

SECTION "Evolutions and Attacks", ROMX

EvosAttacks::

	evos_attacks Bulbasaur
	evo_data EVOLVE_LEVEL, 16, IVYSAUR
	learnset 1, TACKLE_SCRATCH
	learnset 3, GROWL
	learnset 7, LEECH_SEED
	learnset 9, ROCK_THROW_VINE_WHIP
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 13, SLEEP_POWDER
	learnset 15, MUD_SLAP_TWIN_BEAM ; Take Down → GSC TM move
	learnset 17, ACID ; Sludge → closest available Poison move
	learnset 19, RAZOR_LEAF
	learnset 21, BODY_SLAM ; Sweet Scent → Take Down
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, GROWTH_WORK_UP
	learnset 27, DOUBLE_EDGE
	learnset 29, EARTH_POWER ; Nature Power → Earth Power
	learnset 31, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Worry Seed → event move
	learnset 33, HEALINGLIGHT ; Synthesis → similar move
	learnset 37, SEED_BOMB
	learnset 43, SLUDGE_BOMB ; TM move
	learnset 50, POWER_WHIP_WOOD_HAMMER

	evos_attacks Ivysaur
	evo_data EVOLVE_LEVEL, 32, VENUSAUR
	learnset 1, TACKLE_SCRATCH
	learnset 3, GROWL
	learnset 7, LEECH_SEED
	learnset 9, ROCK_THROW_VINE_WHIP
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 13, SLEEP_POWDER
	learnset 15, MUD_SLAP_TWIN_BEAM ; Take Down → GSC TM move
	learnset 18, ACID ; Sludge → closest available Poison move
	learnset 20, RAZOR_LEAF
	learnset 23, BODY_SLAM ; Sweet Scent → Take Down
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, GROWTH_WORK_UP
	learnset 31, DOUBLE_EDGE
	learnset 34, EARTH_POWER ; Nature Power → Earth Power
	learnset 36, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Worry Seed → event move
	learnset 39, HEALINGLIGHT ; Synthesis → similar move
	learnset 44, SEED_BOMB
	learnset 50, SLUDGE_BOMB ; TM move
	learnset 60, POWER_WHIP_WOOD_HAMMER

	evos_attacks Venusaur
	learnset 1, PETAL_DANCE_AEROBLAST ; evolution move
	learnset 1, OUTRAGE ; HGSS tutor move
	learnset 1, OVERHEAT_LEAF_DRACO
	learnset 1, TACKLE_SCRATCH
	learnset 3, GROWL
	learnset 7, LEECH_SEED
	learnset 9, ROCK_THROW_VINE_WHIP
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 13, SLEEP_POWDER
	learnset 15, MUD_SLAP_TWIN_BEAM ; Take Down → GSC TM move
	learnset 18, ACID ; Sludge → closest available Poison move
	learnset 20, RAZOR_LEAF
	learnset 23, BODY_SLAM ; Sweet Scent → Take Down
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, GROWTH_WORK_UP
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 31, DOUBLE_EDGE
	learnset 34, EARTH_POWER ; Nature Power → Earth Power
	learnset 39, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Worry Seed → event move
	learnset 45, HEALINGLIGHT ; Synthesis → similar move
	learnset 50, SEED_BOMB
	learnset 53, SLUDGE_BOMB ; Solar Beam → Sludge Bomb
	learnset 60, SOLAR_BEAM
	learnset 68, POWER_WHIP_WOOD_HAMMER

	evos_attacks Charmander
	evo_data EVOLVE_LEVEL, 16, CHARMELEON
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 7, EMBER
	learnset 10, SMOKESCREEN_FLASH
	learnset 16, METAL_CLAW ; Dragon Rage → TM move
	learnset 19, DRAGON_RAGE ; Scary Face → Dragon Rage
	learnset 25, SCARY_FACE_STRING_SHOT ; Fire Fang → Scary Face
	learnset 25, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 28, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 34, SLASH
	learnset 37, FLAMETHROWER
	learnset 40, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 43, FIRE_SPIN_INFESTATION
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, CRUNCH
	learnset 50, BELLY_DRUM
	learnset 52, FLARE_BLITZ_WAVE_CRASH ; Sw/Sh move

	evos_attacks Charmeleon
	evo_data EVOLVE_LEVEL, 36, CHARIZARD
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 7, EMBER
	learnset 10, SMOKESCREEN_FLASH
	learnset 17, METAL_CLAW ; Dragon Rage → TM move
	learnset 21, DRAGON_RAGE ; Scary Face → Dragon Rage
	learnset 28, SCARY_FACE_STRING_SHOT ; Fire Fang → Scary Face
	learnset 28, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 32, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 39, SLASH
	learnset 43, FLAMETHROWER
	learnset 46, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 47, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, FIRE_SPIN_INFESTATION
	learnset 54, CRUNCH
	learnset 58, BELLY_DRUM
	learnset 61, FLARE_BLITZ_WAVE_CRASH ; Sw/Sh move

	evos_attacks Charizard
	learnset 1, WING_ATTACK ; evolution move
	learnset 1, FLARE_BLITZ_WAVE_CRASH
	learnset 1, DRAGONBREATH
	learnset 1, DRAGON_CLAW
	learnset 1, SHADOW_CLAW
	learnset 1, AIR_SLASH
	learnset 1, OUTRAGE ; HGSS tutor move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 7, EMBER
	learnset 10, SMOKESCREEN_FLASH
	learnset 17, METAL_CLAW ; Dragon Rage → TM move
	learnset 21, DRAGON_RAGE ; Scary Face → Dragon Rage
	learnset 28, SCARY_FACE_STRING_SHOT ; Fire Fang → Scary Face
	learnset 28, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 32, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 36, ACID ; Air Cutter
	learnset 38, MINIMIZE ; Defog (new move)
	learnset 39, SCALD ; Scorching Sands (TM move)
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 41, SLASH
	learnset 47, FLAMETHROWER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 52, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, FIRE_SPIN_INFESTATION
	learnset 60, OUTRAGE
	learnset 62, CRUNCH
	learnset 68, BELLY_DRUM
	learnset 71, FLARE_BLITZ_WAVE_CRASH
	learnset 74, OVERHEAT_LEAF_DRACO
	learnset 77, HURRICANE ; Sw/Sh move

	evos_attacks Squirtle
	evo_data EVOLVE_LEVEL, 16, WARTORTLE
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER ; Tail Whip → similar move
	learnset 7, WATER_GUN
	learnset 10, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 13, AQUA_JET ; Bubble → egg move
	learnset 16, BITE
	learnset 19, RAPID_SPIN
	learnset 22, PROTECT
	learnset 25, WATER_PULSE
	learnset 28, AQUA_TAIL
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 31, CLOSE_COMBAT ; Skull Bash → new move
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, ZEN_HEADBUTT
	learnset 34, MIRROR_COAT ; Iron Defense → egg move
	learnset 37, RAIN_DANCE
	learnset 40, HYDRO_PUMP_ARMOR_CANNON
	learnset 43, SHELL_SMASH ; Sw/Sw move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 52, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks Wartortle
	evo_data EVOLVE_LEVEL, 36, BLASTOISE
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER ; Tail Whip → similar move
	learnset 7, WATER_GUN
	learnset 10, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 13, AQUA_JET ; Bubble → egg move
	learnset 16, BITE
	learnset 20, RAPID_SPIN
	learnset 24, PROTECT
	learnset 28, WATER_PULSE
	learnset 32, AQUA_TAIL
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 36, CLOSE_COMBAT ; Skull Bash → new move
	learnset 37, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, ZEN_HEADBUTT
	learnset 40, MIRROR_COAT ; Iron Defense → egg move
	learnset 42, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 44, RAIN_DANCE
	learnset 48, HYDRO_PUMP_ARMOR_CANNON
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 52, SHELL_SMASH ; Sw/Sw move
	learnset 56, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks Blastoise
	learnset 1, FLASH_CANNON ; evolution move
	learnset 1, AURA_SPHERE ; new move
	learnset 1, ZAP_CANNON_LIGHT_OF_RUIN ; event move
	learnset 1, OUTRAGE ; HGSS tutor move
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER ; Tail Whip → similar move
	learnset 7, WATER_GUN
	learnset 10, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 13, AQUA_JET ; Bubble → egg move
	learnset 16, BITE
	learnset 20, RAPID_SPIN
	learnset 24, PROTECT
	learnset 28, WATER_PULSE
	learnset 32, AQUA_TAIL
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 37, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 39, CLOSE_COMBAT ; Skull Bash → new move
	learnset 41, OCTAZOOKA_MIRROR_SHOT
	learnset 42, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 43, ZEN_HEADBUTT
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 46, MIRROR_COAT ; Iron Defense → egg move
	learnset 48, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, RAIN_DANCE
	learnset 60, HYDRO_PUMP_ARMOR_CANNON
	learnset 63, FLARE_BLITZ_WAVE_CRASH ; Wave Crash
	learnset 67, SHELL_SMASH ; Sw/Sw move
if !DEF(FAITHFUL)
	learnset 75, IRON_HEAD_HYPER_FANG ; TM move
endc

	evos_attacks Caterpie
	evo_data EVOLVE_LEVEL, 7, METAPOD
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 5, BUG_BITE
	learnset 9, MYSTIC_FIRE ; Electroweb

	evos_attacks Metapod
	evo_data EVOLVE_LEVEL, 10, BUTTERFREE
	learnset 1, TACKLE_SCRATCH ; Caterpie move
	learnset 1, BUG_BITE
	learnset 1, SCARY_FACE_STRING_SHOT ; Caterpie move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 9, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 9, MYSTIC_FIRE ; Electroweb

	evos_attacks Butterfree
	learnset 1, TACKLE_SCRATCH ; Caterpie move
	learnset 1, SCARY_FACE_STRING_SHOT ; Caterpie move
	learnset 1, GUST
	learnset 11, CONFUSION
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 13, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, FIRE_SPIN_INFESTATION ; new move
	learnset 16, WHIRLPOOL
	learnset 17, SLEEP_POWDER ; Psybeam → Sleep Powder
	learnset 19, PSYBEAM ; Silver Wind → Psybeam
	learnset 19, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, ACID ; Air Cutter
	learnset 22, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 24, SAFEGUARD
	learnset 26, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 29, TAUNT ; Powder Dust (new move)
	learnset 30, SING_HYPNOSIS_SPORE ; Whirlwind → new move
	learnset 31, BUG_BUZZ
	learnset 31, DRAINING_KISS ; Storm Front
	learnset 33, BATON_PASS
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, EXTRASENSORY ; Rage Powder → RBY TM move
	learnset 35, DRAGON_PULSE_POLLEN_PUFF ; Pollen Puff
	learnset 36, TAILWIND ; new move
	learnset 37, AGILITY_ROCK_POLISH ; Captivate → new move
	learnset 40, REFLECT ; Captivate → new move
	learnset 40, CAPTIVATE
	learnset 42, HEALINGLIGHT ; Tailwind → new move
	learnset 44, AIR_SLASH
	learnset 47, PSYCHIC_M ; Quiver Dance → TM move
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR

	evos_attacks Weedle
	evo_data EVOLVE_LEVEL, 7, KAKUNA
	learnset 1, POISON_STING
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 5, BUG_BITE
	learnset 9, MYSTIC_FIRE ; Electroweb

	evos_attacks Kakuna
	evo_data EVOLVE_LEVEL, 10, BEEDRILL
	learnset 1, POISON_STING ; Weedle move
	learnset 1, BUG_BITE
	learnset 1, SCARY_FACE_STRING_SHOT ; Weedle move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 9, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 9, MYSTIC_FIRE ; Electroweb

	evos_attacks Beedrill
	learnset 1, POISON_STING ; Weedle move
	learnset 1, SCARY_FACE_STRING_SHOT ; Weedle move
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 1, U_TURN ; evolution move
	learnset 11, RAGE
	learnset 13, PURSUIT
	learnset 15, FIRE_SPIN_INFESTATION ; new move
	learnset 17, AERIAL_ACE
	learnset 19, MYSTIC_FIRE ; Electroweb
	learnset 20, FOCUS_ENERGY
	learnset 22, FELL_STINGER
	learnset 23, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 24, POISON_JAB
	learnset 26, FEINT_ATTACK ; Assurance → similar move
	learnset 29, TOXIC_SPIKES
	learnset 31, CAPTIVATE
	learnset 32, DOUBLE_SLAP_PIN_MISSILE
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, X_SCISSOR
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 38, DRILL_RUN
	learnset 40, AGILITY_ROCK_POLISH
	learnset 42, SWORDS_DANCE ; Endeavor → TM move
	learnset 44, OUTRAGE ; Fell Stinger → LGPE move
	learnset 50, POWER_WHIP_WOOD_HAMMER

	evos_attacks Pidgey
	evo_data EVOLVE_LEVEL, 18, PIDGEOTTO
	learnset 1, TACKLE_SCRATCH
	learnset 3, GUST
	learnset 5, MUD_SLAP_TWIN_BEAM ; Gust → GSC TM move
	learnset 7, QUICK_ATTACK ; Sand Attack → Gust
	learnset 9, CHARM ; Feather Dance
	learnset 12, RAGE
	learnset 14, WING_ATTACK
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 17, WHIRLPOOL ; Whirlwind → RBY TM move
	learnset 19, DRAINING_KISS ; Storm Front
	learnset 21, FEINT_ATTACK ; Twister → egg move
	learnset 23, ACID ; Air Cutter
	learnset 25, SWIFT ; Feather Dance → TM move
	learnset 29, AGILITY_ROCK_POLISH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, STEEL_WING_PSYSHIELD_BASH
	learnset 37, ROOST
	learnset 41, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Tailwind → new move
	learnset 43, TAILWIND ; new move
	learnset 45, DOUBLE_EDGE ; Mirror Move → TM move
	learnset 49, AIR_SLASH
	learnset 52, U_TURN
	learnset 53, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 55, HURRICANE
	learnset 58, BRAVE_BIRD

	evos_attacks Pidgeotto
	evo_data EVOLVE_LEVEL, 36, PIDGEOT
	learnset 1, GUST
	learnset 1, TACKLE_SCRATCH
	learnset 5, MUD_SLAP_TWIN_BEAM ; Gust → GSC TM move
	learnset 7, QUICK_ATTACK ; Sand Attack → Gust
	learnset 9, CHARM ; Feather Dance
	learnset 12, RAGE
	learnset 14, WING_ATTACK
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 17, WHIRLPOOL ; Whirlwind → RBY TM move
	learnset 20, DRAINING_KISS ; Storm Front
	learnset 23, FEINT_ATTACK ; Twister → egg move
	learnset 25, ACID ; Air Cutter
	learnset 28, SWIFT ; Feather Dance → TM move
	learnset 31, AGILITY_ROCK_POLISH
	learnset 36, STEEL_WING_PSYSHIELD_BASH
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 40, ROOST
	learnset 44, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Tailwind → new move
	learnset 45, TAILWIND ; new move
	learnset 47, DOUBLE_EDGE ; Mirror Move → TM move
	learnset 50, AIR_SLASH
	learnset 56, U_TURN
	learnset 57, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 60, HURRICANE
	learnset 64, BRAVE_BIRD

	evos_attacks Pidgeot
	learnset 1, GUST
	learnset 1, TACKLE_SCRATCH
	learnset 5, MUD_SLAP_TWIN_BEAM ; Gust → GSC TM move
	learnset 7, QUICK_ATTACK ; Sand Attack → Gust
	learnset 9, CHARM ; Feather Dance
	learnset 12, RAGE
	learnset 14, WING_ATTACK
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 17, WHIRLPOOL ; Whirlwind → RBY TM move
	learnset 20, DRAINING_KISS ; Storm Front
	learnset 23, FEINT_ATTACK ; Twister → egg move
	learnset 25, ACID ; Air Cutter
	learnset 28, SWIFT ; Feather Dance → TM move
	learnset 31, AGILITY_ROCK_POLISH
	learnset 38, STEEL_WING_PSYSHIELD_BASH
	learnset 40, ROOST
	learnset 41, MINIMIZE ; Defog (new move)
	learnset 42, VENOSHOCK ; Gravel Storm (new move)
	learnset 44, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Tailwind → new move
	learnset 45, TAILWIND ; new move
	learnset 47, DOUBLE_EDGE ; Mirror Move → TM move
	learnset 50, AIR_SLASH
	learnset 60, U_TURN
	learnset 61, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 63, CLOSE_COMBAT
	learnset 67, HURRICANE
	learnset 70, BRAVE_BIRD

	evos_attacks RattataPlain
	evo_data EVOLVE_LEVEL, 20, RATICATE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, QUICK_ATTACK
	learnset 7, FOCUS_ENERGY
	learnset 10, BITE
	learnset 13, PURSUIT
	learnset 15, GROWTH_WORK_UP
	learnset 16, IRON_HEAD_HYPER_FANG
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, SUCKER_PUNCH
	learnset 20, TAUNT
	learnset 22, BODY_SLAM
	learnset 25, SWORDS_DANCE ; Assurance → similar move
	learnset 28, SUPER_FANG
	learnset 31, DOUBLE_EDGE
	learnset 34, COUNTER ; Endeavor → egg move
	learnset 40, EXTREMESPEED

	evos_attacks RattataAlolan
	evo_data EVOLVE_LEVEL, 20, RATICATE, ALOLAN_FORM
	learnset 1, BITE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, QUICK_ATTACK
	learnset 7, FOCUS_ENERGY
	learnset 10, FEINT_ATTACK
	learnset 13, SWAGGER
	learnset 15, GROWTH_WORK_UP
	learnset 16, IRON_HEAD_HYPER_FANG
	learnset 19, SUCKER_PUNCH
	learnset 20, TAUNT
	learnset 22, CRUNCH
	learnset 22, SNARL ; SNARL
	learnset 22, POISON_FANG
	learnset 25, SWORDS_DANCE ; Assurance → similar move
	learnset 28, SUPER_FANG
	learnset 31, DOUBLE_EDGE
	learnset 34, COUNTER ; Endeavor → egg move
	learnset 40, THUNDER_WAVE_GLARE_STUN_SPORE

	evos_attacks RaticatePlain
	learnset 1, SCARY_FACE_STRING_SHOT ; evolution move
	learnset 1, SWORDS_DANCE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, QUICK_ATTACK
	learnset 7, FOCUS_ENERGY
	learnset 10, BITE
	learnset 13, PURSUIT
	learnset 15, GROWTH_WORK_UP
	learnset 16, IRON_HEAD_HYPER_FANG
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, SUCKER_PUNCH
	learnset 20, TAUNT
	learnset 22, FIRE_PUNCH_FIRE_FANG
	learnset 22, ICE_PUNCH_ICE_FANG
	learnset 22, THUNDERPUNCH_THUNDER_FANG
	learnset 28, SWORDS_DANCE ; Assurance → similar move
	learnset 31, SUPER_FANG
	learnset 34, DOUBLE_EDGE
	learnset 37, COUNTER ; Endeavor → egg move
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 44, EXTREMESPEED
	learnset 49, REVERSAL
	
	evos_attacks RaticateAlolan
	learnset 1, SCARY_FACE_STRING_SHOT ; evolution move
	learnset 1, SWORDS_DANCE
	learnset 1, BITE
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, QUICK_ATTACK
	learnset 7, FOCUS_ENERGY
	learnset 10, FEINT_ATTACK
	learnset 13, SWAGGER
	learnset 15, GROWTH_WORK_UP
	learnset 16, IRON_HEAD_HYPER_FANG
	learnset 19, SUCKER_PUNCH
	learnset 20, TAUNT
	learnset 22, CRUNCH
	learnset 22, SWORDS_DANCE
	learnset 22, POISON_FANG
	learnset 25, SNARL ; SNARL
	learnset 28, KNOCK_OFF ; Assurance → similar move
	learnset 31, SUPER_FANG
	learnset 34, DOUBLE_EDGE
	learnset 37, COUNTER ; Endeavor → egg move
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 44, THUNDER_WAVE_GLARE_STUN_SPORE

	evos_attacks Spearow
	evo_data EVOLVE_LEVEL, 20, FEAROW
	learnset 1, PECK
	learnset 1, PURSUIT
	learnset 1, GROWL
	learnset 4, LEER
	learnset 8, DRAGON_RAGE ; Sonic Boom
	learnset 11, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 13, AERIAL_ACE
	learnset 15, FEINT_ATTACK
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 18, SWIFT ; Mirror Move → TM move
	learnset 20, ACID ; Air Cutter
	learnset 22, STEEL_WING_PSYSHIELD_BASH ; Assurance → similar move
	learnset 23, CHARM ; Feather Dance
	learnset 25, AGILITY_ROCK_POLISH
	learnset 27, TAILWIND ; new move
	learnset 29, FOCUS_ENERGY
	learnset 32, ROOST
	learnset 33, MINIMIZE ; Defog (new move)
	learnset 36, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL

	evos_attacks Fearow
	learnset 1, QUICK_ATTACK ; Pluck → egg move
	learnset 1, PECK
	learnset 1, PURSUIT
	learnset 1, GROWL
	learnset 4, LEER
	learnset 8, DRAGON_RAGE ; Sonic Boom
	learnset 11, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 13, AERIAL_ACE
	learnset 15, FEINT_ATTACK
	learnset 16, BUG_BITE ; Pluck
	learnset 18, SWIFT ; Mirror Move → TM move
	learnset 20, ACID ; Air Cutter
	learnset 22, STEEL_WING_PSYSHIELD_BASH ; Assurance → similar move
	learnset 24, CHARM ; Feather Dance
	learnset 27, AGILITY_ROCK_POLISH
	learnset 29, TAILWIND ; new move
	learnset 32, FOCUS_ENERGY
	learnset 36, ROOST
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 41, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 43, DRILL_RUN
	learnset 45, DOUBLE_EDGE ; Drill Run → tutor move
	learnset 47, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 59, POWER_WHIP_WOOD_HAMMER

	evos_attacks Ekans
	evo_data EVOLVE_LEVEL, 22, ARBOK, NO_FORM ; preserve pre-evo form
	learnset 1, WRAP
	learnset 1, LEER
	learnset 4, POISON_STING
	learnset 7, POISONPOWDER_POISON_GAS ; Poison Gas (non-canon level-up)
	learnset 9, BITE
	learnset 10, KARATE_CHOP ; Poison Tail
	learnset 12, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 14, FIRE_SPIN_INFESTATION ; new move
	learnset 17, SCREECH
	learnset 20, POISON_JAB
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DISABLE
	learnset 26, IRON_HEAD_HYPER_FANG ; Stockpile + Spit Up + Swallow → egg move
	learnset 28, PURSUIT ; Acid Spray → egg move
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 35, CRUNCH ; Mud Bomb → TM move
	learnset 35, SUCKER_PUNCH
	learnset 36, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Gastro Acid → TM move
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 38, IRON_TAIL ; Belch → TM move
	learnset 41, HAZE
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 44, BULK_UP ; Coil
	learnset 49, GUNK_SHOT

	evos_attacks Arbok
	learnset 1, WRAP
	learnset 1, LEER
	learnset 1, CRUNCH ; evolution move
	learnset 4, POISON_STING
	learnset 7, POISONPOWDER_POISON_GAS ; Poison Gas (non-canon level-up)
	learnset 9, BITE
	learnset 10, KARATE_CHOP ; Poison Tail
	learnset 12, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 14, FIRE_SPIN_INFESTATION ; new move
	learnset 17, SCREECH
	learnset 20, POISON_JAB
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, DISABLE ; Stockpile + Spit Up + Swallow → egg move
	learnset 28, IRON_HEAD_HYPER_FANG
	learnset 30, POISON_FANG ; non-canon level-up
	learnset 32, PURSUIT ; Acid Spray → egg move
	learnset 35, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, CRUNCH ; Mud Bomb → TM move
	learnset 39, SUCKER_PUNCH
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Gastro Acid → TM move
	learnset 48, IRON_TAIL ; Belch → TM move
	learnset 51, HAZE
	learnset 53, PSYCHO_CUT ; Psychic Fangs
	learnset 56, BULK_UP ; Coil
	learnset 63, GUNK_SHOT

	evos_attacks Pikachu
	evo_data EVOLVE_ITEM, THUNDERSTONE, RAICHU, PLAIN_FORM
	evo_data EVOLVE_ITEM, ODD_SOUVENIR, RAICHU, ALOLAN_FORM
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 42, THUNDERBOLT
	learnset 45, AGILITY_ROCK_POLISH
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks RaichuPlain
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERBOLT ; evolution move
	learnset 1, REVERSAL ; Sw/Sh move
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 30, SHOCKWAVE
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 44, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 50, WILD_CHARGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, LIGHT_SCREEN
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks RaichuAlolan
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERBOLT
	learnset 1, PSYCHIC_M ; evolution move
	learnset 1, REVERSAL ; Sw/Sh move
	learnset 1, PSYSHOCK
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 30, SHOCKWAVE
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 44, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 50, WILD_CHARGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, LIGHT_SCREEN
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks SandshrewPlain
	evo_data EVOLVE_LEVEL, 22, SANDSLASH, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 5, POISON_STING
	learnset 7, ROLLOUT
	learnset 9, RAPID_SPIN
	learnset 11, DOUBLE_SLAP_PIN_MISSILE ; Fury Cutter → new move
	learnset 14, MAGNITUDE
	learnset 17, SWIFT
	learnset 20, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 23, METAL_CLAW ; Sand Tomb → HGSS tutor move
	learnset 26, SLASH
	learnset 28, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, SCALD ; Scorching Sands (TM move)
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 32, INFERNAL_PARADE_BITTER_MALICE ; Barb Barrage
	learnset 34, GYRO_BALL
	learnset 38, SWORDS_DANCE
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 42, SANDSTORM
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, EARTHQUAKE
	learnset 50, NIGHT_SLASH
	learnset 54, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul (new move)

	evos_attacks SandshrewAlolan
	evo_data EVOLVE_ITEM, ICE_STONE, SANDSLASH, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 3, FOCUS_ENERGY ; Bide → new move
	learnset 5, EMBER ; Powder Snow
	learnset 7, DEFENSE_CURL_WITHDRAW_HARDEN ; Ice Ball → TM move
	learnset 9, RAPID_SPIN
	learnset 11, DOUBLE_SLAP_PIN_MISSILE ; Fury Cutter → new move
	learnset 13, ICY_WIND
	learnset 14, METAL_CLAW
	learnset 17, SWIFT
	learnset 20, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 23, ROLLOUT ; Iron Defense → TM move
	learnset 25, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → TM move
	learnset 26, SLASH
	learnset 30, IRON_HEAD_HYPER_FANG
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 34, GYRO_BALL
	learnset 38, SWORDS_DANCE
	learnset 42, HAIL
	learnset 44, FORESIGHT ; Aurora Veil; new move
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, BLIZZARD
	learnset 50, NIGHT_SLASH
	learnset 54, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul (new move)

	evos_attacks SandslashPlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, SLASH ; Crush Claw → Slash ; evolution move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 5, POISON_STING
	learnset 7, ROLLOUT
	learnset 9, RAPID_SPIN
	learnset 11, DOUBLE_SLAP_PIN_MISSILE ; Fury Cutter → new move
	learnset 14, MAGNITUDE
	learnset 17, SWIFT
	learnset 20, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 24, SUPER_FANG ; Sand Tomb → HGSS tutor move
	learnset 25, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → TM move
	learnset 26, STOMP_DIRE_CLAW ; Dire Claw
	learnset 28, METAL_CLAW ; Slash → TM move
	learnset 29, SCALD ; Scorching Sands (TM move)
	learnset 30, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 35, INFERNAL_PARADE_BITTER_MALICE ; Barb Barrage
	learnset 36, DRILL_RUN
	learnset 38, GYRO_BALL
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 43, SWORDS_DANCE
	learnset 48, SANDSTORM
	learnset 50, NIGHT_SLASH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, EARTHQUAKE
	learnset 58, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul (new move)

	evos_attacks SandslashAlolan
	learnset 1, EMBER ; Powder Snow
	learnset 1, ICICLE_SPEAR ; evolution move
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, MIRROR_COAT ; Metal Burst → similar move
	learnset 1, ICICLE_CRASH ; evolution move
	learnset 1, SLASH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROLLOUT ; Ice Ball → TM move
	learnset 1, METAL_CLAW
	learnset 30, STOMP_DIRE_CLAW ; Dire Claw
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, DRILL_RUN
	learnset 38, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → TM move
	learnset 48, HAIL
	learnset 50, NIGHT_SLASH
	learnset 51, FORESIGHT ; Aurora Veil; new move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, BLIZZARD
	learnset 58, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul (new move)

	evos_attacks NidoranF
	evo_data EVOLVE_LEVEL, 16, NIDORINA
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 7, LEER ; Tail Whip → similar move
	learnset 9, DOUBLE_KICK
	learnset 13, POISON_STING
	learnset 16, KARATE_CHOP ; Poison Tail
	learnset 19, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 21, BITE
	learnset 25, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Helping Hand → event move
	learnset 28, FLATTER
	learnset 31, TOXIC_SPIKES
	learnset 33, HEALINGLIGHT ; Flatter → event move (Moonlight)
	learnset 35, SHOCKWAVE
	learnset 37, CRUNCH
	learnset 39, POISON_FANG
	learnset 43, CHARM ; Captivate → egg move
	learnset 43, CAPTIVATE
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, POISON_JAB
	learnset 47, SUPER_FANG

	evos_attacks Nidorina
	evo_data EVOLVE_ITEM, MOON_STONE, NIDOQUEEN
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 7, LEER ; Tail Whip → similar move
	learnset 9, DOUBLE_KICK
	learnset 13, POISON_STING
	learnset 16, KARATE_CHOP ; Poison Tail
	learnset 20, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 23, BITE
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Helping Hand → event move
	learnset 32, FLATTER
	learnset 35, TOXIC_SPIKES
	learnset 38, HEALINGLIGHT ; Flatter → event move (Moonlight)
	learnset 41, SHOCKWAVE
	learnset 43, CRUNCH
	learnset 46, POISON_FANG
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, CHARM ; Captivate → egg move
	learnset 50, CAPTIVATE
	learnset 54, DRILL_RUN
	learnset 58, POISON_JAB
	learnset 64, SUPER_FANG

	evos_attacks Nidoqueen
	learnset 1, CLOSE_COMBAT
	learnset 1, SLUDGE_BOMB
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, DOUBLE_KICK
	learnset 1, POISON_STING
	learnset 1, TAUNT
	learnset 1, CAPTIVATE ; pre-evolution move
	learnset 1, KARATE_CHOP ; Poison Tail
	learnset 23, OUTRAGE ; Chip Away → HGSS tutor move
	learnset 31, VENOSHOCK
	learnset 35, BODY_SLAM
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SHOCKWAVE
	learnset 43, EARTH_POWER
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 58, CLOSE_COMBAT
	learnset 61, EXTREMESPEED ; Superpower
	learnset 64, SUPER_FANG

	evos_attacks NidoranM
	evo_data EVOLVE_LEVEL, 16, NIDORINO
	learnset 1, LEER
	learnset 1, PECK
	learnset 7, FOCUS_ENERGY
	learnset 9, DOUBLE_KICK
	learnset 13, POISON_STING
	learnset 16, KARATE_CHOP ; Poison Tail
	learnset 19, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 21, HEADBUTT
	learnset 25, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Helping Hand → event move
	learnset 28, FLATTER
	learnset 31, TOXIC_SPIKES
	learnset 33, HEALINGLIGHT ; Flatter → event move (Morning Sun)
	learnset 35, SHOCKWAVE
	learnset 37, POISON_JAB
	learnset 43, CHARM ; Captivate → egg move
	learnset 43, CAPTIVATE
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, POWER_WHIP_WOOD_HAMMER ; Horn Drill → Nidoking move
	learnset 47, SUPER_FANG

	evos_attacks Nidorino
	evo_data EVOLVE_ITEM, MOON_STONE, NIDOKING
	learnset 1, LEER
	learnset 1, PECK
	learnset 7, FOCUS_ENERGY
	learnset 9, DOUBLE_KICK
	learnset 13, POISON_STING
	learnset 16, KARATE_CHOP ; Poison Tail
	learnset 20, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 23, HEADBUTT
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Helping Hand → event move
	learnset 32, FLATTER
	learnset 35, TOXIC_SPIKES
	learnset 38, HEALINGLIGHT ; Flatter → event move (Morning Sun)
	learnset 41, SHOCKWAVE
	learnset 43, POISON_JAB
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, CHARM ; Captivate → egg move
	learnset 50, CAPTIVATE
	learnset 54, DRILL_RUN
	learnset 58, POWER_WHIP_WOOD_HAMMER ; Horn Drill → Nidoking move

	evos_attacks Nidoking
	learnset 1, POWER_WHIP_WOOD_HAMMER
	learnset 1, SLUDGE_BOMB
	learnset 1, PECK
	learnset 1, FOCUS_ENERGY
	learnset 1, DOUBLE_KICK
	learnset 1, POISON_STING
	learnset 1, TAUNT
	learnset 1, CAPTIVATE ; pre-evolution move
	learnset 1, KARATE_CHOP ; Poison Tail
	learnset 23, OUTRAGE ; Chip Away → HGSS tutor move
	learnset 31, DRILL_RUN
	learnset 35, THRASH
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SHOCKWAVE
	learnset 43, EARTH_POWER
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 58, POWER_WHIP_WOOD_HAMMER
	learnset 64, SUPER_FANG

	evos_attacks Clefairy
	evo_data EVOLVE_ITEM, MOON_STONE, CLEFABLE
	learnset 1, DISARM_VOICE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, ENCORE
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 7, SING_HYPNOSIS_SPORE
	learnset 10, DOUBLE_SLAP_PIN_MISSILE
	learnset 10, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 16, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Follow Me → new move
	learnset 19, DIZZY_PUNCH ; Bestow → Crystal unique move
	learnset 22, TRI_ATTACK ; Wake-Up Slap → RBY TM move
	learnset 25, MINIMIZE
	learnset 28, DRAINING_KISS ; Stored Power → Sw/Sh move
	learnset 30, DAZZLE
	learnset 31, METRO_TRANSFORM
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, MYSTIC_FIRE
	learnset 34, REFLECT ; Cosmic Power → TM move
	learnset 37, LIGHT_SCREEN ; Lucky Chant → TM move
	learnset 38, CAPTIVATE ; new move
	learnset 38, PSYSHOCK
	learnset 40, BODY_SLAM
	learnset 42, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, HEALINGLIGHT ; Moonlight → similar move
	learnset 46, MOONBLAST
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, BELLY_DRUM ; Gravity → egg move
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 52, EXTRASENSORY ; new move
	learnset 55, HEAL_BELL ; Healing Wish → HGSS tutor move
	learnset 60, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST

	evos_attacks Clefable
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, HEALINGLIGHT ; Moonlight → similar move
	learnset 1, DISARM_VOICE
	learnset 1, PLAY_ROUGH ; LGPE TM move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, MINIMIZE
	learnset 1, METRO_TRANSFORM
	learnset 1, DOUBLE_SLAP_PIN_MISSILE
	learnset 1, MYSTIC_FIRE
	learnset 1, CAPTIVATE ; new move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, PSYSHOCK
	learnset 1, WING_ATTACK ; Covet (tutor or egg move)
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 49, BELLY_DRUM ; Gravity → egg move
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 52, EXTRASENSORY ; new move
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, HEAL_BELL ; Healing Wish → HGSS tutor move
	learnset 60, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	

	evos_attacks VulpixPlain
	evo_data EVOLVE_ITEM, FIRE_STONE, NINETALES, PLAIN_FORM
	learnset 1, EMBER
	learnset 4, GROWL ; Tail Whip → new move
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 9, CHARM ; Baby-Doll Eyes → similar move
	learnset 10, QUICK_ATTACK
	learnset 12, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 18, SEISMIC_TOSS_NIGHT_SHADE ; Payback → new move
	learnset 20, WILL_O_WISP
	learnset 22, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 23, FEINT_ATTACK
	learnset 26, HEX
	learnset 28, PAIN_SPLIT ; Flame Burst → HGSS tutor move
	learnset 31, EXTRASENSORY
	learnset 34, SAFEGUARD
	learnset 36, FLAMETHROWER
	learnset 39, SING_HYPNOSIS_SPORE ; Imprison → egg move
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 42, FIRE_BLAST
	learnset 44, SHADOW_BALL ; Grudge → TM move
	learnset 44, SHELL_SMASH ; Grudge
	learnset 47, DISABLE ; Captivate → egg move
	learnset 47, CAPTIVATE
	learnset 50, OVERHEAT_LEAF_DRACO ; Inferno → egg move
	learnset 53, HEALINGLIGHT ; new move

	evos_attacks VulpixAlolan
	evo_data EVOLVE_ITEM, ICE_STONE, NINETALES, ALOLAN_FORM
	learnset 1, EMBER ; Powder Snow
	learnset 4, GROWL ; Tail Whip → new move
	learnset 7, ROAR_SPELLBIND
	learnset 9, CHARM ; Baby-Doll Eyes → similar move
	learnset 10, ICE_SHARD_BULLET_PUNCH
	learnset 12, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, DISARM_VOICE ; Icy Wind → new move
	learnset 16, ICY_WIND
	learnset 18, SEISMIC_TOSS_NIGHT_SHADE ; Payback → new move
	learnset 20, HAIL ; Mist → TM move
	learnset 22, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 23, FEINT_ATTACK
	learnset 26, HEX
	learnset 28, AURORA_BEAM
	learnset 30, FLAMETHROWER ; Freeze-Dry
	learnset 31, EXTRASENSORY
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, SAFEGUARD
	learnset 36, ICE_BEAM
	learnset 39, SING_HYPNOSIS_SPORE ; Imprison → egg move
	learnset 42, BLIZZARD
	learnset 44, SHADOW_BALL ; Grudge → TM move
	learnset 44, FORESIGHT ; Aurora Veil
	learnset 44, SHELL_SMASH ; Grudge
	learnset 47, DISABLE ; Captivate → egg move
	learnset 47, CAPTIVATE
	learnset 50, MOONBLAST ; Sheer Cold → egg move
	learnset 53, HEALINGLIGHT ; new move

	evos_attacks NinetalesPlain
	learnset 1, NASTY_PLOT ; evolution move
	learnset 1, FLAMETHROWER
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, QUICK_ATTACK
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, SAFEGUARD
	learnset 1, MYSTIC_FIRE ; evolution move
	learnset 1, CAPTIVATE ; pre-evolution move
	learnset 1, PSYSHOCK
	learnset 25, FIRE_SPIN_INFESTATION
	learnset 35, WILL_O_WISP
	learnset 38, SCALD ; Scorching Sands (TM move)
	learnset 44, SHELL_SMASH ; Grudge
	learnset 46, FIRE_BLAST
	learnset 48, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 50, DAZZLE ; Séance
	learnset 58, OVERHEAT_LEAF_DRACO
	learnset 64, INFERNAL_PARADE_BITTER_MALICE

	evos_attacks NinetalesAlolan
	learnset 1, EMBER ; Powder Snow
	learnset 1, DAZZLINGLEAM ; evolution move
	learnset 1, NASTY_PLOT
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, ICE_BEAM
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, SAFEGUARD
	learnset 1, CAPTIVATE ; pre-evolution move
	learnset 1, PSYSHOCK
	learnset 1, WING_ATTACK ; Covet (tutor or egg move)
	learnset 1, FORESIGHT ; Aurora Veil
	learnset 17, ICE_SHARD_BULLET_PUNCH
	learnset 32, AURORA_BEAM
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 44, SHELL_SMASH ; Grudge
	learnset 45, FLAMETHROWER ; Freeze-Dry
	learnset 50, BLIZZARD
	learnset 60, MOONBLAST

	evos_attacks Jigglypuff
	evo_data EVOLVE_ITEM, MOON_STONE, WIGGLYTUFF
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Igglybuff move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 8, WING_ATTACK ; Covet
	learnset 9, DIZZY_PUNCH ; Play Nice → Crystal unique move
	learnset 11, DISARM_VOICE
	learnset 14, DISABLE
	learnset 17, DOUBLE_SLAP_PIN_MISSILE
	learnset 20, ROLLOUT
	learnset 22, CHARM ; Round → Igglybuff move
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, CAPTIVATE ; new move
	learnset 25, PERISH_SONG
	learnset 27, MEAN_LOOK_SPIDER_WEB ; Wake-Up Slap → new move
	learnset 30, REST
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, BODY_SLAM
	learnset 35, GYRO_BALL
	learnset 36, PSYSHOCK
	learnset 38, HEAL_BELL ; Mimic → HGSS tutor move
	learnset 40, WISH
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, HYPER_VOICE
	learnset 45, DOUBLE_EDGE
	learnset 50, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst

	evos_attacks Wigglytuff
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, MINIMIZE ; LGPE move
	learnset 1, NASTY_PLOT ; SV TM move
	learnset 1, DOUBLE_EDGE
	learnset 1, PLAY_ROUGH
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, DISABLE
	learnset 1, DOUBLE_SLAP_PIN_MISSILE
	learnset 1, WISH
	learnset 1, CAPTIVATE ; new move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, PSYSHOCK
	learnset 1, WING_ATTACK ; Covet
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 50, PERISH_SONG
	learnset 55, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 60, MOONBLAST

	evos_attacks Zubat
	evo_data EVOLVE_LEVEL, 22, GOLBAT
	learnset 1, ABSORB
	learnset 1, GUST
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 11, BITE
	learnset 15, POISON_FANG
	learnset 17, WING_ATTACK
	learnset 18, BUG_BITE ; Pluck (TM move)
	learnset 19, SING_HYPNOSIS_SPORE ; new move
	learnset 19, ACID ; Air Cutter
	learnset 21, TAUNT
	learnset 23, SWIFT
	learnset 25, SUPER_FANG ; Poison Fang → HGSS tutor move
	learnset 27, MEAN_LOOK_SPIDER_WEB
	learnset 30, IRON_HEAD_HYPER_FANG
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, POISON_JAB
	learnset 35, HAZE
	learnset 37, VENOSHOCK
	learnset 39, TAILWIND ; new move
	learnset 41, AIR_SLASH
	learnset 43, PURSUIT ; Quick Guard → egg move
	learnset 48, NASTY_PLOT
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Golbat
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, CROBAT
	learnset 1, SCREECH
	learnset 1, ABSORB
	learnset 1, CRUNCH ; LGPE move
	learnset 1, ABSORB
	learnset 1, GUST
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 11, BITE
	learnset 15, POISON_FANG
	learnset 17, WING_ATTACK
	learnset 18, BUG_BITE ; Pluck (TM move)
	learnset 19, SING_HYPNOSIS_SPORE ; new move
	learnset 19, ACID ; Air Cutter
	learnset 21, TAUNT
	learnset 23, SWIFT
	learnset 25, SUPER_FANG ; Poison Fang → HGSS tutor move
	learnset 27, MEAN_LOOK_SPIDER_WEB
	learnset 30, IRON_HEAD_HYPER_FANG
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, POISON_JAB
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 40, HAZE
	learnset 43, TAILWIND ; new move
	learnset 46, VENOSHOCK
	learnset 50, AIR_SLASH
	learnset 56, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 57, PURSUIT ; Quick Guard → egg move
	learnset 60, NASTY_PLOT
	learnset 65, BRAVE_BIRD

	evos_attacks Oddish
	evo_data EVOLVE_LEVEL, 21, GLOOM
	learnset 1, ABSORB
	learnset 1, GROWTH_WORK_UP
	learnset 5, LEECH_SEED ; Sweet Scent → event move
	learnset 9, ACID
	learnset 11, RAZOR_LEAF
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, SLEEP_POWDER
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, MEGA_DRAIN
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, CHARM ; Lucky Chant → egg move
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, DRAGON_PULSE_POLLEN_PUFF
	learnset 27, HEALINGLIGHT ; Moonlight → similar move
	learnset 30, TRICK ; Strength Sap (egg move)
	learnset 31, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 33, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 35, TOXIC
	learnset 37, EARTH_POWER
	learnset 39, HYPER_VOICE ; Natural Gift → tutor move
	learnset 41, DARK_PULSE
	learnset 43, MOONBLAST
	learnset 47, GROWTH_WORK_UP ; Grassy Terrain → GSC move
	learnset 51, PETAL_DANCE_AEROBLAST
	learnset 57, OVERHEAT_LEAF_DRACO

	evos_attacks Gloom
	evo_data EVOLVE_ITEM, LEAF_STONE, VILEPLUME
	evo_data EVOLVE_ITEM, SUN_STONE, BELLOSSOM
	learnset 1, ABSORB
	learnset 1, GROWTH_WORK_UP
	learnset 5, LEECH_SEED ; Sweet Scent → event move
	learnset 9, ACID
	learnset 11, RAZOR_LEAF
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, SLEEP_POWDER
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, MEGA_DRAIN
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, CHARM ; Lucky Chant → egg move
	learnset 26, DRAGON_PULSE_POLLEN_PUFF
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, HEALINGLIGHT ; Moonlight → similar move
	learnset 32, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 34, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 34, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 36, TOXIC
	learnset 40, EARTH_POWER
	learnset 44, HYPER_VOICE ; Natural Gift → tutor move
	learnset 48, DARK_PULSE
	learnset 50, MOONBLAST
	learnset 54, GROWTH_WORK_UP ; Grassy Terrain → GSC move
	learnset 59, PETAL_DANCE_AEROBLAST

	evos_attacks Vileplume
	learnset 1, MEGA_DRAIN
	learnset 1, HEAL_BELL ; Aromatherapy
	learnset 1, POISONPOWDER_POISON_GAS
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, OVERHEAT_LEAF_DRACO
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 31, DRAIN_PUNCH
	learnset 33, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 38, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 39, GROWTH_WORK_UP
	learnset 41, EARTH_POWER
	learnset 47, DARK_PULSE
	learnset 51, MOONBLAST ; Petal Blizzard → Gloom move
	learnset 59, PETAL_DANCE_AEROBLAST
	learnset 69, SOLAR_BEAM
	learnset 74, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Paras
	evo_data EVOLVE_LEVEL, 24, PARASECT
	learnset 1, TACKLE_SCRATCH
	learnset 1, BUG_BITE
	learnset 2, SLEEP_POWDER ; LGPE move
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 6, POISONPOWDER_POISON_GAS
	learnset 11, MEGA_DRAIN
	learnset 14, LEECH_SEED
	learnset 17, FELL_STINGER ; Fury Cutter → egg move
	learnset 20, POISON_JAB
	learnset 22, SING_HYPNOSIS_SPORE
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 27, SLASH
	learnset 30, STICKY_WEB ; Mycelium Trap (new move)
	learnset 33, GROWTH_WORK_UP
	learnset 35, SPARK ; Cross Poison
	learnset 38, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 43, NIGHT_SLASH ; Aromatherapy → TM move
	learnset 49, HEALINGLIGHT ; Rage Powder → new move
	learnset 54, X_SCISSOR
	learnset 58, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER

	evos_attacks Parasect
	learnset 1, SPARK ; Cross Poison
	learnset 1, SHADOW_CLAW ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, BUG_BITE
	learnset 2, SLEEP_POWDER ; LGPE move
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 6, POISONPOWDER_POISON_GAS
	learnset 11, MEGA_DRAIN
	learnset 14, LEECH_SEED
	learnset 17, FELL_STINGER ; Fury Cutter → egg move
	learnset 20, POISON_JAB
	learnset 22, SING_HYPNOSIS_SPORE
	learnset 25, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 29, SLASH
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, STICKY_WEB ; Mycelium Trap (new move)
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, SPARK ; Cross Poison
	learnset 37, GROWTH_WORK_UP
	learnset 44, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 51, NIGHT_SLASH ; Aromatherapy → TM move
	learnset 59, HEALINGLIGHT ; Rage Powder → new move
	learnset 66, X_SCISSOR
	learnset 69, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER

	evos_attacks Venonat
	evo_data EVOLVE_LEVEL, 30, VENOMOTH
	learnset 1, TACKLE_SCRATCH
	learnset 1, ABSORB
	learnset 1, DISABLE
	learnset 1, FORESIGHT
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 10, CONFUSION
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 17, PSYBEAM
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 23, BUG_BITE ; Stun Spore → HGSS tutor move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 27, THUNDER_WAVE_GLARE_STUN_SPORE ; Signal Beam → Stun Spore
	learnset 29, SLEEP_POWDER
	learnset 35, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 37, ZEN_HEADBUTT
	learnset 41, POISON_FANG ; Poison Fang → egg move
	learnset 44, BATON_PASS
	learnset 47, PSYCHIC_M

	evos_attacks Venomoth
	learnset 1, BUG_BUZZ
	learnset 1, TACKLE_SCRATCH
	learnset 1, ABSORB
	learnset 1, DISABLE
	learnset 1, FORESIGHT
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 11, CONFUSION
	learnset 13, POISONPOWDER_POISON_GAS
	learnset 17, PSYBEAM
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 23, BUG_BITE ; Stun Spore → HGSS tutor move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 27, THUNDER_WAVE_GLARE_STUN_SPORE ; Signal Beam → Stun Spore
	learnset 29, SLEEP_POWDER
	learnset 31, AIR_SLASH
	learnset 31, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 32, TAUNT ; Powder Dust (new move)
	learnset 33, HEX
	learnset 34, ACID ; Air Cutter
	learnset 35, MINIMIZE ; Defog (new move)
	learnset 37, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 39, DRAINING_KISS ; Storm Front
	learnset 40, BATON_PASS ; Poison Fang → egg move
	learnset 41, ZEN_HEADBUTT
	learnset 42, GIGA_DRAIN_PARABOLIC_CHARGE ; Poison Fang → egg move
	learnset 44, POISON_FANG
	learnset 47, SLUDGE_BOMB ; Poison Fang → egg move
	learnset 50, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 55, PSYCHIC_M
	learnset 59, BUG_BUZZ

	evos_attacks DiglettPlain
	evo_data EVOLVE_LEVEL, 26, DUGTRIO, PLAIN_FORM
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → Mud-Slap
	learnset 1, TACKLE_SCRATCH
	learnset 1, CHARM ; XD move
	learnset 4, GROWL
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, AGILITY_ROCK_POLISH ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Mud Bomb → egg move
	learnset 26, SCALD ; Scorching Sands (TM move)
	learnset 28, EARTH_POWER
	learnset 31, DIG_PHANTOM_FORCE_DIVE
	learnset 35, SLASH
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, EARTHQUAKE
	learnset 43, NIGHT_SLASH ; Fissure → Dugtrio move

	evos_attacks DiglettAlolan
	evo_data EVOLVE_LEVEL, 26, DUGTRIO, ALOLAN_FORM
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → Mud-Slap
	learnset 1, METAL_CLAW
	learnset 1, CHARM ; XD move
	learnset 4, GROWL
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, AGILITY_ROCK_POLISH ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Mud Bomb → egg move
	learnset 26, SCALD ; Scorching Sands (TM move)
	learnset 28, EARTH_POWER
	learnset 31, DIG_PHANTOM_FORCE_DIVE
	learnset 35, IRON_HEAD_HYPER_FANG
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, EARTHQUAKE
	learnset 43, NIGHT_SLASH ; Fissure → Dugtrio move

	evos_attacks DugtrioPlain
	learnset 1, TRI_ATTACK ; Sand Tomb → Tri Attack ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → Mud-Slap
	learnset 1, TACKLE_SCRATCH
	learnset 1, CHARM ; XD move
	learnset 4, GROWL
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, AGILITY_ROCK_POLISH ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Mud Bomb → egg move
	learnset 26, SCALD ; Scorching Sands (TM move)
	learnset 30, EARTH_POWER
	learnset 35, DIG_PHANTOM_FORCE_DIVE
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, SLASH
	learnset 47, EARTHQUAKE
	learnset 53, NIGHT_SLASH ; Fissure → Night Slash

	evos_attacks DugtrioAlolan
	learnset 1, TRI_ATTACK ; Sand Tomb → Tri Attack ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → Mud-Slap
	learnset 1, METAL_CLAW
	learnset 1, CHARM ; XD move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Metal Sound (egg move of its line)
	learnset 4, GROWL
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, AGILITY_ROCK_POLISH ; Mud-Slap → LGPE move
	learnset 14, MAGNITUDE
	learnset 18, BULLDOZE
	learnset 22, SUCKER_PUNCH
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Mud Bomb → egg move
	learnset 26, SCALD ; Scorching Sands (TM move)
	learnset 30, EARTH_POWER
	learnset 35, DIG_PHANTOM_FORCE_DIVE
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, IRON_HEAD_HYPER_FANG
	learnset 47, EARTHQUAKE
	learnset 53, NIGHT_SLASH ; Fissure → Night Slash

	evos_attacks MeowthPlain
	evo_data EVOLVE_LEVEL, 28, PERSIAN, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, MEGA_DRAIN ; Astonish
	learnset 9, FAKE_OUT
	learnset 14, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 25, TAUNT
	learnset 26, FLATTER
	learnset 30, PAY_DAY
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, BODY_SLAM
	learnset 33, SLASH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, SING_HYPNOSIS_SPORE
	learnset 38, NASTY_PLOT
	learnset 41, THIEF ; Assurance → TM move
	learnset 43, FOUL_PLAY
	learnset 46, CHARM ; Captivate → egg move
	learnset 46, CAPTIVATE
	learnset 48, DOUBLE_EDGE
	learnset 49, NIGHT_SLASH

	evos_attacks MeowthAlolan
	evo_data EVOLVE_LEVEL, 28, PERSIAN, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, MEGA_DRAIN ; Astonish
	learnset 9, FAKE_OUT
	learnset 14, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 20, SNARL ; SNARL
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 25, TAUNT
	learnset 26, FLATTER
	learnset 27, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, PAY_DAY
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, TELEPORT ; Parting Shot (egg move)
	learnset 33, SLASH
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, SING_HYPNOSIS_SPORE
	learnset 38, NASTY_PLOT
	learnset 41, THIEF ; Assurance → TM move
	learnset 46, CHARM ; Captivate → egg move
	learnset 46, CAPTIVATE
	learnset 49, NIGHT_SLASH
	learnset 55, DARK_PULSE

	evos_attacks MeowthGalarian
	evo_data EVOLVE_LEVEL, 28, PERRSERKER, PLAIN_FORM
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, FAKE_OUT
	learnset 1, GROWL
	learnset 4, HONE_CLAWS
	learnset 8, TACKLE_SCRATCH
	learnset 12, PAY_DAY
	learnset 16, METAL_CLAW
	learnset 20, PURSUIT ; Taunt → new move
	learnset 20, TAUNT
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, SWAGGER
	learnset 29, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 32, SCREECH
	learnset 34, SING_HYPNOSIS_SPORE
	learnset 36, SLASH
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, CRUNCH ; Metal Sound → TR move
	learnset 40, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 44, THRASH
	learnset 46, CAPTIVATE
	learnset 52, CEASELESS_EDGE_STONE_AXE

	evos_attacks PersianPlain
	learnset 1, BUBBLE_BEAM ; RBY TM move
	learnset 1, PLAY_ROUGH
	learnset 1, SWIFT ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, MEGA_DRAIN ; Astonish
	learnset 9, FAKE_OUT
	learnset 14, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 25, TAUNT
	learnset 26, FLATTER
	learnset 32, POWER_GEM
	learnset 34, BODY_SLAM
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, SLASH
	learnset 40, SING_HYPNOSIS_SPORE
	learnset 44, NASTY_PLOT
	learnset 47, FOUL_PLAY
	learnset 49, THIEF ; Assurance → TM move
	learnset 52, DOUBLE_EDGE
	learnset 56, CHARM ; Captivate → egg move
	learnset 56, CAPTIVATE
	learnset 61, NIGHT_SLASH

	evos_attacks PersianAlolan
	learnset 1, BUBBLE_BEAM ; RBY TM move
	learnset 1, PLAY_ROUGH
	learnset 1, SWIFT ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, BITE
	learnset 9, MEGA_DRAIN ; Astonish
	learnset 9, FAKE_OUT
	learnset 14, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 17, SCREECH
	learnset 20, SNARL ; SNARL
	learnset 22, FEINT_ATTACK
	learnset 25, PURSUIT ; Taunt → egg move
	learnset 25, TAUNT
	learnset 26, FLATTER
	learnset 27, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 32, POWER_GEM
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, TELEPORT ; Parting Shot (egg or TM move of its line)
	learnset 37, SLASH
	learnset 40, SING_HYPNOSIS_SPORE
	learnset 44, NASTY_PLOT
	learnset 49, THIEF ; Assurance → TM move
	learnset 56, CHARM ; Captivate → egg move
	learnset 56, CAPTIVATE
	learnset 61, NIGHT_SLASH
	learnset 65, DARK_PULSE

	evos_attacks Psyduck
	evo_data EVOLVE_LEVEL, 33, GOLDUCK
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER ; Tail Whip → similar move
	learnset 7, WATER_GUN
	learnset 10, CONFUSION
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 16, WATER_PULSE
	learnset 19, DISABLE
	learnset 20, TAUNT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, SCREECH
	learnset 25, ZEN_HEADBUTT
	learnset 28, AQUA_TAIL
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, RAIN_DANCE ; Soak → TM move
	learnset 34, PSYBEAM ; Psych Up → egg move
	learnset 37, AMNESIA
	learnset 40, HYDRO_PUMP_ARMOR_CANNON
	learnset 40, PSYSHOCK
	learnset 42, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, NASTY_PLOT ; Wonder Room → SV TM move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, PSYCHIC_M ; TM move
	learnset 50, SING_HYPNOSIS_SPORE
	learnset 55, PETAL_DANCE_AEROBLAST

	evos_attacks Golduck
	learnset 1, TACKLE_SCRATCH
	learnset 1, CROSS_CHOP
	learnset 1, AQUA_JET
	learnset 4, LEER ; Tail Whip → similar move
	learnset 7, WATER_GUN
	learnset 10, CONFUSION
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 16, WATER_PULSE
	learnset 19, DISABLE
	learnset 20, TAUNT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, SCREECH
	learnset 25, ZEN_HEADBUTT
	learnset 28, AQUA_TAIL
	learnset 31, RAIN_DANCE ; Soak → TM move
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, CROSS_CHOP
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, PSYBEAM ; Psych Up → egg move
	learnset 41, AMNESIA
	learnset 46, HYDRO_PUMP_ARMOR_CANNON
	learnset 46, PSYSHOCK
	learnset 48, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 51, NASTY_PLOT ; Wonder Room → SV TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, PSYCHIC_M ; TM move
	learnset 60, SING_HYPNOSIS_SPORE
	learnset 68, PETAL_DANCE_AEROBLAST

	evos_attacks Mankey
	evo_data EVOLVE_LEVEL, 28, PRIMEAPE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 1, FOCUS_ENERGY
	learnset 5, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 8, KARATE_CHOP
	learnset 10, TAUNT
	learnset 12, PURSUIT
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 19, SWAGGER
	learnset 22, CROSS_CHOP
	learnset 26, REVERSAL ; Assurance → egg move
	learnset 29, FEINT_ATTACK ; Punishment → new move
	learnset 33, THRASH
	learnset 36, CLOSE_COMBAT
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SCREECH
	learnset 43, GUNK_SHOT ; Stomping Tantrum → HGSS tutor move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 47, OUTRAGE

	evos_attacks Primeape
	evo_data EVOLVE_MOVE, OUTRAGE, ANNIHILAPE
	learnset 1, OUTRAGE
	learnset 1, RAGE ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 1, FOCUS_ENERGY
	learnset 5, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 8, KARATE_CHOP
	learnset 10, TAUNT
	learnset 12, PURSUIT
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 19, SWAGGER
	learnset 22, CROSS_CHOP
	learnset 26, REVERSAL ; Assurance → egg move
	learnset 28, FIRE_PUNCH_FIRE_FANG
	learnset 28, ICE_PUNCH_ICE_FANG
	learnset 28, THUNDERPUNCH_THUNDER_FANG
	learnset 30, FEINT_ATTACK ; Punishment → new move
	learnset 35, THRASH
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, CLOSE_COMBAT
	learnset 44, SCREECH
	learnset 48, GUNK_SHOT ; Stomping Tantrum → HGSS tutor move
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, OUTRAGE
	learnset 58, DRAIN_PUNCH

	evos_attacks GrowlithePlain
	evo_data EVOLVE_ITEM, FIRE_STONE, ARCANINE
	learnset 1, LEER
	learnset 1, BITE
	learnset 1, ROAR_SPELLBIND
	learnset 1, DOUBLE_KICK
	learnset 6, EMBER
	learnset 10, SAFEGUARD ; Odor Sleuth → egg move
	learnset 12, BATON_PASS ; Helping Hand → new move
	learnset 15, GROWL ; Noble Roar
	learnset 17, FIRE_SPIN_INFESTATION ; Flame Wheel → egg move
	learnset 19, REVERSAL
	learnset 21, BODY_SLAM ; Fire Fang → egg move
	learnset 24, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 28, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 30, AGILITY_ROCK_POLISH
	learnset 32, THRASH ; Retaliate → egg move
	learnset 34, FLAMETHROWER
	learnset 37, PSYCHO_CUT ; Psychic Fangs
	learnset 39, CRUNCH
	learnset 41, SUNNY_DAY ; Heat Wave → TM move
	learnset 43, OUTRAGE
	learnset 45, PLAY_ROUGH ; Flare Blitz → LGPE move
	learnset 49, FLARE_BLITZ_WAVE_CRASH

	evos_attacks ArcaninePlain
	learnset 1, DRAGON_DANCE ; new move
	learnset 1, CLOSE_COMBAT
	learnset 1, GROWL ; Noble Roar
	learnset 1, BITE
	learnset 1, ROAR_SPELLBIND
	learnset 1, FLAME_CHARGE_ESPER_WING
	learnset 1, EXTREMESPEED ; evolution move
	learnset 24, FIRE_SPIN_INFESTATION
	learnset 33, BODY_SLAM
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 40, FLAMETHROWER
	learnset 45, PSYCHO_CUT ; Psychic Fangs
	learnset 50, SUNNY_DAY
	learnset 60, FLARE_BLITZ_WAVE_CRASH
	learnset 70, GIGA_IMPACT

	evos_attacks GrowlitheHisuian
	evo_data EVOLVE_ITEM, FIRE_STONE, ARCANINE, HISUIAN_FORM
	learnset 1, LEER
	learnset 1, BITE
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, ROAR_SPELLBIND
	learnset 6, EMBER
	learnset 10, SAFEGUARD ; Odor Sleuth → egg move
	learnset 12, BATON_PASS ; Helping Hand → new move
	learnset 15, GROWL ; Noble Roar
	learnset 17, FIRE_SPIN_INFESTATION ; Flame Wheel → egg move
	learnset 19, REVERSAL
	learnset 21, ROCK_BLAST ; Fire Fang → new move
	learnset 23, BODY_SLAM
	learnset 24, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 28, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 30, AGILITY_ROCK_POLISH
	learnset 32, ROCK_SLIDE
	learnset 34, FLAMETHROWER
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 37, PSYCHO_CUT ; Psychic Fangs
	learnset 39, CRUNCH
	learnset 41, POWER_GEM ; Heat Wave → new move
	learnset 43, OUTRAGE
	learnset 45, PLAY_ROUGH ; Flare Blitz → LGPE move
	learnset 49, FLARE_BLITZ_WAVE_CRASH

	evos_attacks ArcanineHisuian
	learnset 1, BULK_UP ; new move
	learnset 1, GROWL ; Noble Roar
	learnset 1, CLOSE_COMBAT
	learnset 1, BITE
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, ROAR_SPELLBIND
	learnset 1, FLAME_CHARGE_ESPER_WING
	learnset 1, BODY_SLAM
	learnset 1, EXTREMESPEED ; evolution move
	learnset 24, FIRE_SPIN_INFESTATION
	learnset 33, ROCK_SLIDE
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 40, FLAMETHROWER
	learnset 45, PSYCHO_CUT ; Psychic Fangs
	learnset 50, POWER_GEM
	learnset 60, FLARE_BLITZ_WAVE_CRASH
	learnset 70, GIGA_IMPACT

	evos_attacks Poliwag
	evo_data EVOLVE_LEVEL, 25, POLIWHIRL
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; event move
	learnset 1, WATER_GUN ; Water Sport → Water Gun
	learnset 5, SING_HYPNOSIS_SPORE ; Water Gun → Hypnosis
	learnset 6, TACKLE_SCRATCH ; Pound
	learnset 8, DOUBLE_SLAP_PIN_MISSILE ; Hypnosis → Double Slap
	learnset 11, AQUA_JET ; Bubble → new move
	learnset 15, MUD_SLAP_TWIN_BEAM ; Double Slap → TM move
	learnset 18, RAIN_DANCE
	learnset 21, BODY_SLAM
	learnset 25, BUBBLE_BEAM
	learnset 28, LOW_KICK ; Mud Shot → LGPE move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, BELLY_DRUM
	learnset 35, GROWTH_WORK_UP ; Wake-Up Slap → event move
	learnset 38, HYDRO_PUMP_ARMOR_CANNON
	learnset 41, EARTH_POWER ; Mud Bomb → similar move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Poliwhirl
	evo_data EVOLVE_TRADE, KINGS_ROCK, POLITOED
	evo_data EVOLVE_ITEM, WATER_STONE, POLIWRATH
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; event move
	learnset 1, WATER_GUN ; Water Sport → Water Gun
	learnset 5, SING_HYPNOSIS_SPORE ; Water Gun → Hypnosis
	learnset 8, DOUBLE_SLAP_PIN_MISSILE ; Hypnosis → Double Slap
	learnset 11, AQUA_JET ; Bubble → new move
	learnset 15, MUD_SLAP_TWIN_BEAM ; Double Slap → TM move
	learnset 18, RAIN_DANCE
	learnset 21, BODY_SLAM
	learnset 25, METRO_TRANSFORM
	learnset 27, BUBBLE_BEAM
	learnset 32, LOW_KICK ; Mud Shot → LGPE move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, BELLY_DRUM
	learnset 43, GROWTH_WORK_UP ; Wake-Up Slap → event move
	learnset 48, HYDRO_PUMP_ARMOR_CANNON
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, EARTH_POWER ; Mud Bomb → similar move

	evos_attacks Poliwrath
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, BUBBLE_BEAM
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, DOUBLE_SLAP_PIN_MISSILE
	learnset 1, CLOSE_COMBAT ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, TAUNT
	learnset 23, ICE_PUNCH_ICE_FANG
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 32, DYNAMICPUNCH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 39, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 43, EARTH_POWER ; Mind Reader → Poliwhirl move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, CROSS_CHOP ; Circle Throw → similar
	learnset 58, FLARE_BLITZ_WAVE_CRASH ; Wave Crash
	learnset 64, DRAIN_PUNCH

	evos_attacks Abra
	evo_data EVOLVE_LEVEL, 16, KADABRA
	learnset 1, TELEPORT
	learnset 10, HIDDEN_POWER
	learnset 30, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 30, PSYSHOCK
	learnset 35, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 40, AMNESIA ; Spell Ward; new move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Kadabra
	evo_data EVOLVE_TRADE, LINKING_CORD, ALAKAZAM
	learnset 1, TELEPORT
	learnset 1, FORESIGHT ; evolution move
	learnset 10, HIDDEN_POWER
	learnset 16, CONFUSION
	learnset 18, DISABLE
	learnset 20, PSYCHO_CUT
	learnset 21, PSYBEAM
	learnset 23, SEISMIC_TOSS_NIGHT_SHADE ; Miracle Eye → LGPE move
	learnset 26, REFLECT
	learnset 28, LIGHT_SCREEN ; Psycho Cut → egg move
	learnset 30, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 30, PSYSHOCK
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Telekinesis → egg move
	learnset 35, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 36, BATON_PASS ; Ally Switch → new move
	learnset 38, PSYCHIC_M
	learnset 40, AMNESIA ; Spell Ward; new move
	learnset 41, CALM_MIND
	learnset 43, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Role Play → new move
	learnset 46, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Alakazam
	learnset 1, TRI_ATTACK ; RBY TM move
	learnset 1, TELEPORT
	learnset 1, FORESIGHT ; evolution move
	learnset 15, HIDDEN_POWER
	learnset 16, CONFUSION
	learnset 18, DISABLE
	learnset 20, PSYCHO_CUT
	learnset 21, PSYBEAM
	learnset 23, SEISMIC_TOSS_NIGHT_SHADE ; Miracle Eye → LGPE move
	learnset 26, REFLECT
	learnset 28, LIGHT_SCREEN ; Psycho Cut → egg move
	learnset 30, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 30, PSYSHOCK
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Telekinesis → egg move
	learnset 35, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 36, BATON_PASS ; Ally Switch → new move
	learnset 38, PSYCHIC_M
	learnset 40, AMNESIA ; Spell Ward; new move
	learnset 41, CALM_MIND
	learnset 43, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Role Play → new move
	learnset 46, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 52, AURA_SPHERE
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Machop
	evo_data EVOLVE_LEVEL, 28, MACHOKE
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 3, FOCUS_ENERGY
	learnset 7, KARATE_CHOP
	learnset 9, FORESIGHT
	learnset 13, RAGE ; Low Sweep → RBY TM move
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, ROCK_THROW_VINE_WHIP
	learnset 19, REVERSAL ; Revenge → Sw/Sh move
	learnset 21, KNOCK_OFF
	learnset 25, SHADOW_SNEAK_MACH_PUNCH ; Vital Throw → egg move
	learnset 27, ICE_SHARD_BULLET_PUNCH ; Wake-Up Slap → egg move
	learnset 28, ROCK_SLIDE
	learnset 29, TELEPORT ; Coaching (TM move)
	learnset 31, THRASH ; Dual Chop → event move
	learnset 33, CLOSE_COMBAT ; Submission → new move
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, BULK_UP
	learnset 39, CROSS_CHOP
	learnset 43, SCARY_FACE_STRING_SHOT
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, DYNAMICPUNCH
	learnset 50, STONE_EDGE

	evos_attacks Machoke
	evo_data EVOLVE_TRADE, LINKING_CORD, MACHAMP
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 3, FOCUS_ENERGY
	learnset 7, KARATE_CHOP
	learnset 9, FORESIGHT
	learnset 13, RAGE ; Low Sweep → RBY TM move
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, ROCK_THROW_VINE_WHIP
	learnset 19, REVERSAL ; Revenge → Sw/Sh move
	learnset 21, KNOCK_OFF
	learnset 25, SHADOW_SNEAK_MACH_PUNCH ; Vital Throw → egg move
	learnset 27, ICE_SHARD_BULLET_PUNCH ; Wake-Up Slap → egg move
	learnset 28, ROCK_SLIDE
	learnset 30, TELEPORT ; Coaching (TM move)
	learnset 33, THRASH ; Dual Chop → event move
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, CLOSE_COMBAT ; Submission → new move
	learnset 43, BULK_UP
	learnset 47, CROSS_CHOP
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, SCARY_FACE_STRING_SHOT
	learnset 57, DYNAMICPUNCH
	learnset 61, STONE_EDGE

	evos_attacks Machamp
	learnset 1, STRENGTH ; evolution move
	learnset 1, ROCK_BLAST ; Sw/Sh move
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 3, FOCUS_ENERGY
	learnset 7, KARATE_CHOP
	learnset 9, FORESIGHT
	learnset 13, RAGE ; Low Sweep → RBY TM move
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, ROCK_THROW_VINE_WHIP
	learnset 19, REVERSAL ; Revenge → Sw/Sh TM move
	learnset 21, KNOCK_OFF
	learnset 25, SHADOW_SNEAK_MACH_PUNCH ; Vital Throw → egg move
	learnset 27, ICE_SHARD_BULLET_PUNCH ; Wake-Up Slap → egg move
	learnset 28, ROCK_SLIDE
	learnset 30, TELEPORT ; Coaching (TM move)
	learnset 33, THRASH ; Dual Chop → event move
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, CLOSE_COMBAT ; Submission → new move
	learnset 40, SPARK ; Cross Poison
	learnset 43, BULK_UP
	learnset 47, CROSS_CHOP
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, SCARY_FACE_STRING_SHOT
	learnset 57, DYNAMICPUNCH
	learnset 61, STONE_EDGE

	evos_attacks Bellsprout
	evo_data EVOLVE_LEVEL, 21, WEEPINBELL
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, GROWTH_WORK_UP
	learnset 6, WRAP
	learnset 9, FIRE_SPIN_INFESTATION ; new move
	learnset 11, KNOCK_OFF
	learnset 13, SLEEP_POWDER
	learnset 15, POISONPOWDER_POISON_GAS
	learnset 17, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 19, RAZOR_LEAF
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, ACID
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 27, MEGA_DRAIN
	learnset 29, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Scent → event move
	learnset 30, TRICK ; Strength Sap (egg move)
	learnset 33, EXTRASENSORY ; Steel Eater
	learnset 35, HEALINGLIGHT ; Gastro Acid → new move
	learnset 39, POWER_WHIP_WOOD_HAMMER
	learnset 41, POISON_JAB
	learnset 47, SUCKER_PUNCH ; Slam → HGSS tutor move
	learnset 48, OVERHEAT_LEAF_DRACO
	learnset 50, SWORDS_DANCE ; Wring Out → egg move

	evos_attacks Weepinbell
	evo_data EVOLVE_ITEM, LEAF_STONE, VICTREEBEL
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, GROWTH_WORK_UP
	learnset 6, WRAP
	learnset 9, FIRE_SPIN_INFESTATION ; new move
	learnset 11, KNOCK_OFF
	learnset 13, SLEEP_POWDER
	learnset 15, POISONPOWDER_POISON_GAS
	learnset 17, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 19, RAZOR_LEAF
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ACID
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, MEGA_DRAIN
	learnset 30, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Scent → event move
	learnset 34, HEALINGLIGHT ; Gastro Acid → new move
	learnset 34, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 40, POWER_WHIP_WOOD_HAMMER
	learnset 44, POISON_JAB
	learnset 48, OVERHEAT_LEAF_DRACO
	learnset 50, SUCKER_PUNCH ; Slam → HGSS tutor move
	learnset 55, SWORDS_DANCE ; Wring Out → egg move

	evos_attacks Victreebel
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, ENERGY_BALL
	learnset 1, SLEEP_POWDER
	learnset 1, HEALINGLIGHT ; Sweet Scent → new move
	learnset 1, RAZOR_LEAF
	learnset 1, CRUNCH
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, SUCKER_PUNCH ; Leaf Storm → prior move
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 38, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 39, POWER_WHIP_WOOD_HAMMER
	learnset 44, SWORDS_DANCE ; Leaf Blade → prior move
	learnset 44, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 48, OVERHEAT_LEAF_DRACO
	learnset 55, POISON_JAB


	evos_attacks Tentacool
	evo_data EVOLVE_LEVEL, 30, TENTACRUEL
	learnset 1, POISON_STING
	learnset 4, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, WATER_GUN ; Constrict → new move
	learnset 10, ACID
	learnset 13, TOXIC_SPIKES
	learnset 16, WATER_PULSE
	learnset 19, WRAP
	learnset 22, FIRE_SPIN_INFESTATION ; new move
	learnset 25, BUBBLE_BEAM
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, POISON_JAB
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 34, VENOSHOCK ; Brine → tutor move
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 37, SCREECH
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, DRAINING_KISS ; Storm Front
	learnset 40, HEX
	learnset 43, SLUDGE_BOMB ; Sludge Wave → TM move
	learnset 46, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Tentacruel
	learnset 1, POWER_WHIP_WOOD_HAMMER ; evolution move
	learnset 1, POISON_STING
	learnset 4, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, WATER_GUN ; Constrict → new move
	learnset 10, ACID
	learnset 13, TOXIC_SPIKES
	learnset 16, WATER_PULSE
	learnset 19, WRAP
	learnset 22, FIRE_SPIN_INFESTATION ; new move
	learnset 25, BUBBLE_BEAM
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 31, SPARK ; Cross Poison
	learnset 32, POISON_JAB
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, VENOSHOCK ; Brine → tutor move
	learnset 36, DIG_PHANTOM_FORCE_DIVE
	learnset 37, EXTRASENSORY ; Steel Eater
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SCREECH
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 44, HEX
	learnset 48, SLUDGE_BOMB ; Sludge Wave → TM move
	learnset 52, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks TentacoolPaldean
	evo_data EVOLVE_LEVEL, 30, TENTACRUEL, PALDEAN_FORM
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, WRAP
	learnset 4, ABSORB
	learnset 8, POISONPOWDER_POISON_GAS
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 12, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 15, TACKLE_SCRATCH
	learnset 16, MEGA_DRAIN
	learnset 20, SCREECH
	learnset 24, BULLDOZE ; Mud Shot → similar move
	learnset 28, HEX
	learnset 30, STICKY_WEB ; Mycelium Trap (new move)
	learnset 32, SEED_BOMB
	learnset 36, SING_HYPNOSIS_SPORE
	learnset 40, GROWTH_WORK_UP
	learnset 44, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 48, EARTH_POWER
	learnset 52, POWER_WHIP_WOOD_HAMMER

	evos_attacks TentacruelPaldean
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, WRAP
	learnset 4, ABSORB
	learnset 8, POISONPOWDER_POISON_GAS
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 12, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 15, TACKLE_SCRATCH
	learnset 16, MEGA_DRAIN
	learnset 20, SCREECH
	learnset 24, BULLDOZE ; Mud Shot → similar move
	learnset 28, HEX
	learnset 31, STICKY_WEB ; Mycelium Trap (new move)
	learnset 34, SEED_BOMB
	learnset 40, SING_HYPNOSIS_SPORE
	learnset 44, GROWTH_WORK_UP
	learnset 48, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 54, EARTH_POWER
	learnset 58, POWER_WHIP_WOOD_HAMMER

	evos_attacks GeodudePlain
	evo_data EVOLVE_LEVEL, 25, GRAVELER, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM ; Mud Sport → TM move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, MAGNITUDE
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 22, BULLDOZE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, SANDSTORM ; Stealth Rock → TM move
	learnset 30, ROCK_SLIDE ; Rock Blast → TM move
	learnset 34, EARTHQUAKE
	learnset 36, EXPLOSION
	learnset 40, DOUBLE_EDGE
	learnset 42, STONE_EDGE
	learnset 44, CROSS_CHOP
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks GravelerPlain
	evo_data EVOLVE_TRADE, LINKING_CORD, GOLEM, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM ; Mud Sport → TM move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, MAGNITUDE
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 22, BULLDOZE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, EARTHQUAKE
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 44, EXPLOSION
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, DOUBLE_EDGE
	learnset 54, STONE_EDGE
	learnset 56, CROSS_CHOP

	evos_attacks GolemPlain
	learnset 1, ICE_PUNCH_ICE_FANG
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 1, THUNDERPUNCH_THUNDER_FANG
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM ; Mud Sport → TM move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, MAGNITUDE
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 22, BULLDOZE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, EARTHQUAKE
	learnset 44, EXPLOSION
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 50, DOUBLE_EDGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 54, STONE_EDGE
	learnset 57, CROSS_CHOP
	learnset 60, GYRO_BALL ; Heavy Slam → similar move

	evos_attacks GeodudeAlolan
	evo_data EVOLVE_LEVEL, 25, GRAVELER, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 22, THUNDERPUNCH_THUNDER_FANG
	learnset 22, SHOCKWAVE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, SANDSTORM ; Stealth Rock → TM move
	learnset 30, ROCK_SLIDE ; Rock Blast → TM move
	learnset 32, DREAM_EATER ; Crystal Bolt
	learnset 34, WILD_CHARGE ; Discharge → new move
	learnset 36, EXPLOSION
	learnset 38, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 40, DOUBLE_EDGE
	learnset 42, STONE_EDGE
	learnset 44, CROSS_CHOP
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks GravelerAlolan
	evo_data EVOLVE_TRADE, LINKING_CORD, GOLEM, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 22, THUNDERPUNCH_THUNDER_FANG
	learnset 22, SHOCKWAVE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 32, DREAM_EATER ; Crystal Bolt
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, WILD_CHARGE ; Discharge → new move
	learnset 44, EXPLOSION
	learnset 46, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, DOUBLE_EDGE
	learnset 54, STONE_EDGE
	learnset 56, CROSS_CHOP

	evos_attacks GolemAlolan
	learnset 1, ICE_PUNCH_ICE_FANG
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 1, THUNDERPUNCH_THUNDER_FANG	
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, THUNDERSHOCK ; Charge → new move
	learnset 6, RAPID_SPIN ; Rock Polish → event move
	learnset 7, AGILITY_ROCK_POLISH ; Mud Sport → TM move
	learnset 10, ROLLOUT
	learnset 12, SPARK
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, ROCK_THROW_VINE_WHIP
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 22, THUNDERPUNCH_THUNDER_FANG
	learnset 22, SHOCKWAVE
	learnset 24, ROCK_BLAST ; Self-Destruct → Rock Blast
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SANDSTORM ; Stealth Rock → TM move
	learnset 32, DREAM_EATER ; Crystal Bolt
	learnset 34, ROCK_SLIDE ; Rock Blast → TM move
	learnset 40, WILD_CHARGE ; Discharge → new move
	learnset 44, EXPLOSION
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 47, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 50, DOUBLE_EDGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 54, STONE_EDGE
	learnset 56, CROSS_CHOP
	learnset 60, GYRO_BALL ; Heavy Slam → similar move

	evos_attacks PonytaPlain
	evo_data EVOLVE_LEVEL, 40, RAPIDASH, PLAIN_FORM
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, DOUBLE_KICK
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, EMBER
	learnset 13, STOMP_DIRE_CLAW ; Flame Wheel → Stomp
	learnset 17, FLAME_CHARGE_ESPER_WING ; Stomp → Flame Charge
	learnset 21, LOW_KICK ; Flame Charge → event move
	learnset 25, FIRE_SPIN_INFESTATION
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, BODY_SLAM
	learnset 30, TELEPORT ; Fairy Dust (new move)
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, BITE ; Inferno → egg move
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, AGILITY_ROCK_POLISH
	learnset 39, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 41, FIRE_BLAST
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 49, FLARE_BLITZ_WAVE_CRASH
	learnset 54, HI_JUMP_KICK
	learnset 59, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks PonytaGalarian
	evo_data EVOLVE_LEVEL, 40, RAPIDASH, GALARIAN_FORM
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, DOUBLE_KICK
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, CONFUSION
	learnset 13, DISARM_VOICE ; Fairy Wind → similar move
	learnset 17, STOMP_DIRE_CLAW
	learnset 21, HEALINGLIGHT ; Heal Pulse → similar move
	learnset 25, PSYBEAM
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, BODY_SLAM
	learnset 30, TELEPORT ; Fairy Dust (new move)
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, DAZZLINGLEAM
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, AGILITY_ROCK_POLISH
	learnset 41, PSYCHIC_M
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 49, MOONBLAST ; Healing Wish → new move
	learnset 54, HI_JUMP_KICK

	evos_attacks RapidashPlain
	learnset 1, PLAY_ROUGH ; evolution move
	learnset 1, POISON_JAB
	learnset 1, POWER_WHIP_WOOD_HAMMER
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, DOUBLE_KICK
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, EMBER
	learnset 13, STOMP_DIRE_CLAW ; Flame Wheel → Stomp
	learnset 17, FLAME_CHARGE_ESPER_WING ; Stomp → Flame Charge
	learnset 21, LOW_KICK ; Flame Charge → event move
	learnset 25, FIRE_SPIN_INFESTATION
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, BODY_SLAM
	learnset 30, TELEPORT ; Fairy Dust (new move)
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, BITE ; Inferno → egg move
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, AGILITY_ROCK_POLISH
	learnset 39, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 40, DRILL_RUN
	learnset 41, FIRE_BLAST
	learnset 42, SCALD ; Scorching Sands (TM move)
	learnset 43, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 48, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 49, FLARE_BLITZ_WAVE_CRASH
	learnset 54, HI_JUMP_KICK
	learnset 58, PLAY_ROUGH
	learnset 63, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks RapidashGalarian
	learnset 1, PLAY_ROUGH ; evolution move
	learnset 1, POWER_WHIP_WOOD_HAMMER
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, DOUBLE_KICK
	learnset 1, PSYCHO_CUT
	learnset 4, LEER ; Tail Whip → similar move
	learnset 9, CONFUSION
	learnset 13, DISARM_VOICE ; Fairy Wind → similar move
	learnset 17, STOMP_DIRE_CLAW
	learnset 21, HEALINGLIGHT ; Heal Pulse → similar move
	learnset 25, PSYBEAM
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, BODY_SLAM
	learnset 30, TELEPORT ; Fairy Dust (new move)
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, DAZZLINGLEAM
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, AGILITY_ROCK_POLISH
	learnset 40, DRILL_RUN
	learnset 41, PSYCHIC_M
	learnset 43, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, EXTREMESPEED ; Bounce → new move
	learnset 49, MOONBLAST ; Healing Wish → new move
	learnset 54, HI_JUMP_KICK

	evos_attacks SlowpokePlain
	evo_data EVOLVE_TRADE, KINGS_ROCK, SLOWKING, PLAIN_FORM
	evo_data EVOLVE_LEVEL, 37, SLOWBRO, PLAIN_FORM
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, WATER_GUN
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, ZEN_HEADBUTT
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 40, PSYSHOCK
	learnset 41, AMNESIA
	learnset 45, PSYCHIC_M
	learnset 49, RAIN_DANCE
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks SlowpokeGalarian
	evo_data EVOLVE_TRADE, KINGS_ROCK, SLOWKING, GALARIAN_FORM
	evo_data EVOLVE_LEVEL, 37, SLOWBRO, GALARIAN_FORM
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, ZEN_HEADBUTT
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 40, PSYSHOCK
	learnset 41, AMNESIA
	learnset 45, PSYCHIC_M
	learnset 49, RAIN_DANCE
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks SlowbroPlain
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move ; evolution move
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, WATER_GUN
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 40, PSYSHOCK
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, AMNESIA
	learnset 49, PSYCHIC_M
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, RAIN_DANCE
	learnset 62, BELLY_DRUM ; Psych Up → egg move
	learnset 68, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks SlowbroGalarian
	learnset 1, STRANGE_STEAM ; Shell Side Arm ; evolution move
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, SAFEGUARD ; Slack Off → egg move
	learnset 40, PSYSHOCK
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, AMNESIA
	learnset 49, PSYCHIC_M
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, RAIN_DANCE
	learnset 62, BELLY_DRUM ; Psych Up → egg move
	learnset 68, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks Magnemite
	evo_data EVOLVE_LEVEL, 30, MAGNETON
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, TACKLE_SCRATCH
	learnset 5, THUNDERSHOCK
	learnset 7, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 11, QUICK_ATTACK ; Magnet Bomb → TCG move
	learnset 13, LIGHT_SCREEN
	learnset 15, DRAGON_RAGE ; Sonic Boom
	learnset 17, DOUBLE_TEAM
	learnset 19, SPARK
	learnset 21, SWIFT ; Mirror Shot → TM move
	learnset 23, OCTAZOOKA_MIRROR_SHOT ; Mirror Shot → TM move
	learnset 24, SHOCKWAVE
	learnset 25, SCREECH ; Metal Sound → Screech
	learnset 26, MYSTIC_FIRE ; Electroweb
	learnset 27, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 28, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 29, THUNDERBOLT ; Electro Ball → TM move
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 31, FLASH_CANNON
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, EXPLOSION ; Screech → TM move
	learnset 37, HIDDEN_POWER ; Discharge → TM move
	learnset 39, TAILWIND ; Magnet Rise
	learnset 41, AGILITY_ROCK_POLISH ; Lock-On → event move
	learnset 43, GYRO_BALL ; Magnet Rise → Gyro Ball
	learnset 47, THUNDER ; Gyro Ball → TM move
	learnset 49, ZAP_CANNON_LIGHT_OF_RUIN
	learnset 52, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear

	evos_attacks Magneton
	evo_data EVOLVE_ITEM, THUNDERSTONE, MAGNEZONE
	evo_data EVOLVE_LOCATION, MAGNET_TUNNEL, MAGNEZONE
	evo_data EVOLVE_LOCATION, DIM_CAVE, MAGNEZONE
	learnset 1, TRI_ATTACK ; evolution move
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, TACKLE_SCRATCH
	learnset 5, THUNDERSHOCK
	learnset 7, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 11, QUICK_ATTACK ; Magnet Bomb → TCG move
	learnset 13, LIGHT_SCREEN
	learnset 15, DRAGON_RAGE ; Sonic Boom
	learnset 17, DOUBLE_TEAM
	learnset 19, SPARK
	learnset 21, SWIFT ; Mirror Shot → TM move
	learnset 23, OCTAZOOKA_MIRROR_SHOT ; Mirror Shot → TM move
	learnset 24, SHOCKWAVE
	learnset 25, SCREECH ; Metal Sound → Screech
	learnset 26, MYSTIC_FIRE ; Electroweb
	learnset 27, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 29, THUNDERBOLT ; Electro Ball → TM move
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 33, FLASH_CANNON
	learnset 36, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 39, EXPLOSION ; Screech → TM move
	learnset 43, HIDDEN_POWER ; Discharge → TM move
	learnset 46, TAILWIND ; Magnet Rise
	learnset 49, AGILITY_ROCK_POLISH ; Lock-On → event move
	learnset 53, GYRO_BALL ; Magnet Rise → Gyro Ball
	learnset 56, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 59, THUNDER ; Gyro Ball → TM move
	learnset 63, ZAP_CANNON_LIGHT_OF_RUIN

	evos_attacks FarfetchDPlain
	learnset 1, POISON_JAB
	learnset 1, BATON_PASS ; Brave Bird → event move
	learnset 1, PECK
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 1, LEER
	learnset 7, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 9, AERIAL_ACE
	learnset 13, KNOCK_OFF
	learnset 15, RAZOR_LEAF ; LGPE move
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, SLASH
	learnset 21, KARATE_CHOP ; new move
	learnset 21, ACID ; Air Cutter
	learnset 23, CHARM ; Feather Dance
	learnset 25, SWORDS_DANCE
	learnset 27, DRAINING_KISS ; Storm Front
	learnset 30, FAKE_OUT ; First Impression (egg move)
	learnset 31, AGILITY_ROCK_POLISH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, NIGHT_SLASH
	learnset 35, TAILWIND ; new move
	learnset 37, ACROBATICS
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 43, HI_JUMP_KICK ; Feint → new move
	learnset 45, STEEL_WING_PSYSHIELD_BASH
	learnset 47, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 49, AIR_SLASH
	learnset 51, CEASELESS_EDGE_STONE_AXE
	learnset 55, BRAVE_BIRD
	learnset 56, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 70, SUPER_FANG ; Solar Blade (TM move)
	learnset 88, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Meteor Assault

	evos_attacks FarfetchDGalarian
	evo_data EVOLVE_CRIT, TR_ANYTIME, SIRFETCH_D, PLAIN_FORM
	learnset 1, PECK
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 5, LEER
	learnset 10, QUICK_ATTACK ; Fury Cutter → egg move
if DEF(FAITHFUL)
	learnset 15, ROCK_SMASH
else
	learnset 15, REVERSAL ; Rock Smash → TM move
endc
	learnset 20, FEINT_ATTACK ; Brutal Swing → similar move
	learnset 21, ACID ; Air Cutter
	learnset 23, CHARM ; Feather Dance
	learnset 25, PROTECT ; Detect → similar move
	learnset 30, KNOCK_OFF
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, STEEL_WING_PSYSHIELD_BASH ; Defog → TM move
	learnset 35, MINIMIZE ; Defog (new move)
	learnset 37, TAILWIND ; new move
if DEF(FAITHFUL)
	learnset 40, NIGHT_SLASH ; Brick Break → egg move
else
	learnset 40, ROCK_SMASH ; Brick Break
endc
	learnset 45, SWORDS_DANCE
	learnset 47, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 50, BODY_SLAM ; Slam → TR move
	learnset 55, POISON_JAB ; Leaf Blade → TR move
	learnset 55, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 60, CLOSE_COMBAT ; Final Gambit → TR move
	learnset 62, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; No Retreat
	learnset 65, BRAVE_BIRD
	learnset 70, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Doduo
	evo_data EVOLVE_LEVEL, 31, DODRIO
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 8, RAGE
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 14, BUG_BITE ; Pluck
	learnset 15, PURSUIT
	learnset 19, BATON_PASS ; Pluck → XD move
	learnset 22, DOUBLE_KICK ; Double Hit → new move
	learnset 23, CHARM ; Feather Dance
	learnset 25, ACID ; Air Cutter
	learnset 26, AGILITY_ROCK_POLISH
	learnset 28, TAILWIND ; new move
	learnset 29, DOUBLE_TEAM ; Uproar → TM move
	learnset 31, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 33, TRI_ATTACK ; Acupressure → Crystal move
	learnset 36, SWORDS_DANCE
	learnset 40, HI_JUMP_KICK ; Jump Kick → similar move
	learnset 43, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 43, DRILL_RUN
	learnset 47, REVERSAL ; Endeavor → new move
	learnset 50, THRASH

	evos_attacks Dodrio
	learnset 1, TRI_ATTACK ; evolution move
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 8, RAGE
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 14, BUG_BITE ; Pluck
	learnset 15, PURSUIT
	learnset 19, BATON_PASS ; Pluck → XD move
	learnset 22, DOUBLE_KICK ; Double Hit → new move
	learnset 23, CHARM ; Feather Dance
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, ACID ; Air Cutter
	learnset 26, AGILITY_ROCK_POLISH
	learnset 28, TAILWIND ; new move
	learnset 29, DOUBLE_TEAM ; Uproar → TM move
	learnset 31, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 34, BULLDOZE ; Acupressure → TM move
	learnset 38, SWORDS_DANCE
	learnset 43, HI_JUMP_KICK ; Jump Kick → similar move
	learnset 47, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 47, DRILL_RUN
	learnset 52, REVERSAL ; Endeavor → new move
	learnset 56, THRASH
	learnset 62, OUTRAGE

	evos_attacks Seel
	evo_data EVOLVE_LEVEL, 34, DEWGONG
	learnset 1, HEADBUTT
	learnset 3, GROWL
	learnset 5, EMBER ; Powder Snow (non-canon)
	learnset 7, WATER_GUN ; Water Sport → RBY TM move
	learnset 11, ICY_WIND
	learnset 13, ENCORE
	learnset 17, ICE_SHARD_BULLET_PUNCH
	learnset 21, REST
	learnset 23, SLEEP_TALK ; Aqua Ring → TM move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 27, AURORA_BEAM
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, AQUA_JET
	learnset 33, BUBBLE_BEAM ; Brine → RBY TM move
	learnset 37, BODY_SLAM
	learnset 39, DIG_PHANTOM_FORCE_DIVE
	learnset 41, PERISH_SONG ; Dive →  new move
	learnset 43, AQUA_TAIL
	learnset 47, ICE_BEAM
	learnset 51, SAFEGUARD
	learnset 53, HAIL

	evos_attacks Dewgong
	learnset 1, ICICLE_SPEAR ; Sheer Cold → egg move ; evolution move
	learnset 1, HEADBUTT
	learnset 3, GROWL
	learnset 5, EMBER ; Powder Snow (non-canon)
	learnset 7, WATER_GUN ; Signal Beam → RBY TM move
	learnset 11, ICY_WIND
	learnset 13, ENCORE
	learnset 17, ICE_SHARD_BULLET_PUNCH
	learnset 21, REST
	learnset 23, SLEEP_TALK ; Aqua Ring → TM move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 27, AURORA_BEAM
	learnset 31, AQUA_JET
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, BUBBLE_BEAM ; Brine → RBY TM move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 39, BODY_SLAM
	learnset 41, DIG_PHANTOM_FORCE_DIVE
	learnset 45, PERISH_SONG ; Dive → new move
	learnset 49, AQUA_TAIL
	learnset 55, ICE_BEAM
	learnset 61, SAFEGUARD
	learnset 65, HAIL
	learnset 69, POWER_WHIP_WOOD_HAMMER ; LGPE move

	evos_attacks GrimerPlain
	evo_data EVOLVE_LEVEL, 38, MUK, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 1, ACID ; new move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 7, MUD_SLAP_TWIN_BEAM
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Sludge → tutor move
	learnset 18, HAZE ; Mud Bomb → egg move
	learnset 20, POISON_FANG
	learnset 23, MINIMIZE
	learnset 24, TAUNT
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, SLUDGE_BOMB
	learnset 32, SCARY_FACE_STRING_SHOT ; Sludge Wave → egg move
	learnset 35, EXTRASENSORY ; Steel Eater
	learnset 37, SCREECH
	learnset 40, GUNK_SHOT
	learnset 43, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 46, TOXIC_SPIKES ; Belch → SV TM move

	evos_attacks GrimerAlolan
	evo_data EVOLVE_LEVEL, 38, MUK, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 1, ACID ; new move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 7, BITE
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Acid Spray → tutor move
	learnset 18, HAZE ; Poison Fang → egg move
	learnset 20, POISON_FANG
	learnset 23, MINIMIZE
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, KNOCK_OFF
	learnset 30, TAUNT
	learnset 32, CRUNCH
	learnset 35, EXTRASENSORY ; Steel Eater
	learnset 37, SCREECH
	learnset 40, GUNK_SHOT
	learnset 43, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 46, TOXIC_SPIKES ; Belch → SV TM move

	evos_attacks MukPlain
	learnset 1, MOONBLAST ; LGPE move
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 1, ACID ; new move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 7, MUD_SLAP_TWIN_BEAM
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Sludge → tutor move
	learnset 18, HAZE ; Mud Bomb → egg move
	learnset 20, POISON_FANG
	learnset 23, MINIMIZE
	learnset 24, TAUNT
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, SLUDGE_BOMB
	learnset 32, SCARY_FACE_STRING_SHOT ; Sludge Wave → egg move
	learnset 35, EXTRASENSORY ; Steel Eater
	learnset 37, SCREECH
	learnset 38, SHADOW_CLAW
	learnset 40, GUNK_SHOT
	learnset 46, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 48, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 52, TOXIC_SPIKES ; Belch → SV TM move
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 60, CURSE

	evos_attacks MukAlolan
	learnset 1, MOONBLAST ; LGPE move
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 1, ACID ; new move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 7, BITE
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, DISABLE
	learnset 15, VENOSHOCK ; Acid Spray → tutor move
	learnset 18, HAZE ; Poison Fang → egg move
	learnset 20, POISON_FANG
	learnset 23, MINIMIZE
	learnset 26, FEINT_ATTACK ; Fling → new move
	learnset 29, KNOCK_OFF
	learnset 30, TAUNT
	learnset 32, CRUNCH
	learnset 35, EXTRASENSORY ; Steel Eater
	learnset 37, SCREECH
	learnset 38, SHADOW_CLAW
	learnset 40, GUNK_SHOT
	learnset 46, PAIN_SPLIT ; Acid Armor → HGSS tutor move
	learnset 48, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 52, TOXIC_SPIKES ; Belch → SV TM move
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 60, CURSE

	evos_attacks Shellder
	evo_data EVOLVE_ITEM, WATER_STONE, CLOYSTER
	learnset 1, TACKLE_SCRATCH
	learnset 1, BUBBLE_BEAM
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 13, ICICLE_SPEAR
	learnset 16, PROTECT
	learnset 20, LEER
	learnset 25, BITE ; Ice Shard → new move
	learnset 28, ICE_SHARD_BULLET_PUNCH ; Clamp → Ice Shard
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, BUBBLE_BEAM ; Razor Shell → egg move
	learnset 32, DIG_PHANTOM_FORCE_DIVE
	learnset 37, AURORA_BEAM
	learnset 40, WHIRLPOOL
	learnset 44, EXPLOSION ; Brine → RBY TM move
	learnset 49, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → egg move
	learnset 52, ICE_BEAM
	learnset 56, SHELL_SMASH
	learnset 61, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Cloyster
	learnset 1, HYDRO_PUMP_ARMOR_CANNON
	learnset 1, SHELL_SMASH
	learnset 1, TOXIC_SPIKES
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Spike Cannon → similar move
	learnset 1, TRI_ATTACK ; RBY TM move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, PROTECT
	learnset 1, AURORA_BEAM
	learnset 1, SPIKES ; evolution move
	learnset 1, DIG_PHANTOM_FORCE_DIVE
	learnset 28, ICICLE_SPEAR ; Spikes → Icicle Spear
	learnset 32, DOUBLE_SLAP_PIN_MISSILE ; Sw/Sh TM move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 49, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → egg move
	learnset 50, ICICLE_CRASH
	

	evos_attacks Gastly
	evo_data EVOLVE_LEVEL, 25, HAUNTER
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, LICK
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (non-canon level-up)
	learnset 5, DISABLE ; Spite → egg move
	learnset 8, MEAN_LOOK_SPIDER_WEB
	learnset 12, CURSE
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 22, SUCKER_PUNCH
	learnset 24, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 26, PAIN_SPLIT ; Payback → HGSS tutor move
	learnset 29, SHADOW_BALL
	learnset 30, TAUNT
	learnset 31, ICY_WIND
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, DREAM_EATER
	learnset 35, DAZZLE ; Séance
	learnset 36, DARK_PULSE
	learnset 37, SLUDGE_BOMB
	learnset 40, DESTINY_BOND
	learnset 42, NASTY_PLOT
	learnset 43, HEX
	learnset 47, PERISH_SONG ; Nightmare → new move

	evos_attacks Haunter
	evo_data EVOLVE_TRADE, LINKING_CORD, GENGAR
	learnset 1, SHADOW_CLAW ; Shadow Punch → TM move ; evolution move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, LICK
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (non-canon level-up)
	learnset 5, DISABLE ; Spite → egg move
	learnset 8, MEAN_LOOK_SPIDER_WEB
	learnset 12, CURSE
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 22, SUCKER_PUNCH
	learnset 24, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 28, PAIN_SPLIT ; Payback → HGSS tutor move
	learnset 30, TAUNT
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, SHADOW_BALL
	learnset 35, ICY_WIND
	learnset 37, DAZZLE ; Séance
	learnset 39, DREAM_EATER
	learnset 41, SLUDGE_BOMB
	learnset 44, DARK_PULSE
	learnset 47, NASTY_PLOT
	learnset 50, DESTINY_BOND
	learnset 55, HEX
	learnset 58, DIG_PHANTOM_FORCE_DIVE
	learnset 61, PERISH_SONG ; Nightmare → new move

	evos_attacks Gengar
	learnset 1, SHADOW_CLAW ; Shadow Punch → TM move ; evolution move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, LICK
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (non-canon level-up)
	learnset 5, DISABLE ; Spite → egg move
	learnset 8, MEAN_LOOK_SPIDER_WEB
	learnset 12, CURSE
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 22, SUCKER_PUNCH
	learnset 24, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 28, PAIN_SPLIT ; Payback → HGSS tutor move
	learnset 30, TAUNT
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, SHADOW_BALL
	learnset 35, ICY_WIND
	learnset 37, DAZZLE ; Séance
	learnset 39, DREAM_EATER
	learnset 41, SLUDGE_BOMB
	learnset 44, DARK_PULSE
	learnset 47, NASTY_PLOT
	learnset 50, DESTINY_BOND
	learnset 55, HEX
	learnset 58, DIG_PHANTOM_FORCE_DIVE
	learnset 61, PERISH_SONG ; Nightmare → new move
	learnset 65, AURA_SPHERE

	evos_attacks Onix
	evo_data EVOLVE_TRADE, METAL_COAT, STEELIX
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 1, WRAP ; Bind → similar move
	learnset 4, CURSE
	learnset 7, ROCK_THROW_VINE_WHIP
	learnset 10, RAGE
	learnset 13, ROCK_BLAST ; Rock Tomb → egg move
	learnset 16, BODY_SLAM ; Stealth Rock → TM move
	learnset 17, AGILITY_ROCK_POLISH ; Rock Polish → Sandstorm
	learnset 19, SANDSTORM ; Rock Polish → Sandstorm
	learnset 20, TAUNT
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 25, DRAGONBREATH
	learnset 28, HEADBUTT ; Slam → tutor move
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 31, SCREECH
	learnset 33, HI_JUMP_KICK ; Dragon Tail
	learnset 34, ROCK_SLIDE
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, CRUNCH ; Sand Tomb → Steelix move
	learnset 38, DRILL_RUN
	learnset 40, IRON_TAIL
	learnset 43, DIG_PHANTOM_FORCE_DIVE
	learnset 46, STONE_EDGE
	learnset 49, DOUBLE_EDGE
	learnset 52, EARTHQUAKE ; Sandstorm → TM move
	learnset 55, HEAD_SMASH

	evos_attacks Drowzee
	evo_data EVOLVE_LEVEL, 26, HYPNO
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 5, DISABLE
	learnset 9, CONFUSION
	learnset 13, HEADBUTT
	learnset 15, DREAM_EATER
	learnset 17, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 17, LOW_KICK ; HGSS tutor move
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, CALM_MIND ; Meditate → TM move
	learnset 23, BUBBLE_BEAM ; Laughing Gas
	learnset 25, PSYBEAM
	learnset 29, TRI_ATTACK ; Wake-Up Slap → RBY TM move
	learnset 31, PSYCHO_CUT
	learnset 33, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Psych Up → egg move
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, BELLY_DRUM ; Synchronoise → event move
	learnset 38, MUD_SLAP_TWIN_BEAM ; Twin Beam
	learnset 39, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 41, ZEN_HEADBUTT
	learnset 43, TAUNT
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, SWAGGER
	learnset 47, AMNESIA ; Spell Ward; new move
	learnset 49, PSYCHIC_M
	learnset 53, NASTY_PLOT
	learnset 57, PSYSHOCK
	learnset 61, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Hypno
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 5, DISABLE
	learnset 9, CONFUSION
	learnset 13, HEADBUTT
	learnset 15, DREAM_EATER
	learnset 17, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 17, LOW_KICK ; HGSS tutor move
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, CALM_MIND ; Meditate → TM move
	learnset 23, BUBBLE_BEAM ; Laughing Gas
	learnset 25, PSYBEAM
	learnset 29, TRI_ATTACK ; Wake-Up Slap → RBY TM move
	learnset 31, PSYCHO_CUT
	learnset 33, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Psych Up → egg move
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, BELLY_DRUM ; Synchronoise → event move
	learnset 38, MUD_SLAP_TWIN_BEAM ; Twin Beam
	learnset 39, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, ZEN_HEADBUTT
	learnset 43, TAUNT
	learnset 45, SWAGGER
	learnset 47, AMNESIA ; Spell Ward; new move
	learnset 49, PSYCHIC_M
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, NASTY_PLOT
	learnset 57, PSYSHOCK
	learnset 61, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Krabby
	evo_data EVOLVE_LEVEL, 28, KINGLER
	learnset 1, AQUA_JET ; Bubble → new move
	learnset 1, TACKLE_SCRATCH
	learnset 5, LEER ; Vice Grip → new move
	learnset 9, BUBBLE_BEAM
	learnset 11, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 15, METAL_CLAW
	learnset 19, DIG_PHANTOM_FORCE_DIVE ; Mud Shot → egg move
	learnset 21, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 25, STOMP_DIRE_CLAW
	learnset 28, ROCK_SMASH
	learnset 29, PROTECT
	learnset 31, X_SCISSOR ; Guillotine → TM move
	learnset 35, CLOSE_COMBAT ; Slam → new move
	learnset 39, SWORDS_DANCE
	learnset 41, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Crabhammer → HGSS tutor move
	learnset 45, REVERSAL ; Flail → similar move
	learnset 52, CROSS_CHOP ; Flail → similar move
	learnset 55, CEASELESS_EDGE_STONE_AXE ; Rock Polish → Sandstorm

	evos_attacks Kingler
	learnset 1, AQUA_JET ; Bubble → new move
	learnset 1, TACKLE_SCRATCH
	learnset 5, LEER ; Vice Grip → new move
	learnset 9, BUBBLE_BEAM
	learnset 11, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 15, METAL_CLAW
	learnset 19, DIG_PHANTOM_FORCE_DIVE ; Mud Shot → egg move
	learnset 21, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 25, STOMP_DIRE_CLAW
	learnset 28, ROCK_SMASH
	learnset 29, PROTECT
	learnset 35, X_SCISSOR ; Guillotine → TM move
	learnset 40, CLOSE_COMBAT ; Slam → new move
	learnset 44, SWORDS_DANCE
	learnset 48, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Crabhammer → HGSS tutor move
	learnset 54, REVERSAL ; Flail → similar move
	learnset 55, CEASELESS_EDGE_STONE_AXE ; Rock Polish → Sandstorm
	learnset 62, CROSS_CHOP ; Flail → similar move

	evos_attacks VoltorbPlain
	evo_data EVOLVE_LEVEL, 30, ELECTRODE
	learnset 1, TACKLE_SCRATCH
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 4, DOUBLE_TEAM
	learnset 5, DRAGON_RAGE ; Sonic Boom
	learnset 6, AGILITY_ROCK_POLISH ; Eerie Impulse → event move
	learnset 6, CAPTIVATE ; Eerie Impulse
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 14, MYSTIC_FIRE ; Electroweb
	learnset 15, TAUNT
	learnset 16, THUNDER_WAVE_GLARE_STUN_SPORE ; Charge Beam → TM move
	learnset 18, WHIRLPOOL
	learnset 19, SHOCKWAVE
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 26, REFLECT ; Self-Destruct → TM move
	learnset 29, LIGHT_SCREEN
	learnset 31, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 34, EXPLOSION ; Magnet Rise → Explosion
	learnset 35, TAILWIND ; Magnet Rise
	learnset 37, THUNDER ; Discharge → TM move
	learnset 41, BUG_BUZZ ; Explosion → new move
	learnset 46, GYRO_BALL
	learnset 48, MIRROR_COAT

	evos_attacks ElectrodePlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Metal Sound (egg move of its line)
	learnset 1, CAPTIVATE ; Eerie Impulse
	learnset 4, DOUBLE_TEAM
	learnset 5, DRAGON_RAGE ; Sonic Boom
	learnset 6, AGILITY_ROCK_POLISH ; Eerie Impulse → event move
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 14, MYSTIC_FIRE ; Electroweb
	learnset 15, TAUNT
	learnset 16, THUNDER_WAVE_GLARE_STUN_SPORE ; Charge Beam → TM move
	learnset 18, WHIRLPOOL
	learnset 19, SHOCKWAVE
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 26, REFLECT ; Self-Destruct → TM move
	learnset 29, LIGHT_SCREEN
	learnset 31, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, EXPLOSION ; Magnet Rise → Explosion
	learnset 38, TAILWIND ; Magnet Rise
	learnset 41, THUNDER ; Discharge → TM move
	learnset 44, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 47, BUG_BUZZ ; Explosion → new move
	learnset 54, GYRO_BALL
	learnset 58, MIRROR_COAT

	evos_attacks VoltorbHisuian
	evo_data EVOLVE_ITEM, LEAF_STONE, ELECTRODE, HISUIAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 1, ABSORB ; new move
	learnset 4, DOUBLE_TEAM
	learnset 5, DRAGON_RAGE ; Sonic Boom
	learnset 6, AGILITY_ROCK_POLISH ; Eerie Impulse → event move
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 14, MYSTIC_FIRE ; Electroweb
	learnset 15, TAUNT
	learnset 16, THUNDER_WAVE_GLARE_STUN_SPORE ; Charge Beam → TM move
	learnset 18, WHIRLPOOL
	learnset 19, SHOCKWAVE
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 26, ENERGY_BALL
	learnset 29, LIGHT_SCREEN
	learnset 31, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 34, EXPLOSION ; Magnet Rise → Explosion
	learnset 37, THUNDER ; Discharge → TM move
	learnset 41, HEAD_SMASH ; Chloroblast
	learnset 46, GYRO_BALL
	learnset 48, MIRROR_COAT

	evos_attacks ElectrodeHisuian
	learnset 1, TACKLE_SCRATCH
	learnset 1, THUNDERSHOCK ; LGPE move
	learnset 1, ABSORB ; new move
	learnset 4, DOUBLE_TEAM
	learnset 5, DRAGON_RAGE ; Sonic Boom
	learnset 6, AGILITY_ROCK_POLISH ; Eerie Impulse → event move
	learnset 9, SPARK
	learnset 11, ROLLOUT
	learnset 13, SCREECH
	learnset 14, MYSTIC_FIRE ; Electroweb
	learnset 15, TAUNT
	learnset 16, THUNDER_WAVE_GLARE_STUN_SPORE ; Charge Beam → TM move
	learnset 18, WHIRLPOOL
	learnset 19, SHOCKWAVE
	learnset 20, SWIFT
	learnset 22, THUNDERBOLT ; Electro Ball → TM move
	learnset 26, ENERGY_BALL
	learnset 29, LIGHT_SCREEN
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 31, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, EXPLOSION ; Magnet Rise → Explosion
	learnset 41, THUNDER ; Discharge → TM move
	learnset 44, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 45, OVERHEAT_LEAF_DRACO
	learnset 47, HEAD_SMASH ; Chloroblast
	learnset 54, GYRO_BALL
	learnset 58, MIRROR_COAT

	evos_attacks Exeggcute
	evo_data EVOLVE_ITEM, LEAF_STONE, EXEGGUTOR, PLAIN_FORM
	evo_data EVOLVE_ITEM, ODD_SOUVENIR, EXEGGUTOR, ALOLAN_FORM
	learnset 1, TACKLE_SCRATCH ; Barrage → new move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 5, MEGA_DRAIN ; Barrage → new move
	learnset 7, REFLECT
	learnset 11, LEECH_SEED
	learnset 14, CONFUSION
	learnset 17, RAGE ; Bullet Seed → RBY TM move
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, POISONPOWDER_POISON_GAS
	learnset 23, SLEEP_POWDER
	learnset 25, FIRE_SPIN_INFESTATION ; new move
	learnset 27, PSYBEAM ; Confusion → LGPE move
	learnset 30, GIGA_DRAIN_PARABOLIC_CHARGE ; Barrage → new move
	learnset 30, MAGNITUDE ; Bullet Seed
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Worry Seed → HGSS tutor move
	learnset 37, HEALINGLIGHT ; Natural Gift → new move
	learnset 40, PSYSHOCK
	learnset 43, SOLAR_BEAM
	learnset 47, EXTRASENSORY
	learnset 50, PSYCHIC_M ; Bestow → TM move

	evos_attacks ExeggutorPlain
	learnset 1, TACKLE_SCRATCH ; Barrage → new move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, CONFUSION
	learnset 1, STOMP_DIRE_CLAW ; evolution move
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 17, LOW_KICK ; Psyshock → HGSS tutor move
	learnset 17, PSYSHOCK
	learnset 27, ZEN_HEADBUTT ; Egg Bomb → tutor move
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, PSYCHO_CUT
	learnset 37, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 47, PETAL_DANCE_AEROBLAST ; Leaf Storm → new move
	learnset 50, EARTH_POWER ; Leaf Storm → new move
	learnset 57, SOLAR_BEAM
	learnset 67, PSYCHIC_M
	learnset 75, OVERHEAT_LEAF_DRACO

	evos_attacks ExeggutorAlolan
	learnset 1, TACKLE_SCRATCH ; Barrage → new move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, CONFUSION
	learnset 1, DRAGON_PULSE_POLLEN_PUFF ; evolution move
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 17, DRAGON_RAGE ; Psyshock → new move
	learnset 17, PSYSHOCK
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 27, ZEN_HEADBUTT ; Egg Bomb → tutor move
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, PSYCHO_CUT
	learnset 37, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 42, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Dragon Hammer
	learnset 47, OUTRAGE ; Leaf Storm → S/M TM move
	learnset 50, EARTH_POWER ; Leaf Storm → new move
	learnset 57, SOLAR_BEAM
	learnset 67, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 75, OVERHEAT_LEAF_DRACO

	evos_attacks Cubone
	evo_data EVOLVE_LEVEL, 28, MAROWAK, PLAIN_FORM
	evo_data EVOLVE_ITEM, ODD_SOUVENIR, MAROWAK, ALOLAN_FORM
	learnset 1, GROWL
	learnset 3, TACKLE_SCRATCH ; Tail Whip → new move
	learnset 7, MUD_SLAP_TWIN_BEAM ; Bone Club → TM move
	learnset 11, HEADBUTT
	learnset 13, LEER
	learnset 17, FOCUS_ENERGY
	learnset 21, BONEMERANG_DRAGON_DARTS
	learnset 23, RAGE
	learnset 25, SING_HYPNOSIS_SPORE
	learnset 27, LOW_KICK ; False Swipe → HGSS tutor move
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 31, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 33, THRASH ; Fling → Thrash
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, MAGNITUDE ; Stomping Tantrum → new move
	learnset 41, ROCK_SMASH ; Endeavor → TM move
	learnset 43, DOUBLE_EDGE
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, PERISH_SONG
	learnset 47, REVERSAL ; Retaliate → new move
	learnset 51, OUTRAGE ; Bone Rush → HGSS tutor move

	evos_attacks MarowakPlain
	learnset 1, SWORDS_DANCE ; evolution move
	learnset 1, GROWL
	learnset 3, TACKLE_SCRATCH ; Tail Whip → new move
	learnset 7, MUD_SLAP_TWIN_BEAM ; Bone Club → TM move
	learnset 11, HEADBUTT
	learnset 13, LEER
	learnset 17, FOCUS_ENERGY
	learnset 21, BONEMERANG_DRAGON_DARTS
	learnset 23, RAGE
	learnset 25, SING_HYPNOSIS_SPORE
	learnset 27, LOW_KICK ; False Swipe → HGSS tutor move
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 33, THRASH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, KNOCK_OFF ; Fling → TM move
	learnset 40, THUNDERPUNCH_THUNDER_FANG
	learnset 40, FIRE_PUNCH_FIRE_FANG
	learnset 40, ICE_PUNCH_ICE_FANG
	learnset 43, MAGNITUDE ; Stomping Tantrum → new move
	learnset 49, ROCK_SMASH ; Endeavor → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, DOUBLE_EDGE
	learnset 55, PERISH_SONG
	learnset 59, REVERSAL ; Retaliate → new move
	learnset 65, OUTRAGE ; Bone Rush → HGSS tutor move

	evos_attacks MarowakAlolan
	learnset 1, SWORDS_DANCE ; evolution move
	learnset 1, GROWL
	learnset 3, TACKLE_SCRATCH ; Tail Whip → new move
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 11, FIRE_SPIN_INFESTATION ; Flame Wheel → LGPE move
	learnset 13, LEER
	learnset 17, HEX
	learnset 21, BONEMERANG_DRAGON_DARTS
	learnset 23, WILL_O_WISP
	learnset 25, SING_HYPNOSIS_SPORE
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Shadow Bone
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, THRASH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, KNOCK_OFF ; Fling → TM move
	learnset 40, THUNDERPUNCH_THUNDER_FANG
	learnset 40, FIRE_PUNCH_FIRE_FANG
	learnset 40, ICE_PUNCH_ICE_FANG
	learnset 43, ACROBATICS ; Stomping Tantrum → new move
	learnset 45, DIG_PHANTOM_FORCE_DIVE
	learnset 47, DAZZLE ; Séance
	learnset 49, ROCK_SMASH ; Endeavor → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, FLARE_BLITZ_WAVE_CRASH
	learnset 55, PERISH_SONG
	learnset 59, PAIN_SPLIT ; Retaliate → S/M tutor move
	learnset 65, OUTRAGE ; Bone Rush → HGSS tutor move

	evos_attacks Hitmonlee
	learnset 1, DOUBLE_KICK ; evolution move
	learnset 1, BULK_UP ; Revenge → TM move
	learnset 1, FAKE_OUT
	learnset 5, AGILITY_ROCK_POLISH ; Meditate → new move
	learnset 9, PURSUIT ; Rolling Kick → egg move
	learnset 13, LOW_KICK ; Jump Kick → HGSS tutor move
	learnset 17, STOMP_DIRE_CLAW ; Brick Break → new move
if DEF(FAITHFUL)
	learnset 21, ENDURE ; Focus Energy → TM move
else
	learnset 21, ROCK_SMASH ; Focus Energy → "Brick Break"
endc
	learnset 25, AERIAL_ACE ; Feint → new move
	learnset 27, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 29, HI_JUMP_KICK
	learnset 31, TELEPORT ; Coaching (TM move)
	learnset 33, DOUBLE_TEAM ; Mind Reader → TM move
	learnset 35, TAUNT
	learnset 37, FORESIGHT
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, FOCUS_ENERGY ; Wide Guard → LGPE move
	learnset 45, ICICLE_CRASH ; Blaze Kick
	learnset 49, ENDURE
	learnset 51, PLAY_ROUGH ; Thunder Kick (non-canon)
	learnset 53, FOCUS_BLAST ; Mega Kick → TM move
	learnset 57, CLOSE_COMBAT
	learnset 61, COUNTER ; Reversal → TM move

	evos_attacks Hitmonchan
	learnset 1, DIZZY_PUNCH ; Comet Punch → Dizzy Punch ; evolution move
	learnset 1, BULK_UP ; Revenge → TM move
	learnset 1, FAKE_OUT
	learnset 6, AGILITY_ROCK_POLISH
	learnset 11, PURSUIT
	learnset 13, SHADOW_SNEAK_MACH_PUNCH
	learnset 17, ICE_SHARD_BULLET_PUNCH
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, AERIAL_ACE ; Feint → new move
	learnset 23, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 26, SEISMIC_TOSS_NIGHT_SHADE ; Vacuum Wave → RBY TM move
	learnset 28, TAUNT
	learnset 31, FORESIGHT ; Quick Guard → new move
	learnset 33, TELEPORT ; Coaching (TM move)
	learnset 36, THUNDERPUNCH_THUNDER_FANG
	learnset 36, ICE_PUNCH_ICE_FANG
	learnset 36, FIRE_PUNCH_FIRE_FANG
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, FOCUS_ENERGY ; Sky Uppercut → LGPE move
	learnset 43, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 46, DYNAMICPUNCH ; Mega Punch → TM move
	learnset 51, PROTECT ; Detect → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, FOCUS_BLAST ; Focus Punch → TM move
	learnset 60, DRAIN_PUNCH ; Detect → TM move
	learnset 61, COUNTER
	learnset 66, CLOSE_COMBAT

	evos_attacks Lickitung
	evo_data EVOLVE_MOVE, ROLLOUT, LICKILICKY
	learnset 1, LICK
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 9, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 13, KNOCK_OFF
	learnset 17, WRAP
	learnset 21, STOMP_DIRE_CLAW
	learnset 25, DISABLE
	learnset 29, HEADBUTT ; Slam → TM move
	learnset 33, ROLLOUT
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, SCREECH ; Chip Away → Screech
	learnset 41, AMNESIA ; Me First → egg move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, BODY_SLAM ; Refresh → egg move
	learnset 49, CURSE ; Screech → egg move
	learnset 53, POWER_WHIP_WOOD_HAMMER
	learnset 57, BELLY_DRUM ; Wring Out → egg move
	learnset 61, CROSS_CHOP

	evos_attacks Koffing
	evo_data EVOLVE_TRADE, CHARCOAL, WEEZING, GALARIAN_FORM
	evo_data EVOLVE_LEVEL, 35, WEEZING, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 4, ACID ; Smog → new move
	learnset 7, SMOKESCREEN_FLASH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, ENDURE ; Assurance → TM move
	learnset 15, WILL_O_WISP ; Clear Smog → TM move
	learnset 18, VENOSHOCK ; Sludge → tutor move
	learnset 20, TAUNT
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 23, RAGE ; Self-Destruct → RBY TM move
	learnset 26, HAZE
	learnset 29, GYRO_BALL
	learnset 29, TOXIC_SPIKES
	learnset 34, SLUDGE_BOMB
	learnset 37, EXPLOSION
	learnset 38, DARK_PULSE
	learnset 40, DESTINY_BOND
	learnset 42, PAIN_SPLIT ; Belch → HGSS tutor move
	learnset 43, FLAMETHROWER
	learnset 45, FIRE_BLAST ; Memento → TM move
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks WeezingPlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 4, ACID ; Smog → new move
	learnset 7, SMOKESCREEN_FLASH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, ENDURE ; Assurance → TM move
	learnset 15, WILL_O_WISP ; Clear Smog → TM move
	learnset 18, VENOSHOCK ; Sludge → tutor move
	learnset 20, TAUNT
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 23, RAGE ; Self-Destruct → RBY TM move
	learnset 26, HAZE
	learnset 29, GYRO_BALL
	learnset 29, TOXIC_SPIKES
	learnset 34, SLUDGE_BOMB
	learnset 40, EXPLOSION
	learnset 43, DARK_PULSE
	learnset 46, DESTINY_BOND
	learnset 48, FLAMETHROWER
	learnset 51, PAIN_SPLIT ; Belch → HGSS tutor move
	learnset 57, FIRE_BLAST ; Memento → TM move
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks WeezingGalarian
	learnset 1, SAFEGUARD ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 4, GUST ; Smog → new move
	learnset 7, SMOKESCREEN_FLASH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, ENDURE ; Assurance → TM move
	learnset 15, WILL_O_WISP ; Clear Smog → TM move
	learnset 18, SCREECH ; Sludge → Sw/Sh TM move
	learnset 20, TAUNT
	learnset 21, BUBBLE_BEAM ; Laughing Gas
	learnset 23, RAGE ; Self-Destruct → RBY TM move
	learnset 26, HAZE ; Aromatherapy → Kantonian move
	learnset 29, GYRO_BALL
	learnset 34, PLAY_ROUGH ; Sludge Bomb → Sw/Sh TR move
	learnset 35, MINIMIZE ; Defog (new move)
	learnset 40, EXPLOSION
	learnset 45, STRANGE_STEAM
	learnset 46, DESTINY_BOND
	learnset 51, PAIN_SPLIT ; Belch → HGSS tutor move
	learnset 57, MOONBLAST ; Memento → new move
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Rhyhorn
	evo_data EVOLVE_LEVEL, 42, RHYDON
	learnset 1, TACKLE_SCRATCH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand-Attack → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 3, HEADBUTT
	learnset 6, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 9, SCARY_FACE_STRING_SHOT
	learnset 13, MAGNITUDE ; Smack Down → egg move
	learnset 17, STOMP_DIRE_CLAW
	learnset 21, BULLDOZE
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 27, SCALD ; Scorching Sands (TM move)
	learnset 29, ROCK_BLAST
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, BODY_SLAM ; Drill Run → Take Down
	learnset 35, DRILL_RUN
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, STONE_EDGE ; Take Down → Stone Edge
	learnset 39, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 41, DOUBLE_EDGE ; Double Edge → event move
	learnset 43, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 45, EARTHQUAKE
	learnset 49, CLOSE_COMBAT ; Megahorn → new move
	learnset 51, CRUNCH
	learnset 53, POWER_WHIP_WOOD_HAMMER ; Horn Drill → Megahorn
	learnset 57, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Rock Wrecker

	evos_attacks Rhydon
	evo_data EVOLVE_TRADE, PROTECTOR, RHYPERIOR
	learnset 1, OUTRAGE ; Hammer Arm → HGSS tutor move ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand-Attack → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 3, HEADBUTT
	learnset 6, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 9, SCARY_FACE_STRING_SHOT
	learnset 13, MAGNITUDE ; Smack Down → egg move
	learnset 17, STOMP_DIRE_CLAW
	learnset 21, BULLDOZE
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 27, SCALD ; Scorching Sands (TM move)
	learnset 29, ROCK_BLAST
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, BODY_SLAM ; Drill Run → Take Down
	learnset 35, DRILL_RUN
	learnset 37, STONE_EDGE ; Take Down → Stone Edge
	learnset 39, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, DOUBLE_EDGE ; Double Edge → event move
	learnset 48, EARTHQUAKE
	learnset 52, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 55, CLOSE_COMBAT ; Megahorn → new move
	learnset 58, CRUNCH
	learnset 62, POWER_WHIP_WOOD_HAMMER ; Horn Drill → Megahorn
	learnset 66, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Rock Wrecker

	evos_attacks Chansey
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, BLISSEY
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WING_ATTACK ; Covet
	learnset 5, LEER ; Tail Whip → similar move
	learnset 9, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Refresh → Happiny move
	learnset 12, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, FRESH_SNACK_RECOVER ; Soft-Boiled → similar move
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, METRO_TRANSFORM ; Bestow → egg move
	learnset 23, MINIMIZE
	learnset 27, COUNTER
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, SING_HYPNOSIS_SPORE
	learnset 33, SEISMIC_TOSS_NIGHT_SHADE
	learnset 35, CHARM ; Fling → Happiny move
	learnset 37, WISH
	learnset 39, HEAL_BELL ; Heal Pulse → HGSS tutor move
	learnset 50, LIGHT_SCREEN
	learnset 50, HYPER_VOICE
	learnset 57, SUBSTITUTE ; Healing Wish → TM move

	evos_attacks Tangela
	evo_data EVOLVE_MOVE, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND, TANGROWTH
	learnset 1, WRAP ; Constrict → similar move
	learnset 4, SLEEP_POWDER
	learnset 7, ROCK_THROW_VINE_WHIP
	learnset 10, ABSORB
	learnset 14, POISONPOWDER_POISON_GAS
	learnset 17, PROTECT ; Bind → TM move
	learnset 20, GROWTH_WORK_UP
	learnset 23, MEGA_DRAIN
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 27, KNOCK_OFF
	learnset 30, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 33, HEALINGLIGHT ; Natural Gift → new move
	learnset 36, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 38, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 41, BODY_SLAM ; Slam → similar move
	learnset 44, PAIN_SPLIT ; Tickle → HGSS tutor move
	learnset 46, SWORDS_DANCE ; Wring Out → TM move
	learnset 48, BATON_PASS ; Grassy Terrain → new move
	learnset 50, POWER_WHIP_WOOD_HAMMER

	evos_attacks Kangaskhan
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Comet Punch → Dizzy Punch
	learnset 1, THUNDERPUNCH_THUNDER_FANG
	learnset 1, ICE_PUNCH_ICE_FANG
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 5, LEER
	learnset 7, LOW_KICK ; Fake Out → HGSS tutor move
	learnset 7, FAKE_OUT
	learnset 10, BITE ; Tail Whip → Bite
	learnset 13, HEADBUTT ; Bite → tutor move
	learnset 16, DIZZY_PUNCH ; Comet Punch → Dizzy Punch
	learnset 19, DOUBLE_KICK ; Double Hit → new move
	learnset 20, GROWTH_WORK_UP
	learnset 22, RAGE
	learnset 25, BODY_SLAM ; Mega Punch → RBY TM move
	learnset 31, STOMP_DIRE_CLAW ; Chip Away → egg move
	learnset 34, SHADOW_SNEAK_MACH_PUNCH ; Dizzy Punch → new move
	learnset 37, CRUNCH
	learnset 43, ENDURE
	learnset 46, OUTRAGE
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, SUCKER_PUNCH
	learnset 50, REVERSAL
	learnset 55, DOUBLE_EDGE

	evos_attacks Horsea
	evo_data EVOLVE_LEVEL, 32, SEADRA
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN_FLASH
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 15, WHIRLPOOL
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, AGILITY_ROCK_POLISH
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Bubble Beam → TM move
	learnset 41, DRAGON_PULSE_POLLEN_PUFF
	learnset 46, DRAGON_DANCE
	learnset 52, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Seadra
	evo_data EVOLVE_TRADE, DRAGON_SCALE, KINGDRA
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN_FLASH
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 15, WHIRLPOOL
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 35, AQUA_TAIL ; Brine → HGSS tutor move
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, AGILITY_ROCK_POLISH
	learnset 39, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Bubble Beam → TM move
	learnset 45, DRAGON_PULSE_POLLEN_PUFF
	learnset 52, DRAGON_DANCE
	learnset 60, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Goldeen
	evo_data EVOLVE_LEVEL, 33, SEAKING
	learnset 1, PECK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, WATER_GUN ; Water Sport → RBY TM move
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 8, HEADBUTT
	learnset 13, REVERSAL ; Flail → similar move
	learnset 16, WATER_PULSE
	learnset 19, DIG_PHANTOM_FORCE_DIVE
	learnset 21, HAZE ; Aqua Ring → egg move
	learnset 24, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar moves
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 29, AGILITY_ROCK_POLISH
	learnset 29, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 31, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 32, WATERFALL
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 36, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, DRILL_RUN
	learnset 37, BODY_SLAM ; Horn Drill → tutor move
	learnset 40, KNOCK_OFF ; Soak → tutor move
	learnset 45, POWER_WHIP_WOOD_HAMMER
	learnset 50, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks Seaking
	learnset 1, POISON_JAB
	learnset 1, PECK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, WATER_GUN ; Water Sport → RBY TM move
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 8, HEADBUTT
	learnset 13, REVERSAL ; Flail → similar move
	learnset 16, WATER_PULSE
	learnset 19, DIG_PHANTOM_FORCE_DIVE
	learnset 21, HAZE ; Aqua Ring → egg move
	learnset 24, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar moves
	learnset 29, AGILITY_ROCK_POLISH
	learnset 29, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 31, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 32, WATERFALL
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, DRILL_RUN
	learnset 40, BODY_SLAM ; Horn Drill → tutor move
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 46, KNOCK_OFF ; Soak → tutor move
	learnset 54, POWER_WHIP_WOOD_HAMMER
	learnset 60, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks Staryu
	evo_data EVOLVE_ITEM, WATER_STONE, STARMIE
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 4, WATER_GUN
	learnset 7, RAPID_SPIN
	learnset 10, FRESH_SNACK_RECOVER
	learnset 13, SING_HYPNOSIS_SPORE ; Psywave → new move
	learnset 14, DRAGON_RAGE ; Psywave
	learnset 16, SWIFT
	learnset 18, BUBBLE_BEAM
	learnset 19, PSYBEAM
	learnset 22, AGILITY_ROCK_POLISH ; Camouflage → new move
	learnset 24, GYRO_BALL
	learnset 26, DAZZLE
	learnset 28, PAIN_SPLIT ; Brine → HGSS tutor move
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 31, MINIMIZE
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, REFLECT ; Reflect Type → new move
	learnset 37, POWER_GEM
	learnset 40, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 42, PSYCHIC_M
	learnset 46, LIGHT_SCREEN
	learnset 49, HYDRO_PUMP_ARMOR_CANNON ; Cosmic Power → Hydro Pump

	evos_attacks Starmie
	learnset 1, HYDRO_PUMP_ARMOR_CANNON
	learnset 1, EXTRASENSORY
	learnset 1, WATER_GUN
	learnset 1, RAPID_SPIN
	learnset 1, FRESH_SNACK_RECOVER
	learnset 1, SWIFT
	learnset 1, DIG_PHANTOM_FORCE_DIVE
	learnset 1, PSYCHO_CUT
	learnset 1, PSYSHOCK
	learnset 1, DRAGON_RAGE ; Psywave
	learnset 19, PSYBEAM
	learnset 22, DAZZLE
	learnset 26, EXTRASENSORY
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 46, PSYCHIC_M
	learnset 56, AURA_SPHERE
	learnset 60, TRI_ATTACK ; RBY TM move

	evos_attacks MrMimePlain
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, CONFUSION
	learnset 4, SING_HYPNOSIS_SPORE ; Copycat → egg move
	learnset 8, CALM_MIND ; Meditate → TM move
	learnset 11, DOUBLE_SLAP_PIN_MISSILE
	learnset 13, PROTECT ; Mimic → event move
	learnset 15, METRO_TRANSFORM ; Psywave → RBY TM move
	learnset 16, DRAGON_RAGE ; Psywave
	learnset 18, ENCORE
	learnset 20, TAUNT
	learnset 22, LIGHT_SCREEN
	learnset 22, REFLECT
	learnset 25, PSYBEAM
	learnset 27, FIRE_SPIN_INFESTATION ; new move
	learnset 29, SUBSTITUTE
	learnset 32, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Recycle → egg move
	learnset 32, PSYSHOCK
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 35, DAZZLE
	learnset 36, TRICK
	learnset 37, DAZZLINGLEAM
	learnset 39, PSYCHIC_M
	learnset 41, AMNESIA ; Spell Ward; new move
	learnset 43, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Role Play → egg move
	learnset 46, BATON_PASS
	learnset 48, THUNDERBOLT
	learnset 50, SAFEGUARD
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Scyther
	evo_data EVOLVE_TRADE, METAL_COAT, SCIZOR
	evo_data EVOLVE_HOLDING, HARD_STONE, TR_ANYTIME, KLEAVOR
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, FOCUS_ENERGY
	learnset 9, PURSUIT
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 17, AGILITY_ROCK_POLISH
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, WING_ATTACK
	learnset 23, ACID ; Air Cutter
	learnset 25, BUG_BITE ; Fury Cutter → similar move
	learnset 29, SLASH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, THUNDER_WAVE_GLARE_STUN_SPORE ; Razor Wind → new move
	learnset 35, PSYCHO_CUT
	learnset 37, DOUBLE_TEAM
	learnset 39, SPARK ; Cross Poison
	learnset 41, X_SCISSOR
	learnset 45, NIGHT_SLASH
	learnset 49, CLOSE_COMBAT ; Double Hit → SV TM move
	learnset 50, AIR_SLASH
	learnset 57, SWORDS_DANCE

	evos_attacks Jynx
	learnset 1, EMBER ; Powder Snow
	learnset 1, PETAL_DANCE_AEROBLAST ; event move
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, LICK
	learnset 1, CONFUSION ; Smoochum move
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Smoochum move
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 5, SING_HYPNOSIS_SPORE ; Lovely Kiss → Smoochum move
	learnset 8, SCREECH ; Lovely Kiss → LGPE move
	learnset 11, ICY_WIND
	learnset 15, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, WING_ATTACK ; Covet
	learnset 18, ICE_PUNCH_ICE_FANG
	learnset 21, METRO_TRANSFORM ; Heart Stamp → RBY TM move
	learnset 23, TAUNT
	learnset 25, MEAN_LOOK_SPIDER_WEB
	learnset 28, DRAINING_KISS ; Fake Tears → Drain Kiss
	learnset 28, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 30, PSYCHO_CUT
	learnset 32, FLATTER
	learnset 33, PSYBEAM ; Wake-Up Slap → new move
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 36, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 39, AVALANCHE
	learnset 40, FLAMETHROWER ; Freeze-Dry
	learnset 42, PSYSHOCK
	learnset 44, BODY_SLAM
	learnset 47, AMNESIA ; Spell Ward; new move
	learnset 49, NASTY_PLOT ; Wring Out → egg move
	learnset 50, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 52, FORESIGHT ; Aurora Veil; new move
	learnset 55, PERISH_SONG
	learnset 60, BLIZZARD
	learnset 66, AURA_SPHERE
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Electabuzz
	evo_data EVOLVE_TRADE, ELECTIRIZER, ELECTIVIRE
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, THUNDERSHOCK
	learnset 8, LOW_KICK
	learnset 12, SWIFT
	learnset 15, BULK_UP ; Shock Wave → TM move
	learnset 16, SHOCKWAVE
	learnset 17, TAUNT
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 22, KARATE_CHOP ; Electro Ball → egg move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, LIGHT_SCREEN
	learnset 29, THUNDERPUNCH_THUNDER_FANG
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 33, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 36, SCREECH ; Discharge → Screech
	learnset 39, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 40, DREAM_EATER ; Crystal Bolt
	learnset 42, CROSS_CHOP ; Screech → new move
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, THUNDERBOLT
	learnset 52, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)
	learnset 55, THUNDER
	learnset 58, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 62, WILD_CHARGE

	evos_attacks Magmar
	evo_data EVOLVE_TRADE, MAGMARIZER, MAGMORTAR
	learnset 1, HAZE ; Smog → new move
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (stands in for Smog)
	learnset 1, LEER
	learnset 5, EMBER
	learnset 8, SMOKESCREEN_FLASH
	learnset 12, FEINT_ATTACK
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 17, TAUNT
	learnset 19, LOW_KICK ; Clear Smog → HGSS tutor move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 24, BUBBLE_BEAM ; Laughing Gas
	learnset 26, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 29, FIRE_PUNCH_FIRE_FANG
	learnset 31, SCALD ; Scorching Sands (TM move)
	learnset 33, MOONBLAST ; Boil
	learnset 36, SUNNY_DAY ; Lava Plume → Sunny Day
	learnset 42, FOCUS_BLAST ; Sunny Day → TM move
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, FLAMETHROWER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 55, FIRE_BLAST

	evos_attacks Pinsir
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Vice Grip → new move
	learnset 1, FOCUS_ENERGY
	learnset 4, WRAP ; Bind → similar move
	learnset 8, SEISMIC_TOSS_NIGHT_SHADE
	learnset 11, BUG_BITE
	learnset 13, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 16, RAGE ; Revenge → RBY TM move
	learnset 20, ROCK_THROW_VINE_WHIP ; Brick Break → event move
	learnset 23, FELL_STINGER
	learnset 26, ROCK_SMASH ; Vital Throw → TM move
	learnset 29, X_SCISSOR
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 33, FEINT_ATTACK ; Submission → egg moves
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, OUTRAGE ; Storm Throw → LGPE move
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 40, SWORDS_DANCE
	learnset 43, THRASH
	learnset 47, CLOSE_COMBAT
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, POWER_WHIP_WOOD_HAMMER ; Guillotine → new move
	learnset 52, EXTREMESPEED ; Superpower

	evos_attacks TaurosPlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE_STRING_SHOT
	learnset 15, PURSUIT
	learnset 19, REST
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, QUICK_ATTACK ; Payback → event move
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, BODY_SLAM
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Raging Bull
	learnset 38, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 41, ZEN_HEADBUTT
	learnset 44, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, DOUBLE_EDGE
	learnset 71, GIGA_IMPACT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldean
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE_STRING_SHOT
	learnset 15, PURSUIT
	learnset 19, REST
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, BODY_SLAM
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Raging Bull
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 41, ZEN_HEADBUTT
	learnset 44, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, DOUBLE_EDGE
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldeanFire
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE_STRING_SHOT
	learnset 15, FLAME_CHARGE_ESPER_WING
	learnset 19, REST
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, BODY_SLAM
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Raging Bull
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 40, MOONBLAST ; Boil
	learnset 41, ZEN_HEADBUTT
	learnset 44, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 48, SWAGGER
	learnset 55, THRASH
	learnset 63, FLARE_BLITZ_WAVE_CRASH
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks TaurosPaldeanWater
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 3, LEER ; Tail Whip → similar move
	learnset 5, RAGE
	learnset 8, HEADBUTT
	learnset 11, SCARY_FACE_STRING_SHOT
	learnset 15, AQUA_JET
	learnset 19, REST
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, DOUBLE_KICK
	learnset 29, FOCUS_ENERGY ; Work Up → LGPE move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, BODY_SLAM
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Raging Bull
	learnset 35, DIG_PHANTOM_FORCE_DIVE
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 41, ZEN_HEADBUTT
	learnset 44, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 48, SWAGGER
	learnset 51, AQUA_TAIL ; tutor move
	learnset 55, THRASH
	learnset 63, FLARE_BLITZ_WAVE_CRASH ; Wave Crash
	learnset 71, CLOSE_COMBAT
	learnset 80, OUTRAGE ; HGSS tutor move

	evos_attacks Magikarp
	evo_data EVOLVE_LEVEL, 20, GYARADOS, NO_FORM ; preserve pre-evo form
	learnset 1, TACKLE_SCRATCH
	learnset 15, REVERSAL ; Flail → event move

	evos_attacks Gyarados
	learnset 1, WATERFALL ; HM move
	learnset 1, BITE ; evolution move
	learnset 1, THRASH
	learnset 1, DRAGON_RAGE
	learnset 1, WRAP ; Bind → similar move
	learnset 21, LEER
	learnset 24, GUST ; Twister → new move
	learnset 27, DRAGON_RAGE ; Ice Fang → Dragon Rage
	learnset 27, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 30, AQUA_TAIL
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 31, WHIRLPOOL
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, SCARY_FACE_STRING_SHOT
	learnset 34, TAUNT
	learnset 36, DRAGONBREATH ; Dragon Rage → GSC TM move
	learnset 37, HI_JUMP_KICK ; Dragon Tail
	learnset 39, CRUNCH
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, HYDRO_PUMP_ARMOR_CANNON
	learnset 45, DRAGON_DANCE
	learnset 48, HURRICANE
	learnset 51, RAIN_DANCE
	learnset 54, HYPER_BEAM
	learnset 57, OUTRAGE ; HGSS tutor move

	evos_attacks Lapras
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; HGSS tutor move
	learnset 1, DRAGON_RAGE ; RBY TM move
	learnset 1, DRAGONBREATH ; GSC TM move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 4, BITE ; Mist → event move
	learnset 6, EMBER ; Powder Snow (non-canon)
	learnset 7, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 10, ICE_SHARD_BULLET_PUNCH
	learnset 14, WATER_PULSE
	learnset 18, BODY_SLAM
	learnset 22, RAIN_DANCE
	learnset 25, SHOCKWAVE
	learnset 27, PERISH_SONG
	learnset 29, FLAMETHROWER ; Freeze-Dry
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, ICE_BEAM
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, DIG_PHANTOM_FORCE_DIVE
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Brine → event move
	learnset 40, BUG_BUZZ ; Sparkling Aria (non-canon)
	learnset 43, SAFEGUARD
	learnset 45, DRAGON_DANCE
	learnset 47, HYDRO_PUMP_ARMOR_CANNON
	learnset 50, OUTRAGE ; Sheer Cold → HGSS tutor move
	learnset 54, POWER_WHIP_WOOD_HAMMER ; LGPE TM move

	evos_attacks Ditto
	learnset 1, METRO_TRANSFORM ; Transform (Ditto)

	evos_attacks Eevee
	evo_data EVOLVE_ITEM, THUNDERSTONE, JOLTEON
	evo_data EVOLVE_ITEM, WATER_STONE, VAPOREON
	evo_data EVOLVE_ITEM, FIRE_STONE, FLAREON
	evo_data EVOLVE_ITEM, SUN_STONE, ESPEON
	evo_data EVOLVE_ITEM, MOON_STONE, UMBREON
	evo_data EVOLVE_ITEM, LEAF_STONE, LEAFEON
	evo_data EVOLVE_ITEM, ICE_STONE, GLACEON
	evo_data EVOLVE_ITEM, SHINY_STONE, SYLVEON
	evo_data EVOLVE_TRADE, DRAGON_SCALE, DRACONEON
	evo_data EVOLVE_LOCATION, ILEX_FOREST, LEAFEON
	evo_data EVOLVE_LOCATION, ICE_PATH, GLACEON
	evo_data EVOLVE_LOCATION, DRAGONS_DEN, DRACONEON
	evo_data EVOLVE_HAPPINESS, TR_MORNDAY, ESPEON
	evo_data EVOLVE_HAPPINESS, TR_EVENITE, UMBREON
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 8, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, SWIFT
	learnset 18, MEGA_DRAIN ; Bouncy Bubble (LGPE move)
	learnset 19, WING_ATTACK ; Covet
	learnset 20, HEAL_BELL ; Refresh → HGSS tutor move
	learnset 21, INFERNAL_PARADE_BITTER_MALICE ; Buzzy Buzz (LGPE move)
	learnset 23, THIEF ; Covet → TM move
	learnset 25, BODY_SLAM
	learnset 27, LOW_KICK ; Sizzly Slide (LGPE move)
	learnset 29, CHARM
	learnset 30, EXTRASENSORY ; Glitzy Glow (LGPE move)
	learnset 31, WISH
	learnset 33, BATON_PASS
	learnset 34, AIR_SLASH ; Baddy Bad (LGPE move)
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, DOUBLE_EDGE
	learnset 39, FLASH_CANNON ; Freezy Frost (LGPE move)
	learnset 41, GROWTH_WORK_UP ; Last Resort → event move
	learnset 43, STRANGE_STEAM ; Sparkly Swirl (LGPE move)
	learnset 45, REVERSAL ; Trump Card → new move
	learnset 47, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Sappy Seed (LGPE move)
	learnset 55, AURA_SPHERE ; Regal Burst

	evos_attacks Vaporeon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, WATER_GUN ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, WATER_PULSE
	learnset 20, AURORA_BEAM
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, FRESH_SNACK_RECOVER ; Aqua Ring → similar move
	learnset 29, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Acid Armor → similar move
	learnset 30, MEGA_DRAIN ; Bouncy Bubble (LGPE move)
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, HAZE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, SCALD ; Muddy Water → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Jolteon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, THUNDERSHOCK ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, SPARK ; Double Kick → new move
	learnset 19, MYSTIC_FIRE ; Electroweb
	learnset 20, LIGHT_SCREEN ; Thunder Fang → TM move
	learnset 20, THUNDERPUNCH_THUNDER_FANG ; Thunder Fang
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, DOUBLE_SLAP_PIN_MISSILE
	learnset 27, SHOCKWAVE
	learnset 29, AGILITY_ROCK_POLISH
	learnset 30, INFERNAL_PARADE_BITTER_MALICE ; Buzzy Buzz (LGPE move)
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 33, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 36, DREAM_EATER ; Crystal Bolt
	learnset 37, THUNDERBOLT ; Discharge → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, THUNDER

	evos_attacks Flareon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, EMBER ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, HEADBUTT
	learnset 20, FIRE_SPIN_INFESTATION ; Fire Fang → Fire Spin
	learnset 20, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 25, FLAME_CHARGE_ESPER_WING ; Fire Spin → TM move
	learnset 29, SCARY_FACE_STRING_SHOT
	learnset 30, LOW_KICK ; Sizzly Slide (LGPE move)
	learnset 32, MOONBLAST ; Boil
	learnset 33, SMOKESCREEN_FLASH ; Smog → new move
	learnset 34, SCALD ; Scorching Sands (TM move)
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 37, FLAMETHROWER ; Lava Plume → new move
	learnset 39, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, FLARE_BLITZ_WAVE_CRASH
	learnset 49, EXTREMESPEED ; Superpower

	evos_attacks Porygon
	evo_data EVOLVE_TRADE, UPGRADE, PORYGON2
	learnset 1, TACKLE_SCRATCH
	learnset 1, TELEPORT ; Sharpen → RBY TM move
	learnset 7, PSYBEAM
	learnset 12, AGILITY_ROCK_POLISH
	learnset 18, FRESH_SNACK_RECOVER
	learnset 20, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, GROWTH_WORK_UP ; Magnet Rise → new move
	learnset 24, TAILWIND ; Magnet Rise
	learnset 26, AURORA_BEAM ; Signal Beam → new move
	learnset 28, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 29, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 31, SHOCKWAVE
	learnset 34, THUNDER_WAVE_GLARE_STUN_SPORE ; Recycle → TM move
	learnset 37, PSYSHOCK
	learnset 38, TRI_ATTACK
	learnset 40, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Discharge → event move
	learnset 45, THUNDERBOLT ; Lock-On → TM move
	learnset 47, ICE_BEAM
	learnset 56, MIRROR_COAT ; Magic Coat → new move
	learnset 62, ZAP_CANNON_LIGHT_OF_RUIN

	evos_attacks Omanyte
	evo_data EVOLVE_LEVEL, 36, OMASTAR
	learnset 1, WRAP ; Constrict → similar move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 7, BITE
	learnset 10, WATER_GUN
	learnset 16, ROCK_THROW_VINE_WHIP ; Rollout → event move
	learnset 19, LEER
	learnset 25, ROLLOUT ; Mud Shot → Rollout
	learnset 28, BUBBLE_BEAM ; Brine → egg move
	learnset 31, PROTECT
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 34, DIG_PHANTOM_FORCE_DIVE
	learnset 36, VENOSHOCK ; Gravel Storm (new move)
	learnset 38, AURORA_BEAM ; Tickle → egg move
	learnset 40, ROCK_BLAST
	learnset 42, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 44, EARTH_POWER
	learnset 48, SHELL_SMASH
	learnset 51, HYDRO_PUMP_ARMOR_CANNON
	learnset 55, POWER_GEM ; new move

	evos_attacks Omastar
	learnset 1, WRAP ; Constrict → similar move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 1, ICICLE_SPEAR ; Spike Cannon → new move ; evolution move
	learnset 7, BITE
	learnset 10, WATER_GUN
	learnset 16, ROCK_THROW_VINE_WHIP ; Rollout → event move
	learnset 19, LEER
	learnset 25, ROLLOUT ; Mud Shot → Rollout
	learnset 28, BUBBLE_BEAM ; Brine → egg move
	learnset 34, PROTECT
	learnset 37, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 37, DIG_PHANTOM_FORCE_DIVE
	learnset 41, VENOSHOCK ; Gravel Storm (new move)
	learnset 45, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 48, SPIKES ; Tickle → new move
	learnset 52, ROCK_BLAST
	learnset 55, EARTH_POWER
	learnset 60, SHELL_SMASH
	learnset 64, HYDRO_PUMP_ARMOR_CANNON
	learnset 68, POWER_GEM ; new move

	evos_attacks Kabuto
	evo_data EVOLVE_LEVEL, 36, KABUTOPS
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 6, ABSORB
	learnset 11, MUD_SLAP_TWIN_BEAM ; Leer → GSC TM move
	learnset 16, ROCK_THROW_VINE_WHIP ; Mud Shot → Rock Throw (event move)
	learnset 21, LEER ; Sand Attack → Leer
	learnset 26, ENDURE
	learnset 31, AQUA_JET
	learnset 34, SPARK ; Cross Poison
	learnset 36, MEGA_DRAIN
	learnset 36, CEASELESS_EDGE_STONE_AXE
	learnset 40, SCREECH ; Metal Sound → similar move
	learnset 42, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 44, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 46, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 48, GIGA_DRAIN_PARABOLIC_CHARGE ; Wring Out → TM move
	learnset 56, IRON_HEAD_HYPER_FANG ; new move
	learnset 60, SHELL_SMASH ; new move

	evos_attacks Kabutops
	learnset 1, SLASH ; evolution move
	learnset 1, LOW_KICK ; HGSS tutor move
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 6, ABSORB
	learnset 11, MUD_SLAP_TWIN_BEAM ; Leer → GSC TM move
	learnset 16, ROCK_THROW_VINE_WHIP ; Mud Shot → Rock Throw (event move)
	learnset 21, LEER ; Sand Attack → Leer
	learnset 26, ENDURE
	learnset 31, AQUA_JET
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 36, MEGA_DRAIN
	learnset 40, PSYCHO_CUT
	learnset 44, SPARK ; Cross Poison
	learnset 48, SCREECH ; Metal Sound → similar move
	learnset 50, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 52, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 56, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 58, CEASELESS_EDGE_STONE_AXE
	learnset 60, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Wring Out → LGPE move
	learnset 64, NIGHT_SLASH
	learnset 68, SHELL_SMASH ; new move

	evos_attacks Aerodactyl
	learnset 1, DRAGON_RAGE ; RBY TM move
	learnset 1, DRAGONBREATH ; GSC TM move
	learnset 1, WING_ATTACK
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, BITE
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 9, ROAR_SPELLBIND
	learnset 13, ROCK_THROW_VINE_WHIP ; LGPE move
	learnset 17, AGILITY_ROCK_POLISH
	learnset 21, ACID ; Air Cutter
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 30, TAUNT
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, CRUNCH
	learnset 37, TAILWIND ; new move
	learnset 41, BODY_SLAM
	learnset 45, PSYCHO_CUT ; Psychic Fangs
	learnset 49, BRAVE_BIRD ; Sky Drop → new move
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Wyvern Cry
	learnset 57, IRON_HEAD_HYPER_FANG
	learnset 65, HYPER_BEAM
	learnset 73, ROCK_SLIDE
	learnset 81, GIGA_IMPACT

	evos_attacks Snorlax
	learnset 1, TACKLE_SCRATCH
	learnset 1, WING_ATTACK ; Covet
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 9, AMNESIA
	learnset 12, LICK
	learnset 17, RAGE ; Chip Away → RBY TM move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, BODY_SLAM
	learnset 28, REST
	learnset 33, SLEEP_TALK
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, ROLLOUT
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, OUTRAGE ; Block → HGSS tutor move
	learnset 44, BELLY_DRUM
	learnset 49, CRUNCH
	learnset 50, CLOSE_COMBAT ; Heavy Slam → new move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 57, GIGA_IMPACT
	learnset 64, DOUBLE_EDGE

	evos_attacks ArticunoPlain
	learnset 1, GUST
	learnset 1, EMBER ; Powder Snow
	learnset 1, LEER ; LGPE move
	learnset 8, ICE_SHARD_BULLET_PUNCH ; Mist → Ice Shard
	learnset 8, ICY_WIND
	learnset 15, SAFEGUARD ; Ice Shard → new move
	learnset 18, CHARM ; Feather Dance
	learnset 20, BUG_BITE ; Pluck (TM move)
	learnset 22, EXTRASENSORY ; Mind Reader → event move
	learnset 25, ACID ; Air Cutter
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 30, TAILWIND ; new move
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, FLAMETHROWER ; Freeze-Dry
	learnset 36, AGILITY_ROCK_POLISH
	learnset 39, DRAINING_KISS ; Storm Front
	learnset 40, CAPTIVATE
	learnset 43, ICE_BEAM
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, AIR_SLASH ; Reflect → new move
	learnset 57, HAIL
	learnset 60, FORESIGHT ; Aurora Veil; new move
	learnset 64, REFLECT ; Tailwind → Reflect
	learnset 71, BLIZZARD
	learnset 78, BRAVE_BIRD ; Sheer Cold → new move
	learnset 85, ROOST
	learnset 92, HURRICANE
	learnset 99, PETAL_DANCE_AEROBLAST ; Aeroblast

	evos_attacks ArticunoGalarian
	learnset 1, GUST
	learnset 1, CONFUSION
	learnset 1, LEER ; LGPE move
	learnset 8, SAFEGUARD ; Psycho Shift → new move
	learnset 15, SING_HYPNOSIS_SPORE
	learnset 18, CHARM ; Feather Dance
	learnset 22, EXTRASENSORY ; Mind Reader → event move
	learnset 25, ACID ; Air Cutter
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 30, TAILWIND ; new move
	learnset 36, AGILITY_ROCK_POLISH
	learnset 36, PSYCHO_CUT
	learnset 39, PSYSHOCK
	learnset 43, STRANGE_STEAM ; Freezing Glare
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, AIR_SLASH ; Reflect → new move
	learnset 57, DREAM_EATER
	learnset 64, REFLECT ; Tailwind → Reflect
	learnset 71, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 78, BRAVE_BIRD ; Sheer Cold → TR move
	learnset 85, FRESH_SNACK_RECOVER
	learnset 92, HURRICANE
	learnset 99, PETAL_DANCE_AEROBLAST ; Aeroblast

	evos_attacks ZapdosPlain
	learnset 1, PECK
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; LGPE move
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, PROTECT ; Detect → similar move
	learnset 18, CHARM ; Feather Dance
	learnset 20, BUG_BITE ; Pluck
	learnset 22, EXTRASENSORY ; Pluck → event move
	learnset 25, ACID ; Air Cutter
	learnset 27, SHOCKWAVE
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, DREAM_EATER ; Crystal Bolt
	learnset 36, AGILITY_ROCK_POLISH ; Charge → Agility
	learnset 39, DRAINING_KISS ; Storm Front
	learnset 40, SIGNAL_BEAM
	learnset 43, THUNDERBOLT ; Agility → TM move
	learnset 44, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 47, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Discharge → Drill Peck
	learnset 57, RAIN_DANCE
	learnset 60, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 64, LIGHT_SCREEN
	learnset 71, THUNDER ; Drill Peck → Thunder
	learnset 78, BRAVE_BIRD ; Thunder → new move
	learnset 85, ROOST
	learnset 92, HURRICANE ; Zap Cannon → new move
	learnset 99, ZAP_CANNON_LIGHT_OF_RUIN

	evos_attacks ZapdosGalarian
	learnset 1, PECK
	learnset 1, LOW_KICK ; Rock Smash → TR move
	learnset 1, LEER ; LGPE move
	learnset 8, FOCUS_ENERGY
	learnset 15, PROTECT ; Detect → similar move
	learnset 18, CHARM ; Feather Dance
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, BUG_BITE ; Pluck
	learnset 22, COUNTER ; Pluck → Counter
	learnset 25, ACID ; Air Cutter
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, AGILITY_ROCK_POLISH ; Charge → Agility
	learnset 40, TAUNT
	learnset 43, ROCK_SMASH ; Agility → Rock Smash/Brick Break
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Discharge → Drill Peck
	learnset 57, BULK_UP
	learnset 64, LIGHT_SCREEN
	learnset 64, PLAY_ROUGH ; Thunder Kick (Thunderous Kick)
	learnset 71, CLOSE_COMBAT
	learnset 75, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 78, BRAVE_BIRD ; Counter → TR move
	learnset 85, HI_JUMP_KICK ; Quick Guard → new move
	learnset 92, HURRICANE
	learnset 99, REVERSAL

	evos_attacks MoltresPlain
	learnset 1, WING_ATTACK
	learnset 1, EMBER
	learnset 1, LEER ; LGPE move
	learnset 8, FIRE_SPIN_INFESTATION
	learnset 15, SAFEGUARD ; Agility → Safeguard
	learnset 18, CHARM ; Feather Dance
	learnset 20, BUG_BITE ; Pluck (TM move)
	learnset 22, EXTRASENSORY ; Endure → event move
	learnset 25, ACID ; Air Cutter
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, MOONBLAST ; Boil
	learnset 36, AGILITY_ROCK_POLISH ; Flamethrower → Agility
	learnset 39, DRAINING_KISS ; Storm Front
	learnset 40, CAPTIVATE
	learnset 41, SCALD ; Scorching Sands (TM move)
	learnset 43, FLAMETHROWER ; Safeguard → Flamethrower
	learnset 46, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 47, MYSTIC_FIRE
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, AIR_SLASH
	learnset 54, HEALINGLIGHT ; new move
	learnset 57, SUNNY_DAY
	learnset 64, WILL_O_WISP ; Heat Wave → event move
	learnset 71, FIRE_BLAST ; Solar Beam → TM move
	learnset 78, BRAVE_BIRD ; Sky Attack → new move
	learnset 85, ROOST
	learnset 92, HURRICANE
	learnset 99, SOLAR_BEAM

	evos_attacks MoltresGalarian
	learnset 1, GUST
	learnset 1, PURSUIT ; Payback → new move
	learnset 1, LEER
	learnset 8, FEINT_ATTACK ; new move
	learnset 15, SAFEGUARD
	learnset 18, CHARM ; Feather Dance
	learnset 22, WING_ATTACK
	learnset 25, ACID ; Air Cutter
	learnset 29, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 32, SHELL_SMASH ; Grudge
	learnset 36, AGILITY_ROCK_POLISH ; Flamethrower → Agility
	learnset 36, AIR_SLASH
	learnset 40, TAUNT
	learnset 43, SUCKER_PUNCH
	learnset 46, POWER_GEM ; Fiery Wrath
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 50, NASTY_PLOT
	learnset 54, HEALINGLIGHT ; new move
	learnset 54, HURRICANE
	learnset 71, HEX ; Nasty Plot → TR move
	learnset 78, BRAVE_BIRD ; Sky Attack → new move
	learnset 85, PAIN_SPLIT ; Memento → new move
	learnset 99, NIGHT_SLASH ; new move

	evos_attacks Dratini
	evo_data EVOLVE_LEVEL, 30, DRAGONAIR
	learnset 1, WRAP
	learnset 1, LEER
	learnset 5, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 10, WHIRLPOOL
	learnset 13, AQUA_JET ; Twister → egg move
	learnset 15, DRAGON_RAGE
	learnset 21, HEADBUTT ; Slam → tutor move
	learnset 25, AGILITY_ROCK_POLISH
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, HI_JUMP_KICK ; Dragon Tail
	learnset 35, AQUA_TAIL
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 41, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Dragon Rush → event move
	learnset 43, DIZZY_PUNCH ; Dragon Rush
	learnset 45, SAFEGUARD
	learnset 51, DRAGON_DANCE
	learnset 55, OUTRAGE
	learnset 61, HYPER_BEAM

	evos_attacks Dragonair
	evo_data EVOLVE_LEVEL, 55, DRAGONITE
	learnset 1, WRAP
	learnset 1, LEER
	learnset 5, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 10, WHIRLPOOL
	learnset 11, AQUA_JET ; Twister → egg move
	learnset 15, DRAGON_RAGE
	learnset 21, HEADBUTT ; Slam → tutor move
	learnset 25, AGILITY_ROCK_POLISH
	learnset 33, HI_JUMP_KICK ; Dragon Tail
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 39, AQUA_TAIL
	learnset 47, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Dragon Rush → event move
	learnset 50, DIZZY_PUNCH ; Dragon Rush
	learnset 53, SAFEGUARD
	learnset 61, DRAGON_DANCE
	learnset 67, OUTRAGE
	learnset 75, HYPER_BEAM

	evos_attacks Dragonite
	learnset 1, HURRICANE
	learnset 1, CLOSE_COMBAT
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 1, THUNDERPUNCH_THUNDER_FANG
	learnset 1, ROOST
	learnset 1, WRAP
	learnset 1, LEER
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, WING_ATTACK ; evolution move
	learnset 5, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 10, WHIRLPOOL
	learnset 11, AQUA_JET ; Twister → egg move
	learnset 15, DRAGON_RAGE
	learnset 21, HEADBUTT ; Slam → tutor move
	learnset 25, AGILITY_ROCK_POLISH
	learnset 33, HI_JUMP_KICK ; Dragon Tail
	learnset 38, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 39, AQUA_TAIL
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 47, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Dragon Rush → event move
	learnset 50, DIZZY_PUNCH ; Dragon Rush
	learnset 53, SAFEGUARD
	learnset 55, ACID ; Air Cutter
	learnset 57, TAILWIND ; new move
	learnset 58, MINIMIZE ; Defog (new move)
	learnset 59, VENOSHOCK ; Gravel Storm (new move)
	learnset 61, DRAGON_DANCE
	learnset 64, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 67, OUTRAGE
	learnset 71, OVERHEAT_LEAF_DRACO
	learnset 75, HYPER_BEAM
	learnset 81, HURRICANE

	evos_attacks Mewtwo
	learnset 1, TELEPORT ; Psywave → RBY TM move
	learnset 1, AGILITY_ROCK_POLISH ; Sw/Sh move
	learnset 1, FOCUS_ENERGY ; Laser Focus → similar move
	learnset 1, CONFUSION
	learnset 1, DISABLE
	learnset 1, DRAGON_RAGE ; Psywave
	learnset 10, SAFEGUARD
	learnset 10, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 16, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 19, SWIFT
	learnset 23, PSYCHO_CUT
	learnset 28, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, SHELL_SMASH ; Grudge
	learnset 37, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Psych Up → Barrier
	learnset 41, PSYSHOCK
	learnset 46, FRESH_SNACK_RECOVER
	learnset 55, PSYCHIC_M
	learnset 60, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 64, POWER_GEM ; Barrier → SV TM move
	learnset 73, AURA_SPHERE
	learnset 82, AMNESIA
	learnset 91, NASTY_PLOT ; Mist → Mew move

	evos_attacks Mew
	learnset 1, SKETCH ; Reflect Type → new move
	learnset 1, TELEPORT ; event move
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, CONFUSION ; LGPE move
	learnset 10, HEADBUTT ; Mega Punch → TM move
	learnset 20, METRO_TRANSFORM
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 25, CAPTIVATE
	learnset 30, PSYCHIC_M
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, PSYSHOCK
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 40, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 43, DRAINING_KISS ; Storm Front
	learnset 45, BUG_BITE ; Flip Turn (TM move)
	learnset 48, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 50, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 60, BATON_PASS ; Amnesia → Baton Pass
	learnset 65, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 70, SAFEGUARD ; Me First → Mewtwo move
	learnset 80, AMNESIA ; Baton Pass → Amnesia
	learnset 90, NASTY_PLOT
	learnset 95, SUPER_FANG ; Solar Blade (TM move)
	learnset 100, AURA_SPHERE

	evos_attacks Chikorita
	evo_data EVOLVE_LEVEL, 16, BAYLEEF
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, RAZOR_LEAF
	learnset 9, POISONPOWDER_POISON_GAS
	learnset 12, HEALINGLIGHT ; Synthesis → similar move
	learnset 14, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 17, REFLECT
	learnset 17, LIGHT_SCREEN
	learnset 20, DISARM_VOICE ; Magical Leaf → new move
	learnset 23, ENERGY_BALL ; Natural Gift → tutor move
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Sweet Scent → HGSS tutor move
	learnset 31, GROWTH_WORK_UP ; Light Screen → new move
	learnset 34, BODY_SLAM
	learnset 37, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 39, SAFEGUARD
	learnset 42, PLAY_ROUGH ; Aromatherapy → new move
	learnset 45, SOLAR_BEAM
	learnset 48, HEAL_BELL ; Aromatherapy
	learnset 51, OUTRAGE ; HGSS tutor move
	learnset 53, OVERHEAT_LEAF_DRACO
	learnset 56, MOONBLAST ; new move
	learnset 61, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Bayleef
	evo_data EVOLVE_LEVEL, 32, MEGANIUM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, RAZOR_LEAF
	learnset 9, POISONPOWDER_POISON_GAS
	learnset 12, HEALINGLIGHT ; Synthesis → similar move
	learnset 14, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 18, REFLECT
	learnset 18, LIGHT_SCREEN
	learnset 22, DISARM_VOICE ; Magical Leaf → new move
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, ENERGY_BALL ; Natural Gift → tutor move
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Sweet Scent → HGSS tutor move
	learnset 36, GROWTH_WORK_UP ; Light Screen → new move
	learnset 40, BODY_SLAM
	learnset 42, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 43, SAFEGUARD
	learnset 47, PLAY_ROUGH ; Aromatherapy → new move
	learnset 51, SOLAR_BEAM
	learnset 54, HEAL_BELL ; Aromatherapy
	learnset 58, OUTRAGE ; HGSS tutor move
	learnset 60, OVERHEAT_LEAF_DRACO
	learnset 64, MOONBLAST ; new move
	learnset 69, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Meganium
	learnset 1, PETAL_DANCE_AEROBLAST ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, RAZOR_LEAF
	learnset 9, POISONPOWDER_POISON_GAS
	learnset 12, HEALINGLIGHT ; Synthesis → similar move
	learnset 14, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 18, REFLECT
	learnset 18, LIGHT_SCREEN
	learnset 22, DISARM_VOICE ; Magical Leaf → new move
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, ENERGY_BALL ; Natural Gift → tutor move
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Sweet Scent → HGSS tutor move
	learnset 40, GROWTH_WORK_UP ; Light Screen → new move
	learnset 44, EARTH_POWER ; Light Screen → new move
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 46, BODY_SLAM
	learnset 48, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 50, SAFEGUARD
	learnset 56, PLAY_ROUGH ; Aromatherapy → new move
	learnset 62, SOLAR_BEAM
	learnset 66, HEAL_BELL ; Aromatherapy
	learnset 72, OUTRAGE ; HGSS tutor move
	learnset 76, OVERHEAT_LEAF_DRACO
	learnset 80, MOONBLAST ; new move
	learnset 85, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Cyndaquil
	evo_data EVOLVE_LEVEL, 14, QUILAVA
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 5, SMOKESCREEN_FLASH
	learnset 8, EMBER
	learnset 13, QUICK_ATTACK
	learnset 19, FLAME_CHARGE_ESPER_WING ; Flame Wheel → Defense Curl
	learnset 22, DEFENSE_CURL_WITHDRAW_HARDEN ; Defense Curl → Flame Charge
	learnset 28, DIG_PHANTOM_FORCE_DIVE ; Flame Charge → TM move
	learnset 31, SWIFT
	learnset 37, REVERSAL ; Lava Plume → egg move
	learnset 40, FLAMETHROWER
	learnset 43, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, EARTH_POWER ; Inferno → new move
	learnset 49, ROLLOUT
	learnset 55, DOUBLE_EDGE
	learnset 58, EARTHQUAKE ; Burn Up → TM move
	learnset 64, FLARE_BLITZ_WAVE_CRASH ; Eruption → egg move

	evos_attacks Quilava
	evo_data EVOLVE_LEVEL, 36, TYPHLOSION
	evo_data EVOLVE_ITEM, DUSK_STONE, TYPHLOSION, HISUIAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, SMOKESCREEN_FLASH
	learnset 10, EMBER
	learnset 13, QUICK_ATTACK
	learnset 20, FLAME_CHARGE_ESPER_WING ; Flame Wheel → Defense Curl
	learnset 22, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 24, FIRE_PUNCH_FIRE_FANG ; Defense Curl → Flame Charge
	learnset 31, SWIFT
	learnset 35, DIG_PHANTOM_FORCE_DIVE ; Flame Charge → TM move
	learnset 42, REVERSAL ; Lava Plume → egg move
	learnset 46, FLAMETHROWER
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 53, EARTH_POWER ; Inferno → new move
	learnset 57, ROLLOUT
	learnset 64, DOUBLE_EDGE
	learnset 68, EARTHQUAKE ; Burn Up → TM move
	learnset 75, FLARE_BLITZ_WAVE_CRASH ; Eruption → egg move

	evos_attacks TyphlosionPlain
	learnset 1, FIRE_PUNCH_FIRE_FANG ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, SMOKESCREEN_FLASH
	learnset 10, EMBER
	learnset 13, QUICK_ATTACK
	learnset 20, DEFENSE_CURL_WITHDRAW_HARDEN ; Flame Wheel → Defense Curl
	learnset 24, FLAME_CHARGE_ESPER_WING ; Defense Curl → Flame Charge
	learnset 31, SWIFT
	learnset 35, DIG_PHANTOM_FORCE_DIVE ; Flame Charge → TM move
	learnset 37, SCALD ; Scorching Sands (TM move)
	learnset 39, THUNDERPUNCH_THUNDER_FANG
	learnset 41, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 43, REVERSAL ; Lava Plume → egg move
	learnset 48, FLAMETHROWER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, EARTH_POWER ; Inferno → new move
	learnset 61, ROLLOUT
	learnset 69, DOUBLE_EDGE
	learnset 74, EARTHQUAKE ; Burn Up → TM move
	learnset 81, FLARE_BLITZ_WAVE_CRASH ; Eruption → egg move
	learnset 88, OVERHEAT_LEAF_DRACO

	evos_attacks TyphlosionHisuian
	learnset 1, SHADOW_CLAW ; evolution move
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, SMOKESCREEN_FLASH
	learnset 10, EMBER
	learnset 13, QUICK_ATTACK
	learnset 20, DEFENSE_CURL_WITHDRAW_HARDEN ; Flame Wheel → Defense Curl
	learnset 24, FLAME_CHARGE_ESPER_WING ; Defense Curl → Flame Charge
	learnset 31, SWIFT
	learnset 32, SHELL_SMASH ; Grudge
	learnset 35, HEX
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, THUNDERPUNCH_THUNDER_FANG
	learnset 41, INFERNAL_PARADE_BITTER_MALICE
	learnset 43, WILL_O_WISP ; Lava Plume → TM move
	learnset 45, DAZZLE ; Séance
	learnset 48, FLAMETHROWER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, SHADOW_BALL
	learnset 61, ROLLOUT
	learnset 69, DOUBLE_EDGE
	learnset 74, DARK_PULSE ; Infernal Parade → new move
	learnset 81, FLARE_BLITZ_WAVE_CRASH ; Eruption → egg move

	evos_attacks Totodile
	evo_data EVOLVE_LEVEL, 18, CROCONAW
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, WATER_GUN
	learnset 8, BITE
	learnset 13, RAGE
	learnset 15, SCARY_FACE_STRING_SHOT
	learnset 18, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 20, METAL_CLAW ; Ice Fang → egg move
	learnset 22, REVERSAL ; Flail → similar move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 27, AGILITY_ROCK_POLISH ; Feraligatr move
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 29, CRUNCH
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 36, SLASH
	learnset 41, SCREECH
	learnset 43, THRASH
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 48, AQUA_TAIL
	learnset 50, CLOSE_COMBAT
	learnset 52, DRAGON_DANCE
	learnset 54, EXTREMESPEED ; Superpower
	learnset 56, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Croconaw
	evo_data EVOLVE_LEVEL, 30, FERALIGATR
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 6, WATER_GUN
	learnset 8, RAGE
	learnset 13, BITE
	learnset 15, SCARY_FACE_STRING_SHOT
	learnset 19, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 21, METAL_CLAW ; Ice Fang → egg move
	learnset 24, REVERSAL ; Flail → similar move
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, AGILITY_ROCK_POLISH ; Feraligatr move
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, CRUNCH
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 39, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 42, SLASH
	learnset 45, PSYCHO_CUT ; Psychic Fangs
	learnset 48, SCREECH
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 51, THRASH
	learnset 57, AQUA_TAIL
	learnset 60, CLOSE_COMBAT
	learnset 63, DRAGON_DANCE
	learnset 64, EXTREMESPEED ; Superpower
	learnset 66, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Feraligatr
	learnset 1, NIGHT_SLASH ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 6, WATER_GUN
	learnset 8, RAGE
	learnset 13, BITE
	learnset 15, SCARY_FACE_STRING_SHOT
	learnset 19, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 21, METAL_CLAW ; Ice Fang → egg move
	learnset 24, REVERSAL ; Flail → similar move
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 32, AGILITY_ROCK_POLISH
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 37, CRUNCH
	learnset 38, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 45, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 47, PSYCHO_CUT ; Psychic Fangs
	learnset 50, SLASH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, SCREECH
	learnset 62, THRASH
	learnset 68, OUTRAGE ; HGSS tutor move
	learnset 73, AQUA_TAIL
	learnset 78, CLOSE_COMBAT
	learnset 80, EXTREMESPEED ; Superpower
	learnset 81, DRAGON_DANCE
	learnset 84, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Sentret
	evo_data EVOLVE_LEVEL, 15, FURRET
	learnset 1, TACKLE_SCRATCH
	learnset 1, FORESIGHT
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 7, QUICK_ATTACK
	learnset 11, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 13, DIZZY_PUNCH
	learnset 16, HEADBUTT ; Helping Hand → event move
	learnset 19, SUPER_FANG ; Follow Me → HGSS tutor move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, REST
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 30, BODY_SLAM
	learnset 31, SUCKER_PUNCH
	learnset 33, KNOCK_OFF
	learnset 34, BULK_UP ; Coil
	learnset 36, AMNESIA
	learnset 39, BATON_PASS
	learnset 40, EXTREMESPEED
	learnset 42, SLASH ; Me First → egg move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, DOUBLE_EDGE
	learnset 47, HYPER_VOICE

	evos_attacks Furret
	learnset 1, DIZZY_PUNCH
	learnset 1, TACKLE_SCRATCH
	learnset 1, FORESIGHT
	learnset 1, AGILITY_ROCK_POLISH ; evolution move
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 7, QUICK_ATTACK
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 15, DIZZY_PUNCH
	learnset 17, HEADBUTT ; Helping Hand → event move
	learnset 21, SUPER_FANG ; Follow Me → HGSS tutor move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 32, REST
	learnset 33, BODY_SLAM
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, SUCKER_PUNCH
	learnset 36, KNOCK_OFF
	learnset 39, BULK_UP ; Coil
	learnset 42, AMNESIA
	learnset 45, EXTREMESPEED
	learnset 46, BATON_PASS
	learnset 50, SLASH ; Me First → egg move
	learnset 50, DOUBLE_EDGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, HYPER_VOICE
	learnset 65, IRON_TAIL

	evos_attacks Hoothoot
	evo_data EVOLVE_LEVEL, 20, NOCTOWL
	learnset 1, PECK
	learnset 1, GROWL
	learnset 1, FORESIGHT
	learnset 4, SING_HYPNOSIS_SPORE
	learnset 7, GUST
	learnset 10, CONFUSION
	learnset 13, SEISMIC_TOSS_NIGHT_SHADE ; Echoed Voice → event move
	learnset 15, MINIMIZE ; Defog (new move)
	learnset 16, ZEN_HEADBUTT
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, HEX ; Psycho Shift → new move
	learnset 22, WING_ATTACK ; Extrasensory → egg move
	learnset 24, ACID ; Air Cutter
	learnset 25, BODY_SLAM
	learnset 26, CHARM ; Feather Dance
	learnset 28, REFLECT
	learnset 31, AIR_SLASH
	learnset 32, SHELL_SMASH ; Grudge
	learnset 34, EXTRASENSORY ; Uproar → Extrasensory
	learnset 37, ROOST
	learnset 40, HYPER_VOICE ; Moonblast → tutor move
	learnset 43, MOONBLAST ; Synchronoise → Moonblast
	learnset 46, DREAM_EATER
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 53, NASTY_PLOT

	evos_attacks Noctowl
	learnset 1, DREAM_EATER
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, FORESIGHT
	learnset 4, SING_HYPNOSIS_SPORE
	learnset 7, PECK
	learnset 7, GUST
	learnset 10, CONFUSION
	learnset 13, SEISMIC_TOSS_NIGHT_SHADE ; Echoed Voice → event move
	learnset 15, MINIMIZE ; Defog (new move)
	learnset 16, ZEN_HEADBUTT
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, HEX ; Psycho Shift → new move
	learnset 23, WING_ATTACK ; Extrasensory → egg move
	learnset 25, ACID ; Air Cutter
	learnset 27, BODY_SLAM
	learnset 29, CHARM ; Feather Dance
	learnset 31, REFLECT
	learnset 32, SHELL_SMASH ; Grudge
	learnset 35, AIR_SLASH
	learnset 37, FLAME_CHARGE_ESPER_WING
	learnset 39, EXTRASENSORY ; Uproar → Extrasensory
	learnset 41, DAZZLE ; Séance
	learnset 43, ROOST
	learnset 45, DARK_PULSE
	learnset 47, HYPER_VOICE ; Moonblast → tutor move
	learnset 49, PSYSHOCK ; Night Daze (non-canon)
	learnset 51, MOONBLAST ; Synchronoise → Moonblast
	learnset 55, DREAM_EATER
	learnset 58, NASTY_PLOT
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Ledyba
	evo_data EVOLVE_LEVEL, 18, LEDIAN
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 1, BUG_BITE
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 8, SWIFT
	learnset 12, LIGHT_SCREEN
	learnset 12, REFLECT
	learnset 12, SAFEGUARD
	learnset 15, SHADOW_SNEAK_MACH_PUNCH
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 19, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Silver Wind → event move
	learnset 19, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 21, ACID ; Air Cutter
	learnset 22, DIZZY_PUNCH ; Comet Punch → new move
	learnset 24, TAILWIND ; new move
	learnset 26, BATON_PASS
	learnset 29, AGILITY_ROCK_POLISH
	learnset 33, BUG_BUZZ
	learnset 36, AIR_SLASH
	learnset 40, DOUBLE_EDGE
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Ledian
	learnset 1, SWORDS_DANCE ; evolution move
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 1, BUG_BITE
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 8, SWIFT
	learnset 12, LIGHT_SCREEN
	learnset 12, REFLECT
	learnset 12, SAFEGUARD
	learnset 15, SHADOW_SNEAK_MACH_PUNCH
	learnset 17, FIRE_SPIN_INFESTATION ; new move
	learnset 20, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Silver Wind → event move
	learnset 20, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 22, ACID ; Air Cutter
	learnset 24, DIZZY_PUNCH ; Comet Punch → new move
	learnset 24, FIRE_PUNCH_FIRE_FANG ; Comet Punch → new move
	learnset 24, ICE_PUNCH_ICE_FANG ; Comet Punch → new move
	learnset 24, THUNDERPUNCH_THUNDER_FANG ; Comet Punch → new move
	learnset 27, TAILWIND ; new move
	learnset 29, BATON_PASS
	learnset 33, AGILITY_ROCK_POLISH
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, DRAGON_PULSE_POLLEN_PUFF ; Pollen Puff (non-canon)
	learnset 38, BUG_BUZZ
	learnset 42, AIR_SLASH
	learnset 47, DOUBLE_EDGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Victory Dance
	learnset 58, DRAIN_PUNCH

	evos_attacks Spinarak
	evo_data EVOLVE_LEVEL, 20, ARIADOS
	learnset 1, POISON_STING
	learnset 1, BUG_BITE
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, WRAP ; Constrict → similar move
	learnset 5, ABSORB
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE ; Infestation → new move
	learnset 9, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, MEAN_LOOK_SPIDER_WEB ; Spider Web
	learnset 14, GROWTH_WORK_UP ; Shadow Sneak → event move
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, FELL_STINGER
	learnset 19, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 22, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 26, SUCKER_PUNCH
	learnset 28, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, FOUL_PLAY ; tutor move
	learnset 31, SPARK ; Cross Poison
	learnset 33, AGILITY_ROCK_POLISH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, DOUBLE_SLAP_PIN_MISSILE
	learnset 40, PSYCHIC_M
	learnset 43, POISON_JAB
	learnset 45, STICKY_WEB
	learnset 47, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Cross Poison → TM move
	learnset 50, FEINT_ATTACK ; Sticky Web → new move

	evos_attacks Ariados
	learnset 1, BUG_BITE ; evolution move
	learnset 1, FOCUS_ENERGY
	learnset 1, POISON_STING
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, WRAP ; Constrict → similar move
	learnset 5, ABSORB
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE ; Infestation → new move
	learnset 9, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, MEAN_LOOK_SPIDER_WEB ; Spider Web
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 17, FELL_STINGER
	learnset 19, GROWTH_WORK_UP ; Shadow Sneak → event move
	learnset 19, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, SUCKER_PUNCH
	learnset 29, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 32, FOUL_PLAY ; tutor move
	learnset 34, SPARK ; Cross Poison
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, AGILITY_ROCK_POLISH
	learnset 41, DOUBLE_SLAP_PIN_MISSILE
	learnset 46, PSYCHIC_M
	learnset 50, POISON_JAB
	learnset 53, STICKY_WEB
	learnset 55, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Cross Poison → TM move
	learnset 58, FEINT_ATTACK ; Sticky Web → new move

	evos_attacks Crobat
	learnset 1, X_SCISSOR ; evolution move
	learnset 1, SCREECH
	learnset 1, ABSORB
	learnset 1, CRUNCH ; LGPE move
	learnset 1, ABSORB
	learnset 1, GUST
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 11, BITE
	learnset 15, POISON_FANG
	learnset 17, WING_ATTACK
	learnset 18, BUG_BITE ; Pluck (TM move)
	learnset 19, SING_HYPNOSIS_SPORE ; new move
	learnset 19, ACID ; Air Cutter
	learnset 21, TAUNT
	learnset 23, SWIFT
	learnset 25, SUPER_FANG ; Poison Fang → HGSS tutor move
	learnset 27, MEAN_LOOK_SPIDER_WEB
	learnset 29, SPARK ; Cross Poison
	learnset 30, IRON_HEAD_HYPER_FANG
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, POISON_JAB
	learnset 40, HAZE
	learnset 41, MINIMIZE ; Defog (new move)
	learnset 43, TAILWIND ; new move
	learnset 46, VENOSHOCK
	learnset 50, AIR_SLASH
	learnset 52, CRUNCH
	learnset 57, PURSUIT ; Quick Guard → egg move
	learnset 60, NASTY_PLOT
	learnset 61, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 65, BRAVE_BIRD

	evos_attacks Chinchou
	evo_data EVOLVE_LEVEL, 27, LANTURN
	learnset 1, WATER_GUN ; Bubble → Water Gun
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 6, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 9, THUNDERSHOCK ; Electro Ball → new move
	learnset 12, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 20, WATER_PULSE ; Bubble Beam → TM move
	learnset 23, SPARK
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 26, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 28, PSYBEAM ; Signal Beam → egg move
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 28, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 30, SHOCKWAVE ; Signal Beam → egg move
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 31, REVERSAL ; Flail → similar move
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, DAZZLE
	learnset 34, THUNDERBOLT ; Discharge → TM move
	learnset 36, DRAINING_KISS ; Storm Front
	learnset 39, BODY_SLAM
	learnset 42, FRESH_SNACK_RECOVER ; Aqua Ring → similar move
	learnset 45, ICE_BEAM ; Hydro Pump → TM move
	learnset 47, HYDRO_PUMP_ARMOR_CANNON ; Ion Deluge → Hydro Pump
	learnset 50, LIGHT_SCREEN ; Charge → event move
	learnset 54, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Tail Glow; new move

	evos_attacks Lanturn
	learnset 1, WATER_GUN ; Bubble → Water Gun
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, CAPTIVATE ; Eerie Impulse
	learnset 6, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 9, THUNDERSHOCK ; Electro Ball → new move
	learnset 12, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 20, WATER_PULSE ; Bubble Beam → TM move
	learnset 23, SPARK
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 26, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 28, PSYBEAM ; Signal Beam → egg move
	learnset 30, SHOCKWAVE ; Signal Beam → egg move
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, REVERSAL ; Flail → similar move
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 35, DAZZLE
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, THUNDERBOLT ; Discharge → TM move
	learnset 40, DRAINING_KISS ; Storm Front
	learnset 43, BODY_SLAM
	learnset 47, FRESH_SNACK_RECOVER ; Aqua Ring → similar move
	learnset 51, ICE_BEAM ; Hydro Pump → TM move
	learnset 54, HYDRO_PUMP_ARMOR_CANNON ; Ion Deluge → Hydro Pump
	learnset 58, LIGHT_SCREEN ; Charge → event move
	learnset 62, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Tail Glow; new move

	evos_attacks Pichu
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, PIKACHU
	learnset 1, THUNDERSHOCK
	learnset 1, CHARM
	learnset 5, LEER ; Tail Whip → similar move
	learnset 10, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 13, NASTY_PLOT
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, SCARY_FACE_STRING_SHOT ; event move
	learnset 27, SHOCKWAVE
	learnset 28, HEAL_BELL ; new move (replaces previous event move Sing)
	learnset 33, PETAL_DANCE_AEROBLAST ; event move
	learnset 38, DIZZY_PUNCH

	evos_attacks Cleffa
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, CLEFAIRY
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, METRO_TRANSFORM ; Copycat → egg move
	learnset 4, SING_HYPNOSIS_SPORE
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 10, WING_ATTACK ; Covet (tutor or egg move)
	learnset 12, DISARM_VOICE
	learnset 16, ENCORE
	learnset 20, CHARM
	learnset 22, PSYSHOCK
	learnset 24, MYSTIC_FIRE
	learnset 27, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 28, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Igglybuff
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, JIGGLYPUFF
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Copycat → Defense Curl
	learnset 4, ROLLOUT ; Defense Curl → tutor move
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 10, WING_ATTACK ; Covet (tutor or egg move)
	learnset 12, DISARM_VOICE
	learnset 16, DISABLE
	learnset 18, WISH
	learnset 20, CHARM
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)

	evos_attacks Togepi
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, TOGETIC
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, CHARM
	learnset 5, METRO_TRANSFORM
	learnset 9, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 11, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, SING_HYPNOSIS_SPORE ; Yawn → similar move
	learnset 17, ENCORE
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, DIZZY_PUNCH ; Follow Me → new move
	learnset 23, TRI_ATTACK
	learnset 25, HEAL_BELL ; Bestow → HGSS tutor move
	learnset 27, CAPTIVATE ; new move
	learnset 29, FRESH_SNACK_RECOVER ; Wish → new move
	learnset 31, WISH
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 35, DAZZLE
	learnset 37, SAFEGUARD
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 41, BATON_PASS
	learnset 43, PSYSHOCK
	learnset 45, DOUBLE_EDGE
	learnset 49, EXTRASENSORY ; Last Resort → egg move
	learnset 53, PLAY_ROUGH ; After You → Sw/Sh move

	evos_attacks Togetic
	evo_data EVOLVE_ITEM, SHINY_STONE, TOGEKISS
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, CHARM
	learnset 1, DISARM_VOICE ; evolution move
	learnset 5, METRO_TRANSFORM
	learnset 9, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 11, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, SING_HYPNOSIS_SPORE ; Yawn → similar move
	learnset 17, ENCORE
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, DIZZY_PUNCH ; Follow Me → new move
	learnset 23, TRI_ATTACK
	learnset 25, HEAL_BELL ; Bestow → HGSS tutor move
	learnset 27, CAPTIVATE ; new move
	learnset 27, ACID ; Air Cutter
	learnset 29, FRESH_SNACK_RECOVER ; Wish → new move
	learnset 31, WISH
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, TAILWIND ; new move
	learnset 37, SAFEGUARD
	learnset 38, DAZZLE
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 41, BATON_PASS
	learnset 43, PSYSHOCK
	learnset 45, DOUBLE_EDGE
	learnset 49, EXTRASENSORY ; Last Resort → egg move
	learnset 53, PLAY_ROUGH ; After You → Sw/Sh move
	learnset 56, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Natu
	evo_data EVOLVE_LEVEL, 25, XATU
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, SEISMIC_TOSS_NIGHT_SHADE
	learnset 9, TELEPORT
	learnset 12, SAFEGUARD ; Lucky Chant → event move
	learnset 15, EXTRASENSORY
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 17, SING_HYPNOSIS_SPORE ; Stored Power → new move
	learnset 18, WHIRLPOOL
	learnset 20, PAIN_SPLIT ; Ominous Wind → HGSS tutor move
	learnset 22, ACID ; Air Cutter
	learnset 23, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 25, FLAME_CHARGE_ESPER_WING ; Esper Wing
	learnset 26, CHARM ; Feather Dance
	learnset 28, FRESH_SNACK_RECOVER ; Wish → similar move
	learnset 30, WISH
	learnset 31, PSYSHOCK
	learnset 33, PSYCHIC_M
	learnset 36, ROOST ; Miracle Eye → egg move
	learnset 39, HAZE ; Psycho Shift → egg move
	learnset 41, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 44, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 47, HEX ; Power Swap + Guard Swap → new move
	learnset 50, SUCKER_PUNCH ; Me First → HGSS tutor move
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 55, AIR_SLASH

	evos_attacks Xatu
	learnset 1, AIR_SLASH ; evolution move
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, SEISMIC_TOSS_NIGHT_SHADE
	learnset 9, TELEPORT
	learnset 12, SAFEGUARD ; Lucky Chant → event move
	learnset 15, EXTRASENSORY
	learnset 16, BUG_BITE ; Pluck (TM move)
	learnset 17, SING_HYPNOSIS_SPORE ; Stored Power → new move
	learnset 18, WHIRLPOOL
	learnset 20, PAIN_SPLIT ; Ominous Wind → HGSS tutor move
	learnset 22, ACID ; Air Cutter
	learnset 23, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 25, FLAME_CHARGE_ESPER_WING ; Esper Wing
	learnset 26, CHARM ; Feather Dance
	learnset 27, TAILWIND ; new move
	learnset 29, FRESH_SNACK_RECOVER ; Wish → similar move
	learnset 31, WISH
	learnset 33, PSYSHOCK
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, PSYCHIC_M
	learnset 39, ROOST ; Miracle Eye → egg move
	learnset 41, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, HAZE ; Psycho Shift → egg move
	learnset 49, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 53, HEX ; Power Swap + Guard Swap → new move
	learnset 57, SUCKER_PUNCH ; Me First → HGSS tutor move
	learnset 60, HURRICANE ; non-canon
	learnset 61, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 64, AIR_SLASH

	evos_attacks Mareep
	evo_data EVOLVE_LEVEL, 15, FLAAFFY
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, THUNDERSHOCK
	learnset 11, MUD_SLAP_TWIN_BEAM ; Cotton Spore → GSC TM move
	learnset 13, MYSTIC_FIRE ; Electroweb
	learnset 15, SPARK ; Charge → new move
	learnset 18, HEAL_BELL ; Take Down → HGSS tutor move
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, BODY_SLAM ; Electro Ball → Take Down
	learnset 24, SHOCKWAVE
	learnset 25, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 27, DAZZLE
	learnset 28, CAPTIVATE ; Eerie Impulse (egg move)
	learnset 29, POWER_GEM
	learnset 32, THUNDERBOLT ; Discharge → TM move
	learnset 34, DREAM_EATER ; Crystal Bolt
	learnset 36, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 38, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 39, DAZZLINGLEAM ; Signal Beam → new move
	learnset 43, LIGHT_SCREEN
	learnset 46, THUNDER
	learnset 52, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Tail Glow; new move

	evos_attacks Flaaffy
if DEF(FAITHFUL)
	evo_data EVOLVE_LEVEL, 30, AMPHAROS
else
	evo_data EVOLVE_LEVEL, 36, AMPHAROS
endc
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, THUNDERSHOCK
	learnset 11, MUD_SLAP_TWIN_BEAM ; Cotton Spore → GSC TM move
	learnset 13, MYSTIC_FIRE ; Electroweb
	learnset 16, SPARK ; Charge → new move
	learnset 20, HEAL_BELL ; Take Down → HGSS tutor move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, BODY_SLAM ; Electro Ball → Take Down
	learnset 26, SHOCKWAVE
	learnset 27, DAZZLE
	learnset 29, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, POWER_GEM
	learnset 36, DREAM_EATER ; Crystal Bolt
	learnset 38, THUNDERBOLT ; Discharge → TM move
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 47, DAZZLINGLEAM ; Signal Beam → new move
	learnset 52, LIGHT_SCREEN
	learnset 56, THUNDER
	learnset 60, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Tail Glow; new move

	evos_attacks Ampharos
	learnset 1, THUNDERPUNCH_THUNDER_FANG ; evolution move
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, THUNDERSHOCK
	learnset 11, MUD_SLAP_TWIN_BEAM ; Cotton Spore → GSC TM move
	learnset 13, MYSTIC_FIRE ; Electroweb
	learnset 16, SPARK ; Charge → new move
	learnset 20, HEAL_BELL ; Take Down → HGSS tutor move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, BODY_SLAM ; Electro Ball → Take Down
	learnset 26, SHOCKWAVE
	learnset 27, DAZZLE
	learnset 29, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 35, POWER_GEM
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 38, DREAM_EATER ; Crystal Bolt
	learnset 40, THUNDERBOLT ; Discharge → TM move
	learnset 43, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 46, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 51, DAZZLINGLEAM ; Signal Beam → new move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 57, LIGHT_SCREEN
	learnset 62, THUNDER
	learnset 65, DRAGON_PULSE_POLLEN_PUFF
	learnset 68, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Tail Glow; new move
	learnset 71, OUTRAGE ; HGSS tutor move
	learnset 78, OVERHEAT_LEAF_DRACO

	evos_attacks Bellossom
	learnset 1, MEGA_DRAIN
	learnset 1, HEAL_BELL ; new move
	learnset 1, SUNNY_DAY
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 31, EARTH_POWER
	learnset 33, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 38, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 39, GROWTH_WORK_UP ; Quiver Dance → Growth
	learnset 41, POWER_GEM ; Revelation Dance (non-canon)
	learnset 44, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 47, FEINT_ATTACK ; Flower Trick (non-canon)
	learnset 49, MOONBLAST ; Petal Blizzard → Gloom move
	learnset 54, OVERHEAT_LEAF_DRACO
	learnset 59, PETAL_DANCE_AEROBLAST ; evolution move
	learnset 69, PLAY_ROUGH ; Leaf Storm → Sw/Sh move
	learnset 71, DRAGON_DANCE
	learnset 76, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Marill
	evo_data EVOLVE_LEVEL, 18, AZUMARILL
	learnset 1, TACKLE_SCRATCH
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 2, GROWL ; Tail Whip → new move
	learnset 5, FORESIGHT ; Water Sport → egg move
	learnset 7, AQUA_JET ; Bubble → egg move
	learnset 10, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 10, ROLLOUT
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, BUBBLE_BEAM
	learnset 16, DIZZY_PUNCH ; Helping Hand → event move
	learnset 18, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 20, AQUA_TAIL
	learnset 23, PLAY_ROUGH
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, SCARY_FACE_STRING_SHOT ; Aqua Ring → event move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, RAIN_DANCE
	learnset 37, DOUBLE_EDGE
	learnset 40, CLOSE_COMBAT
	learnset 44, EXTREMESPEED ; Superpower
	learnset 47, HYDRO_PUMP_ARMOR_CANNON
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Azumarill
	learnset 1, TACKLE_SCRATCH
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 2, GROWL ; Tail Whip → new move
	learnset 5, FORESIGHT ; Water Sport → egg move
	learnset 7, AQUA_JET ; Bubble → egg move
	learnset 10, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 10, ROLLOUT
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, BUBBLE_BEAM
	learnset 16, DIZZY_PUNCH ; Helping Hand → event move
	learnset 18, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 21, AQUA_TAIL
	learnset 25, PLAY_ROUGH
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 31, SCARY_FACE_STRING_SHOT ; Aqua Ring → event move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, RAIN_DANCE
	learnset 42, DOUBLE_EDGE
	learnset 46, CLOSE_COMBAT
	learnset 49, EXTREMESPEED ; Superpower
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Sudowoodo
	learnset 1, SUBSTITUTE ; Copycat → event move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 5, REVERSAL ; Flail → similar move
	learnset 8, LOW_KICK
	learnset 12, LEER ; Rock Throw → new move
	learnset 15, ROCK_THROW_VINE_WHIP ; Mimic → Rock Throw
	learnset 19, FEINT_ATTACK
	learnset 20, TAUNT
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Rock Tomb → new move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, FLATTER
	learnset 26, SPIKES ; Block → SV TM move
	learnset 29, ROCK_SLIDE
	learnset 33, COUNTER
	learnset 36, SUCKER_PUNCH
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 40, DOUBLE_EDGE
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, STONE_EDGE ; evolution move
	learnset 45, POWER_WHIP_WOOD_HAMMER ; Wood Hammer (non-canon)
	learnset 47, CLOSE_COMBAT ; Hammer Arm → similar move
	learnset 48, HEAD_SMASH
	learnset 50, IRON_HEAD_HYPER_FANG ; Head Smash → tutor move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, EXPLOSION

	evos_attacks Politoed
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GIGA_DRAIN_PARABOLIC_CHARGE ; Bounce → TM move ; evolution move
	learnset 1, BUBBLE_BEAM
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, DOUBLE_SLAP_PIN_MISSILE
	learnset 1, PERISH_SONG
	learnset 1, GROWTH_WORK_UP
	learnset 27, SWAGGER
	learnset 38, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 48, HYPER_VOICE

	evos_attacks Hoppip
	evo_data EVOLVE_LEVEL, 18, SKIPLOOM
	learnset 1, ABSORB
	learnset 4, HEALINGLIGHT ; Synthesis → similar move
	learnset 6, DEFENSE_CURL_WITHDRAW_HARDEN; Tail Whip → tutor move
	learnset 8, TACKLE_SCRATCH
	learnset 10, CONFUSION ; Fairy Wind → egg move
	learnset 12, POISONPOWDER_POISON_GAS
	learnset 12, MAGNITUDE ; Bullet Seed
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 16, SLEEP_POWDER
	learnset 18, FIRE_SPIN_INFESTATION ; new move
	learnset 19, HEADBUTT ; Bullet Seed → tutor move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, LEECH_SEED
	learnset 25, MEGA_DRAIN
	learnset 27, DRAGON_PULSE_POLLEN_PUFF
	learnset 28, ACROBATICS
	learnset 30, TAILWIND ; new move
	learnset 30, TRICK ; Strength Sap (egg move)
	learnset 31, ENCORE ; Rage Powder → egg move
	learnset 34, AGILITY_ROCK_POLISH ; Cotton Spore → GSC event move
	learnset 37, U_TURN
	learnset 40, AMNESIA ; Worry Seed → egg move
	learnset 43, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 46, DAZZLINGLEAM ; Bounce → TM move
	learnset 49, ENERGY_BALL ; Memento → TM move

	evos_attacks Skiploom
	evo_data EVOLVE_LEVEL, 27, JUMPLUFF
	learnset 1, ABSORB
	learnset 4, HEALINGLIGHT ; Synthesis → similar move
	learnset 6, DEFENSE_CURL_WITHDRAW_HARDEN; Tail Whip → tutor move
	learnset 8, TACKLE_SCRATCH
	learnset 10, CONFUSION ; Fairy Wind → egg move
	learnset 12, POISONPOWDER_POISON_GAS
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, MAGNITUDE ; Bullet Seed
	learnset 16, SLEEP_POWDER
	learnset 18, FIRE_SPIN_INFESTATION ; new move
	learnset 20, HEADBUTT ; Bullet Seed → tutor move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, LEECH_SEED
	learnset 28, MEGA_DRAIN
	learnset 30, DRAGON_PULSE_POLLEN_PUFF
	learnset 32, ACROBATICS
	learnset 34, TAILWIND ; new move
	learnset 34, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 36, ENCORE ; Rage Powder → egg move
	learnset 40, AGILITY_ROCK_POLISH ; Cotton Spore → GSC event move
	learnset 44, U_TURN
	learnset 48, AMNESIA ; Worry Seed → egg move
	learnset 52, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 56, DAZZLINGLEAM ; Bounce → TM move
	learnset 60, ENERGY_BALL ; Memento → TM move

	evos_attacks Jumpluff
	learnset 1, ABSORB
	learnset 4, HEALINGLIGHT ; Synthesis → similar move
	learnset 6, DEFENSE_CURL_WITHDRAW_HARDEN; Tail Whip → tutor move
	learnset 8, TACKLE_SCRATCH
	learnset 10, CONFUSION ; Fairy Wind → egg move
	learnset 12, POISONPOWDER_POISON_GAS
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, MAGNITUDE ; Bullet Seed
	learnset 16, SLEEP_POWDER
	learnset 18, FIRE_SPIN_INFESTATION ; new move
	learnset 20, HEADBUTT ; Bullet Seed → tutor move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, LEECH_SEED
	learnset 29, MEGA_DRAIN
	learnset 31, DRAGON_PULSE_POLLEN_PUFF
	learnset 34, ACROBATICS
	learnset 36, TAILWIND ; new move
	learnset 38, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 39, ENCORE ; Rage Powder → egg move
	learnset 44, AGILITY_ROCK_POLISH ; Cotton Spore → GSC event move
	learnset 45, OVERHEAT_LEAF_DRACO
	learnset 47, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 49, U_TURN
	learnset 54, AMNESIA ; Worry Seed → egg move
	learnset 59, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 64, DAZZLINGLEAM ; Bounce → TM move
	learnset 69, ENERGY_BALL ; nice, Memento → TM move

	evos_attacks Aipom
	evo_data EVOLVE_MOVE, DOUBLE_SLAP_PIN_MISSILE, AMBIPOM
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 8, MEGA_DRAIN ; Astonish
	learnset 11, BATON_PASS
	learnset 15, THIEF ; Tickle → TM move
	learnset 18, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 20, GROWTH_WORK_UP
	learnset 22, SWIFT
	learnset 24, TAUNT
	learnset 25, SCREECH
	learnset 27, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, MAGNITUDE ; Bullet Seed (new move)
	learnset 29, AGILITY_ROCK_POLISH
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, DOUBLE_SLAP_PIN_MISSILE ; Double Hit → egg move
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, ACROBATICS ; Fling → TM move
	learnset 39, NASTY_PLOT
	learnset 43, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Sunkern
	evo_data EVOLVE_ITEM, SUN_STONE, SUNFLORA
	learnset 1, ABSORB
	learnset 4, GROWTH_WORK_UP ; Ingrain → Growth
	learnset 7, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 10, MEGA_DRAIN
	learnset 13, LEECH_SEED
	learnset 16, RAZOR_LEAF
	learnset 19, PROTECT ; Worry Seed → TM move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, AGILITY_ROCK_POLISH ; Endeavor → new move
	learnset 28, HEALINGLIGHT ; Synthesis → similar move
	learnset 31, EARTH_POWER ; Natural Gift → tutor move
	learnset 34, SOLAR_BEAM
	learnset 37, DOUBLE_EDGE
	learnset 40, SUNNY_DAY
	learnset 43, SEED_BOMB

	evos_attacks Sunflora
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, ABSORB
if !DEF(FAITHFUL)
	learnset 1, EMBER ; evolution move
endc
	learnset 4, GROWTH_WORK_UP ; Ingrain → Growth
	learnset 7, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 10, MEGA_DRAIN
	learnset 13, LEECH_SEED
	learnset 16, RAZOR_LEAF
	learnset 19, PROTECT ; Worry Seed → TM move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 25, AGILITY_ROCK_POLISH ; Bullet Seed → TM move
	learnset 25, MAGNITUDE ; Bullet Seed
	learnset 28, PETAL_DANCE_AEROBLAST
if DEF(FAITHFUL)
	learnset 31, EARTH_POWER ; Natural Gift → tutor move
else
	learnset 31, FLAMETHROWER ; Natural Gift → TM move
endc
	learnset 34, SOLAR_BEAM
	learnset 37, DOUBLE_EDGE
	learnset 40, SUNNY_DAY
	learnset 43, SEED_BOMB ; Leaf Storm → Sunkern move
if !DEF(FAITHFUL)
	learnset 50, FIRE_BLAST ; Petal Blizzard → TM move
	learnset 55, OVERHEAT_LEAF_DRACO
endc

	evos_attacks Yanma
	evo_data EVOLVE_MOVE, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND, YANMEGA
	learnset 1, TACKLE_SCRATCH
	learnset 1, FORESIGHT
	learnset 1, BUG_BITE
	learnset 6, QUICK_ATTACK
	learnset 11, DOUBLE_TEAM
	learnset 14, GUST
	learnset 14, ACID ; Air Cutter
	learnset 17, PROTECT ; Detect → similar move
	learnset 18, WHIRLPOOL
	learnset 20, DRAGON_RAGE ; Supersonic → new move
	learnset 27, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Uproar → Supersonic
	learnset 30, PURSUIT
	learnset 32, MINIMIZE ; Defog (new move)
if DEF(FAITHFUL)
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
else
	learnset 35, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 36, TAILWIND ; new move
endc
	learnset 38, SING_HYPNOSIS_SPORE
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, WING_ATTACK
	learnset 46, SCREECH
	learnset 49, U_TURN
	learnset 54, AIR_SLASH
	learnset 57, BUG_BUZZ
	learnset 62, DREAM_EATER ; event move

	evos_attacks WooperPlain
	evo_data EVOLVE_LEVEL, 20, QUAGSIRE
	learnset 1, WATER_GUN
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP_TWIN_BEAM ; Mud Sport → TM move
	learnset 9, SCARY_FACE_STRING_SHOT ; Mud Shot → event move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, FRESH_SNACK_RECOVER ; Mud Bomb → egg move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, AMNESIA
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, CAPTIVATE ; Eerie Impulse (egg move)
	learnset 29, BELLY_DRUM ; Yawn → event move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, EARTHQUAKE
	learnset 37, RAIN_DANCE
	learnset 43, HAZE
	learnset 47, AQUA_TAIL ; Muddy Water → event move

	evos_attacks WooperPaldean
	evo_data EVOLVE_LEVEL, 20, CLODSIRE
	learnset 1, MUD_SLAP_TWIN_BEAM ; Mud Shot → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, TACKLE_SCRATCH
	learnset 9, POISON_STING ; Poison Tail → similar move
	learnset 12, KARATE_CHOP ; Poison Tail
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, FRESH_SNACK_RECOVER ; Mud Bomb → egg move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, AMNESIA
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 29, BELLY_DRUM ; Yawn → event move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, EARTHQUAKE
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, POISON_JAB
	learnset 43, TOXIC_SPIKES
	learnset 47, GUNK_SHOT ; Sludge Wave → similar move

	evos_attacks Quagsire
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; evolution move
	learnset 1, WATER_GUN
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, MUD_SLAP_TWIN_BEAM ; Mud Sport → TM move
	learnset 9, SCARY_FACE_STRING_SHOT ; Mud Shot → event move
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, FRESH_SNACK_RECOVER ; Mud Bomb → egg move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, AMNESIA
	learnset 28, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 31, BELLY_DRUM ; Yawn → event move
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, EARTHQUAKE
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, RAIN_DANCE
	learnset 48, HAZE
	learnset 53, AQUA_TAIL ; Muddy Water → event move

	evos_attacks Espeon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, CONFUSION ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, SWIFT
	learnset 20, PSYBEAM
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 29, REFLECT ; Psych Up → event move
	learnset 29, PSYSHOCK
	learnset 30, EXTRASENSORY ; Glitzy Glow (LGPE move)
	learnset 33, HEALINGLIGHT ; Morning Sun → similar move
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, PSYCHIC_M
	learnset 39, PSYCHO_CUT ; Psychic Fangs
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 43, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Lumina Crash
	learnset 45, POWER_GEM ; Power Swap → SV TM move

	evos_attacks Umbreon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, PURSUIT ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, TAUNT
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 20, FEINT_ATTACK
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, TOXIC ; Assurance → TM move
	learnset 29, SCREECH
	learnset 30, AIR_SLASH ; Baddy Bad (LGPE move)
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, HEALINGLIGHT ; Moonlight → similar move
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, SUCKER_PUNCH ; Mean Look → tutor move
	learnset 39, FOUL_PLAY ; tutor move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 43, MYSTIC_FIRE
	learnset 45, MEAN_LOOK_SPIDER_WEB ; Guard Swap → Mean Look
	learnset 47, SUNNY_DAY ; Twilight Night
	learnset 49, SNARL

	end_evos_attacks


; The data continues in a second bank. Readers must go through the helpers in
; home/evos_attacks.asm (GetEvosAttacksPointer returns tagged pointers).
SECTION "Evolutions and Attacks 2", ROMX

EvosAttacks2::

	evos_attacks Murkrow
	evo_data EVOLVE_ITEM, DUSK_STONE, HONCHKROW
	learnset 1, PECK
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 5, PURSUIT
	learnset 11, HAZE
	learnset 15, WING_ATTACK
	learnset 18, BUG_BITE ; Pluck (TM move)
	learnset 21, SEISMIC_TOSS_NIGHT_SHADE
	learnset 23, CHARM ; Feather Dance
	learnset 25, THIEF ; Assurance → TM move
	learnset 28, SNARL ; SNARL
	learnset 31, FLATTER
	learnset 31, TAUNT
	learnset 32, TELEPORT ; Parting Shot (new move)
	learnset 33, SHELL_SMASH ; Grudge
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, FEINT_ATTACK
	learnset 35, ACID ; Air Cutter
	learnset 41, MEAN_LOOK_SPIDER_WEB
	learnset 45, FOUL_PLAY
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Tailwind → egg move
	learnset 52, TAILWIND ; new move
	learnset 53, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 55, SUCKER_PUNCH
	learnset 61, PERISH_SONG ; Torment → egg move
	learnset 65, BRAVE_BIRD ; Quash → egg move

	evos_attacks SlowkingPlain
	learnset 1, TELEPORT ; Chilly Reception, evolution move
	learnset 1, POWER_GEM
	learnset 1, HIDDEN_POWER
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, WATER_GUN
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, NASTY_PLOT
	learnset 40, PSYSHOCK
	learnset 41, SWAGGER
	learnset 45, PSYCHIC_M
	learnset 47, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 49, RAIN_DANCE ; Trump Card → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks SlowkingGalarian
	learnset 1, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell, evolution move
	learnset 1, HEX ; Sw/Sh TR move
	learnset 1, POWER_GEM
	learnset 1, HIDDEN_POWER
	learnset 1, CURSE
	learnset 1, TACKLE_SCRATCH
	learnset 5, GROWL
	learnset 9, ACID
	learnset 14, CONFUSION
	learnset 19, DISABLE
	learnset 23, HEADBUTT
	learnset 25, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 28, WATER_PULSE
	learnset 32, ZEN_HEADBUTT
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, NASTY_PLOT
	learnset 39, TAUNT
	learnset 40, PSYSHOCK
	learnset 41, SWAGGER
	learnset 45, PSYCHIC_M
	learnset 47, TELEPORT ; Chilly Reception
	learnset 49, RAIN_DANCE ; Trump Card → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 54, BELLY_DRUM ; Psych Up → egg move
	learnset 58, FRESH_SNACK_RECOVER ; Heal Pulse → similar move

	evos_attacks Misdreavus
	evo_data EVOLVE_ITEM, DUSK_STONE, MISMAGIUS
	learnset 1, GROWL
	learnset 1, TELEPORT ; Psywave → new move
	learnset 1, DISARM_VOICE ; new move
	learnset 5, CONFUSION ; Spite → new move
	learnset 8, DRAGON_RAGE ; Psywave
	learnset 10, MEGA_DRAIN ; Astonish
	learnset 14, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 19, MEAN_LOOK_SPIDER_WEB
	learnset 21, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 23, HEX
	learnset 26, INFERNAL_PARADE_BITTER_MALICE ; new move
	learnset 28, PSYBEAM
	learnset 29, FLATTER
	learnset 30, TAUNT
	learnset 32, PAIN_SPLIT
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 35, MYSTIC_FIRE
	learnset 37, DESTINY_BOND ; Payback → egg move
	learnset 39, PSYSHOCK
	learnset 41, SHADOW_BALL
	learnset 43, AMNESIA ; Spell Ward; new move
	learnset 44, DAZZLE ; Séance
	learnset 45, DIG_PHANTOM_FORCE_DIVE
	learnset 46, PERISH_SONG
	learnset 47, HEAL_BELL ; Magus Robe; new move
	learnset 48, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 50, DAZZLINGLEAM ; Grudge → TM move
	learnset 50, SHELL_SMASH ; Grudge
	learnset 55, POWER_GEM
	learnset 62, NASTY_PLOT ; egg move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Unown
	learnset 1, HIDDEN_POWER

	evos_attacks Wobbuffet
	learnset 1, CHARM
	learnset 1, ENCORE
	learnset 1, AMNESIA
	learnset 1, FRESH_SNACK_RECOVER ; evolve move
	learnset 1, COUNTER
	learnset 1, MIRROR_COAT
	learnset 1, SAFEGUARD
	learnset 1, DESTINY_BOND

	evos_attacks Girafarig
	evo_data EVOLVE_MOVE, ZEN_HEADBUTT, FARIGIRAF
	FarigirafEvosAttacks:
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, CONFUSION
	learnset 5, FORESIGHT ; Odor Sleuth → egg move
	learnset 10, PURSUIT ; Assurance → new move
	learnset 14, STOMP_DIRE_CLAW
	learnset 19, PSYBEAM
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, AGILITY_ROCK_POLISH
	learnset 28, DOUBLE_KICK ; Double Hit → egg move
	learnset 29, MUD_SLAP_TWIN_BEAM ; Twin Beam
	learnset 30, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 32, ZEN_HEADBUTT
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, CRUNCH
	learnset 39, PSYCHO_CUT ; Psychic Fangs
	learnset 40, NASTY_PLOT
	learnset 41, BATON_PASS
	learnset 44, PSYSHOCK
	learnset 46, THUNDERBOLT
	learnset 50, PSYCHIC_M
if !DEF(FAITHFUL)
	learnset 55, DARK_PULSE ; new move
endc

	evos_attacks Pineco
	evo_data EVOLVE_LEVEL, 31, FORRETRESS
	learnset 1, TACKLE_SCRATCH
	learnset 1, PROTECT
	learnset 6, FOCUS_ENERGY ; Self-Destruct → TCG move
	learnset 9, BUG_BITE
	learnset 12, SUBSTITUTE ; Take Down → event move
	learnset 17, RAPID_SPIN
	learnset 20, DEFENSE_CURL_WITHDRAW_HARDEN ; Bide → TM move
	learnset 23, BODY_SLAM ; Natural Gift → Take Down
	learnset 28, SPIKES
	learnset 31, REVERSAL ; Payback → new move
	learnset 34, EXPLOSION
	learnset 37, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 39, REFLECT ; Iron Defense → egg move
	learnset 42, GYRO_BALL
	learnset 45, DOUBLE_EDGE
	learnset 48, COUNTER
	
	evos_attacks Forretress
	learnset 1, FLASH_CANNON ; Mirror Shot → TM move ; evolution move
	learnset 1, AGILITY_ROCK_POLISH ; Autotomize → similar move
	learnset 1, TOXIC_SPIKES
	learnset 1, TACKLE_SCRATCH
	learnset 1, PROTECT
	learnset 6, FOCUS_ENERGY ; Self-Destruct → TCG move
	learnset 9, BUG_BITE
	learnset 12, SUBSTITUTE ; Take Down → event move
	learnset 17, RAPID_SPIN
	learnset 20, DEFENSE_CURL_WITHDRAW_HARDEN ; Bide → TM move
	learnset 23, BODY_SLAM ; Natural Gift → Take Down
	learnset 28, SPIKES
	learnset 31, OCTAZOOKA_MIRROR_SHOT
	learnset 32, REVERSAL ; Payback → new move
	learnset 36, EXPLOSION
	learnset 38, SIGNAL_BEAM
	learnset 40, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 42, REFLECT ; Iron Defense → egg move
	learnset 46, GYRO_BALL
	learnset 50, DOUBLE_EDGE
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 56, ZAP_CANNON_LIGHT_OF_RUIN
	learnset 58, TAILWIND ; Magnet Rise
	learnset 60, IRON_HEAD_HYPER_FANG ; Heavy Slam → new move
	learnset 68, COUNTER


	evos_attacks Dunsparce
	evo_data EVOLVE_LEVEL, 32, DUDUNSPARCE, NO_FORM ; preserve pre-evo form
	learnset 1, RAGE
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 3, ROLLOUT
	learnset 6, MEGA_DRAIN ; Astonish
	learnset 8, PURSUIT
	learnset 11, SCREECH
	learnset 13, MUD_SLAP_TWIN_BEAM
	learnset 14, KARATE_CHOP ; Poison Tail
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Yawn → event move (Fury Attack)
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 21, BODY_SLAM
	learnset 23, DRAGON_RAGE ; Drill Run → new move
	learnset 24, DRILL_RUN
	learnset 26, ROOST
	learnset 29, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, DRAGON_DANCE ; new move
	learnset 31, BULK_UP ; Coil
	learnset 32, GIGA_IMPACT ; Hyper Drill
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 34, TAILWIND ; new move
	learnset 36, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 38, DOUBLE_EDGE
	learnset 41, EARTHQUAKE ; Endeavor → TM move
	learnset 43, AIR_SLASH
	learnset 44, DIZZY_PUNCH ; Dragon Rush
	learnset 46, HEX ; Dragon Rush → egg move
	learnset 48, ENDURE
	learnset 51, REVERSAL ; Flail → similar move
	learnset 53, OUTRAGE ; new move
	learnset 56, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst

	evos_attacks Gligar
	evo_data EVOLVE_HOLDING, RAZOR_FANG, TR_EVENITE, GLISCOR
	learnset 1, POISON_STING
	learnset 4, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 7, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 10, QUICK_ATTACK ; Knock Off → Quick Attack
	learnset 13, WING_ATTACK ; Quick Attack → egg move
	learnset 14, KARATE_CHOP ; Poison Tail
	learnset 16, BUG_BITE ; Fury Cutter → similar move
	learnset 19, FEINT_ATTACK
	learnset 22, ACROBATICS
	learnset 27, SLASH
	learnset 30, U_TURN
	learnset 30, TAUNT
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 35, SCREECH
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 37, TAILWIND ; new move
	learnset 38, SPARK ; Cross Poison
	learnset 40, X_SCISSOR
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, KNOCK_OFF ; Sky Uppercut → Knock Off
	learnset 47, PSYCHO_CUT ; Psychic Fangs
	learnset 50, SWORDS_DANCE
	learnset 55, NIGHT_SLASH ; Guillotine → egg move

	evos_attacks Gliscor
	learnset 1, POISON_JAB
	learnset 1, FIRE_PUNCH_FIRE_FANG ; Fire Fang equivalent
	learnset 1, ICE_PUNCH_ICE_FANG ; Ice Fang equivalent
	learnset 1, THUNDERPUNCH_THUNDER_FANG ; Thunder Fang equivalent
	learnset 4, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 7, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 10, QUICK_ATTACK ; Knock Off → Quick Attack
	learnset 13, WING_ATTACK ; Quick Attack → egg move
	learnset 14, KARATE_CHOP ; Poison Tail
	learnset 16, BUG_BITE ; Fury Cutter → similar move
	learnset 19, FEINT_ATTACK
	learnset 22, ACROBATICS
	learnset 27, SLASH ; Night Slash → Gligar move
	learnset 30, U_TURN
	learnset 30, TAUNT
	learnset 33, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 35, SCREECH
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 37, TAILWIND ; new move
	learnset 38, SPARK ; Cross Poison
	learnset 40, X_SCISSOR
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, KNOCK_OFF ; Sky Uppercut → Knock Off
	learnset 47, PSYCHO_CUT ; Psychic Fangs
	learnset 50, SWORDS_DANCE
	learnset 55, NIGHT_SLASH ; Guillotine → Night Slash

	evos_attacks Steelix
	learnset 1, IRON_TAIL ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 1, WRAP ; Bind → similar move
	learnset 4, CURSE
	learnset 7, ROCK_THROW_VINE_WHIP
	learnset 10, RAGE
	learnset 13, ROCK_BLAST ; Rock Tomb → egg move
	learnset 16, BODY_SLAM ; Stealth Rock → TM move
	learnset 17, AGILITY_ROCK_POLISH
	learnset 19, SANDSTORM ; Autotomize → Sandstorm
	learnset 20, TAUNT
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Smack Down → HGSS tutor move
	learnset 25, DRAGONBREATH
	learnset 28, HEADBUTT ; Slam → tutor move
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 31, SCREECH
	learnset 33, HI_JUMP_KICK ; Dragon Tail
	learnset 34, ROCK_SLIDE
	learnset 37, CRUNCH
	learnset 38, DRILL_RUN
	learnset 40, IRON_HEAD_HYPER_FANG
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, DIG_PHANTOM_FORCE_DIVE
	learnset 44, PSYCHO_CUT ; Psychic Fangs
	learnset 46, STONE_EDGE
	learnset 46, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 49, DOUBLE_EDGE
	learnset 52, EARTHQUAKE ; Sandstorm → TM move
	learnset 55, HEAD_SMASH
	learnset 58, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 60, TAILWIND ; Magnet Rise

	evos_attacks Snubbull
	evo_data EVOLVE_LEVEL, 23, GRANBULL
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, CHARM
	learnset 7, BITE
	learnset 13, LICK
	learnset 16, WING_ATTACK ; Covet (tutor or egg move)
	learnset 19, HEADBUTT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, CAPTIVATE ; new move
	learnset 25, ROAR_SPELLBIND
	learnset 28, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 31, RAGE
	learnset 31, TAUNT
	learnset 36, THUNDERPUNCH_THUNDER_FANG
	learnset 36, ICE_PUNCH_ICE_FANG
	learnset 36, FIRE_PUNCH_FIRE_FANG
	learnset 37, PLAY_ROUGH
	learnset 43, DOUBLE_EDGE ; Payback → event move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, PSYCHO_CUT ; Psychic Fangs
	learnset 49, CRUNCH
	learnset 61, CLOSE_COMBAT

	evos_attacks Granbull
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, CHARM
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 7, BITE
	learnset 13, LICK
	learnset 16, WING_ATTACK ; Covet (tutor or egg move)
	learnset 19, HEADBUTT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, CAPTIVATE ; new move
	learnset 27, ROAR_SPELLBIND
	learnset 31, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 35, RAGE
	learnset 35, TAUNT
	learnset 38, THUNDERPUNCH_THUNDER_FANG
	learnset 38, ICE_PUNCH_ICE_FANG
	learnset 38, FIRE_PUNCH_FIRE_FANG
	learnset 43, PLAY_ROUGH
	learnset 51, DOUBLE_EDGE ; Payback → event move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, PSYCHO_CUT ; Psychic Fangs
	learnset 59, CRUNCH
	learnset 67, OUTRAGE
	learnset 75, CLOSE_COMBAT

	evos_attacks QwilfishPlain
	learnset 1, WATER_GUN
	learnset 1, SPIKES
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISON_STING
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → TM move
	learnset 9, MINIMIZE
	learnset 12, FELL_STINGER
	learnset 13, BUBBLE_BEAM ; Bubble → similar move
	learnset 15, POISON_FANG
	learnset 17, ROLLOUT
	learnset 21, TOXIC_SPIKES
	learnset 23, TAUNT
	learnset 25, PAIN_SPLIT ; Stockpile + Spit Up → HGSS move tutor
	learnset 27, WRAP ; Mortal Spin
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 29, REVERSAL ; Revenge → Sw/Sh move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, DIG_PHANTOM_FORCE_DIVE
	learnset 33, WATER_PULSE ; Brine → TM move
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, DOUBLE_SLAP_PIN_MISSILE
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 41, BODY_SLAM
	learnset 45, AQUA_TAIL
	learnset 49, POISON_JAB
	learnset 53, DESTINY_BOND
	learnset 57, HYDRO_PUMP_ARMOR_CANNON
	learnset 60, DOUBLE_EDGE ; Fell Stinger → event move

	evos_attacks QwilfishHisuian
	evo_data EVOLVE_LEVEL, 33, OVERQWIL
	learnset 1, AQUA_JET ; Water Gun → SV TM move
	learnset 1, SPIKES
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISON_STING
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → TM move
	learnset 9, MINIMIZE
	learnset 12, FELL_STINGER
	learnset 13, DOUBLE_SLAP_PIN_MISSILE
	learnset 15, POISON_FANG
	learnset 17, ROLLOUT
	learnset 21, TOXIC_SPIKES
	learnset 23, TAUNT
	learnset 25, PAIN_SPLIT ; Stockpile + Spit Up → HGSS move tutor
	learnset 27, WRAP ; Mortal Spin
	learnset 28, INFERNAL_PARADE_BITTER_MALICE ; Barb Barrage
	learnset 29, REVERSAL ; Revenge → Sw/Sh move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, DIG_PHANTOM_FORCE_DIVE
	learnset 33, WATER_PULSE ; Brine → TM move
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 37, CRUNCH ; Dark Pulse → SV TM move
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, BODY_SLAM
	learnset 45, AQUA_TAIL
	learnset 49, POISON_JAB
	learnset 53, DESTINY_BOND
	learnset 57, EXPLOSION ; Self-Destruct → similar move
	learnset 60, DOUBLE_EDGE ; Fell Stinger → event move

	evos_attacks Scizor
	learnset 1, METAL_CLAW ; evolution move
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, FOCUS_ENERGY
	learnset 9, PURSUIT
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 17, AGILITY_ROCK_POLISH
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, WING_ATTACK
	learnset 23, ACID ; Air Cutter
	learnset 25, BUG_BITE ; Fury Cutter → similar move
	learnset 29, SLASH
	learnset 33, BUG_BUZZ ; Razor Wind → egg move
	learnset 35, PSYCHO_CUT
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 37, DEFENSE_CURL_WITHDRAW_HARDEN ; Iron Defense → similar move
	learnset 39, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, SPARK ; Cross Poison
	learnset 41, X_SCISSOR
	learnset 45, CRUNCH ; Night Slash → Prism tutor move
	learnset 49, CLOSE_COMBAT ; Double Hit → SV TM move
	learnset 50, IRON_HEAD_HYPER_FANG
	learnset 57, SWORDS_DANCE
	learnset 65, NIGHT_SLASH

	evos_attacks Shuckle
	learnset 1, MUD_SLAP_TWIN_BEAM ; Constrict → GSC TM move
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Withdraw → similar move
	learnset 1, ROLLOUT
	learnset 5, ENCORE
	learnset 9, WRAP
	learnset 12, SCARY_FACE_STRING_SHOT ; Struggle Bug → HGSS tutor move
	learnset 16, SAFEGUARD
	learnset 20, REST
	learnset 23, ROCK_THROW_VINE_WHIP
	learnset 27, ACID ; Gastro Acid → egg move
	learnset 31, BELLY_DRUM ; Power Trick
	learnset 34, SHELL_SMASH
	learnset 38, ROCK_BLAST ; Rock Slide → Sw/Sh move
	learnset 42, BUG_BITE
	learnset 45, ROCK_SLIDE ; Power Split + Guard Split → Rock Slide
	learnset 49, REVERSAL ; Stone Edge → Sw/Sh move
	learnset 53, STONE_EDGE ; Sticky Web → Stone Edge
	learnset 53, STICKY_WEB

	evos_attacks Heracross
	learnset 1, NIGHT_SLASH
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, HEADBUTT
	learnset 1, ENDURE
	learnset 7, BUG_BITE ; Feint → HGSS tutor move
	learnset 10, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Aerial Ace → Fury Strikes
	learnset 16, LOW_KICK ; Chip Away → HGSS tutor move
	learnset 19, COUNTER
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, AERIAL_ACE ; Fury Attack → Aerial Ace
	learnset 28, SEISMIC_TOSS_NIGHT_SHADE ; Brick Break → tutor move
	learnset 29, MAGNITUDE ; Bullet Seed (TM move)
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 31, DOUBLE_SLAP_PIN_MISSILE
	learnset 34, BODY_SLAM
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, POWER_WHIP_WOOD_HAMMER
	learnset 40, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 43, CLOSE_COMBAT
	learnset 46, REVERSAL
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks SneaselPlain
	evo_data EVOLVE_HOLDING, RAZOR_CLAW, TR_EVENITE, WEAVILE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 1, TAUNT
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, ICE_SHARD_BULLET_PUNCH ; Icy Wind → Ice Shard
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, AGILITY_ROCK_POLISH
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, ICICLE_CRASH ; Beat Up → egg move
	learnset 30, STOMP_DIRE_CLAW ; Dire Claw
	learnset 31, FLATTER
	learnset 32, SCREECH
	learnset 35, SLASH
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, PSYCHO_CUT
	learnset 40, HEALINGLIGHT ; Snatch → event move (Moonlight)
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 47, CRUNCH ; Ice Shard → new move
	learnset 50, SWORDS_DANCE

	evos_attacks SneaselHisuian
	evo_data EVOLVE_HOLDING, RAZOR_CLAW, TR_MORNDAY, SNEASLER
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 1, TAUNT
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, LOW_KICK ; Rock Smash → Low Kick
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, AGILITY_ROCK_POLISH
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, METAL_CLAW
	learnset 24, STOMP_DIRE_CLAW ; Dire Claw
	learnset 25, HONE_CLAWS
	learnset 28, POISON_JAB
	learnset 30, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 32, SCREECH
	learnset 35, SLASH
	learnset 38, POISON_FANG
	learnset 40, SWORDS_DANCE
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 47, CLOSE_COMBAT
	learnset 50, GUNK_SHOT ; SV TM move
	learnset 50, SWAGGER

	evos_attacks Teddiursa
	evo_data EVOLVE_LEVEL, 30, URSARING
	learnset 1, THIEF ; Covet → TM move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL ; Baby-Doll Eyes → similar move
	learnset 1, LICK
	learnset 1, FOCUS_ENERGY ; Fake Tears → egg move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, WING_ATTACK ; Covet
	learnset 8, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 18, TAUNT
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, BELLY_DRUM ; Sweet Scent → egg move
	learnset 25, PLAY_ROUGH ; Play Nice → egg move
	learnset 29, SLASH
	learnset 32, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 36, CHARM
	learnset 41, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 43, REST
	learnset 43, CRUNCH ; Snore → egg move
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, SUNNY_DAY ; Twilight Night
	learnset 50, THRASH
	learnset 57, CLOSE_COMBAT ; Fling → new move
	learnset 60, HEAD_SMASH ; Headlong Rush
	learnset 64, DOUBLE_EDGE ; new move

	evos_attacks Ursaring
	evo_data EVOLVE_ITEM, MOON_STONE, URSALUNA, URSALUNA_BLOODMOON_FORM
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, URSALUNA
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, URSALUNA
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, THIEF ; Covet → TM move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, FOCUS_ENERGY ; Fake Tears → egg move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, WING_ATTACK ; Covet
	learnset 8, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 18, TAUNT
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, BELLY_DRUM ; Sweet Scent → egg move
	learnset 25, PLAY_ROUGH ; Play Nice → egg move
	learnset 29, SLASH
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 38, SCARY_FACE_STRING_SHOT
	learnset 41, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, SUNNY_DAY ; Twilight Night
	learnset 47, REST
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, CRUNCH ; Snore → egg move
	learnset 58, THRASH
	learnset 67, CLOSE_COMBAT ; Hammer Arm → new move
	learnset 71, HEAD_SMASH ; Headlong Rush
	learnset 76, DOUBLE_EDGE ; new move

	evos_attacks Slugma
	evo_data EVOLVE_LEVEL, 38, MAGCARGO
	learnset 1, MUD_SLAP_TWIN_BEAM ; Smog → TM move
	learnset 6, EMBER
	learnset 8, ROCK_THROW_VINE_WHIP
	learnset 13, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 15, FIRE_SPIN_INFESTATION ; Incinerate → new move
	learnset 20, SMOKESCREEN_FLASH ; Clear Smog → egg move
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 27, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 29, ROCK_SLIDE
	learnset 31, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 34, PAIN_SPLIT ; Lava Plume → HGSS tutor move
	learnset 36, AMNESIA
	learnset 38, MOONBLAST ; Boil
	learnset 41, BODY_SLAM
	learnset 43, FRESH_SNACK_RECOVER
	learnset 48, FLAMETHROWER
	learnset 49, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 50, EARTH_POWER
	learnset 55, POWER_GEM

	evos_attacks Magcargo
	learnset 1, SHELL_SMASH ; evolution move
	learnset 1, MUD_SLAP_TWIN_BEAM ; Smog → TM move
	learnset 6, EMBER
	learnset 8, ROCK_THROW_VINE_WHIP
	learnset 13, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 15, FIRE_SPIN_INFESTATION ; Incinerate → new move
	learnset 20, SMOKESCREEN_FLASH ; Clear Smog → egg move
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 27, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 29, ROCK_SLIDE
	learnset 31, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 34, PAIN_SPLIT ; Lava Plume → HGSS tutor move
	learnset 36, AMNESIA
	learnset 39, SCALD ; Scorching Sands (TM move)
	learnset 41, MOONBLAST ; Boil
	learnset 43, BODY_SLAM
	learnset 47, FRESH_SNACK_RECOVER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 54, FLAMETHROWER
	learnset 58, EARTH_POWER
	learnset 62, POWER_GEM

	evos_attacks Swinub
	evo_data EVOLVE_LEVEL, 33, PILOSWINE
	learnset 1, TACKLE_SCRATCH
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 5, BITE ; Mud Sport → egg move
	learnset 8, EMBER ; Powder Snow
	learnset 11, MUD_SLAP_TWIN_BEAM
	learnset 14, ENDURE
	learnset 15, ICE_SHARD_BULLET_PUNCH
	learnset 18, MAGNITUDE ; Mud Bomb → new move
	learnset 21, ICY_WIND
	learnset 24, ICICLE_CRASH ; Ice Shard → egg move
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, BODY_SLAM
	learnset 31, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 35, BULLDOZE ; Mist → TM move
	learnset 37, REVERSAL ; Earthquake → similar move
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, EARTHQUAKE ; Flail → Earthquake
	learnset 44, BLIZZARD
	learnset 48, AMNESIA

	evos_attacks Piloswine
	evo_data EVOLVE_MOVE, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND, MAMOSWINE
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; evolution move (Fury Attack)
	learnset 1, PECK
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 1, ICE_PUNCH_ICE_FANG ; Ice Fang; evolution move
	learnset 5, BITE ; Mud Sport → egg move
	learnset 8, EMBER ; Powder Snow
	learnset 11, MUD_SLAP_TWIN_BEAM
	learnset 14, ENDURE
	learnset 15, ICE_SHARD_BULLET_PUNCH
	learnset 18, MAGNITUDE ; Mud Bomb → new move
	learnset 21, ICY_WIND
	learnset 24, ICICLE_CRASH ; Ice Fang → egg move
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, BODY_SLAM
	learnset 33, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 37, BULLDOZE ; Mist → TM move
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, THRASH
	learnset 46, EARTHQUAKE
	learnset 49, EXTREMESPEED ; Superpower
	learnset 52, BLIZZARD
	learnset 58, AMNESIA

	evos_attacks CorsolaPlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 4, WATER_GUN ; Bubble → similar move
	learnset 8, ROLLOUT ; Recover → TM move
	learnset 10, BUBBLE_BEAM
	learnset 13, SAFEGUARD ; Refresh → egg move
	learnset 17, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 20, ICICLE_SPEAR ; Spike Cannon → egg move
	learnset 23, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Lucky Chant → egg move
	learnset 27, ENDURE ; Brine → Endure
	learnset 29, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense → similar move
	learnset 31, ROCK_BLAST
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, FRESH_SNACK_RECOVER ; Endure → Recover
	learnset 38, HYDRO_PUMP_ARMOR_CANNON ; Aqua Ring → Sw/Sh move
	learnset 41, POWER_GEM
	learnset 45, MIRROR_COAT
	learnset 47, EARTH_POWER
	learnset 50, REVERSAL ; Flail → similar move
	learnset 57, SPIKES
	learnset 57, TOXIC_SPIKES

	evos_attacks CorsolaGalarian
	evo_data EVOLVE_LEVEL, 38, CURSOLA, PLAIN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 5, MEGA_DRAIN ; Astonish
	learnset 10, DISABLE
	learnset 15, HAZE ; Spite → egg move
	learnset 20, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 25, HEX
	learnset 30, CURSE
	learnset 35, GIGA_DRAIN_PARABOLIC_CHARGE ; Strength Sap → TM move
	learnset 35, TRICK ; Strength Sap
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, POWER_GEM
	learnset 42, DAZZLE ; Séance
	learnset 45, SEISMIC_TOSS_NIGHT_SHADE
	learnset 50, HYDRO_PUMP_ARMOR_CANNON ; Grudge → TR move
	learnset 50, SHELL_SMASH ; Grudge
	learnset 55, MIRROR_COAT
	learnset 57, SPIKES
	learnset 57, TOXIC_SPIKES

	evos_attacks Remoraid
	evo_data EVOLVE_LEVEL, 25, OCTILLERY
	learnset 1, WRAP ; Sw/Sh move
	learnset 1, WATER_GUN
	learnset 6, FORESIGHT ; Lock-On → new move
	learnset 10, PSYBEAM
	learnset 14, AURORA_BEAM
	learnset 18, BUBBLE_BEAM
	learnset 22, FOCUS_ENERGY
	learnset 26, WATER_PULSE
	learnset 28, MAGNITUDE ; Bullet Seed
	learnset 30, FLAMETHROWER ; Signal Beam → TM move
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 32, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 34, ICE_BEAM
	learnset 36, MOONBLAST ; Boil
	learnset 38, SEED_BOMB ; Bullet Seed → tutor move
	learnset 42, GUNK_SHOT ; Hydro Pump → new move
	learnset 46, HYDRO_PUMP_ARMOR_CANNON ; Hyper Beam → Hydro Pump
	learnset 50, AURA_SPHERE ; Soak → new move
	learnset 54, HYPER_BEAM

	evos_attacks Octillery
	learnset 1, OCTAZOOKA_MIRROR_SHOT ; evolution move
	learnset 1, ROCK_BLAST
	learnset 1, POWER_WHIP_WOOD_HAMMER ; new move
	learnset 1, WATER_GUN
	learnset 6, FORESIGHT ; Constrict → new move
	learnset 10, PSYBEAM
	learnset 14, AURORA_BEAM
	learnset 18, BUBBLE_BEAM
	learnset 22, FOCUS_ENERGY
	learnset 26, WRAP ; Wring Out → new move
	learnset 28, WATER_PULSE
	learnset 30, MAGNITUDE ; Bullet Seed
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 34, FLAMETHROWER ; Signal Beam → TM move
	learnset 37, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 38, MOONBLAST ; Boil
	learnset 40, ICE_BEAM
	learnset 46, SEED_BOMB ; Bullet Seed → tutor move
	learnset 52, GUNK_SHOT ; Hydro Pump → new move
	learnset 58, HYDRO_PUMP_ARMOR_CANNON ; Hyper Beam → Hydro Pump
if !DEF(FAITHFUL)
	learnset 58, FIRE_BLAST ; new move
endc
	learnset 64, AURA_SPHERE ; Soak → new move
	learnset 70, HYPER_BEAM

	evos_attacks Delibird
; based on Gen V Chatot
	learnset 1, PECK
	learnset 1, PAY_DAY ; moved from level 9
	learnset 5, GROWL
	learnset 9, EMBER ; Powder Snow (non-canon)
	learnset 13, SING_HYPNOSIS_SPORE
	learnset 15, BUG_BITE ; Pluck (TM move)
	learnset 17, ICY_WIND
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, WING_ATTACK
	learnset 22, QUICK_ATTACK
	learnset 24, ACID ; Air Cutter
	learnset 25, HAIL
	learnset 27, CHARM ; Feather Dance
	learnset 29, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 29, BATON_PASS
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, TAILWIND ; new move
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, AURORA_BEAM
	learnset 36, AIR_SLASH
	learnset 37, BODY_SLAM
	learnset 41, ROOST
	learnset 43, SEED_BOMB
	learnset 45, FLY
	learnset 47, FORESIGHT ; Aurora Veil; new move
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, BELLY_DRUM
	learnset 51, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 53, HURRICANE
	learnset 57, BLIZZARD
	learnset 64, NASTY_PLOT

	evos_attacks Mantine
	learnset 1, GUST ; event move
	learnset 1, TACKLE_SCRATCH
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 3, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, BUBBLE_BEAM
	learnset 14, WING_ATTACK
	learnset 16, HEADBUTT
	learnset 19, WATER_PULSE
	learnset 21, ACID ; Air Cutter
	learnset 23, AQUA_JET ; Wide Guard → new move
	learnset 27, BODY_SLAM
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, AGILITY_ROCK_POLISH
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 34, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 35, MINIMIZE ; Defog (new move)
	learnset 36, AIR_SLASH
	learnset 37, TAILWIND ; new move
	learnset 39, ROOST ; Aqua Ring → similar move
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 46, MIRROR_COAT ; Bounce → Dream World move
	learnset 49, HYDRO_PUMP_ARMOR_CANNON
	learnset 53, HURRICANE ; Gen 7 move

	evos_attacks Skarmory
	learnset 1, LEER
	learnset 1, PECK
	learnset 6, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, BITE ; Metal Claw → new move
	learnset 12, METAL_CLAW
	learnset 12, ACID ; Air Cutter
	learnset 15, CHARM ; Feather Dance
	learnset 17, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 18, BUG_BITE ; Pluck (TM move)
	learnset 20, PURSUIT ; Feint → egg move
	learnset 23, SWIFT
	learnset 25, TAUNT
	learnset 28, SPIKES
	learnset 31, AGILITY_ROCK_POLISH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 34, STEEL_WING_PSYSHIELD_BASH
	learnset 36, TAILWIND ; new move
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, DRILL_RUN
	learnset 39, SLASH
	learnset 41, VENOSHOCK ; Gravel Storm (new move)
	learnset 42, SCREECH ; Metal Sound → similar move
	learnset 44, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 45, AIR_SLASH
	learnset 47, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Autotomize → egg move
	learnset 53, NIGHT_SLASH

	evos_attacks Houndour
	evo_data EVOLVE_LEVEL, 24, HOUNDOOM
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, PURSUIT ; Howl → egg move
	learnset 8, SMOKESCREEN_FLASH ; Smog → new move
	learnset 11, BITE ; moved from level 16
	learnset 15, ROAR_SPELLBIND
	learnset 17, FORESIGHT ; Odor Sleuth → similar move
	learnset 19, GROWL ; Noble Roar
	learnset 20, TAUNT
	learnset 22, SNARL ; SNARL
	learnset 25, SUPER_FANG ; Beat Up → HGSS tutor move
	learnset 28, FIRE_SPIN_INFESTATION ; Fire Fang → egg move
	learnset 28, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 32, FEINT_ATTACK
	learnset 33, SHELL_SMASH ; Grudge
	learnset 37, DESTINY_BOND ; Embargo → egg move
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, FOUL_PLAY
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 44, FLAMETHROWER
	learnset 47, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 49, CRUNCH
	learnset 52, NASTY_PLOT
	learnset 56, DARK_PULSE ; Inferno → TM move

	evos_attacks Houndoom
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, PURSUIT ; Howl → egg move
	learnset 8, SMOKESCREEN_FLASH ; Smog → new move
	learnset 11, BITE ; moved from level 16
	learnset 15, ROAR_SPELLBIND
	learnset 17, FORESIGHT ; Odor Sleuth → similar move
	learnset 19, GROWL ; Noble Roar
	learnset 20, TAUNT
	learnset 22, SNARL ; SNARL
	learnset 26, SUPER_FANG ; Beat Up → HGSS tutor move
	learnset 29, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 30, FIRE_SPIN_INFESTATION ; Fire Fang → egg move
	learnset 33, SHELL_SMASH ; Grudge
	learnset 35, FEINT_ATTACK
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, DESTINY_BOND ; Embargo → egg move
	learnset 45, FOUL_PLAY
	learnset 47, PSYCHO_CUT ; Psychic Fangs
	learnset 49, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 50, FLAMETHROWER
	learnset 56, CRUNCH
	learnset 60, NASTY_PLOT
	learnset 64, DARK_PULSE ; Inferno → TM move
	learnset 68, POWER_GEM ; Fiery Wrath (non-canon)

	evos_attacks Kingdra
	learnset 1, DRAGONBREATH ; evolution move
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 5, SMOKESCREEN_FLASH
	learnset 9, LEER
	learnset 13, BUBBLE_BEAM ; Water Gun → Bubble Beam
	learnset 15, WHIRLPOOL
	learnset 17, AQUA_JET ; Twister → new move
	learnset 21, WATER_PULSE ; Bubble Beam → TM move
	learnset 26, FOCUS_ENERGY
	learnset 31, OUTRAGE ; Brine → HGSS tutor move
	learnset 33, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 35, AQUA_TAIL ; SIGNAL BEAM
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 38, AGILITY_ROCK_POLISH
	learnset 40, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 45, DRAGON_PULSE_POLLEN_PUFF
	learnset 52, DRAGON_DANCE
	learnset 56, OVERHEAT_LEAF_DRACO
	learnset 58, FLARE_BLITZ_WAVE_CRASH ; Wave Crash
	learnset 60, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Phanpy
	evo_data EVOLVE_LEVEL, 25, DONPHAN
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 6, REVERSAL ; Flail → similar move
	learnset 10, ROLLOUT
	learnset 15, MAGNITUDE ; Natural Gift → Donphan move
	learnset 19, ENDURE
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, BODY_SLAM ; Take Down → TM move
	learnset 33, CHARM
	learnset 37, PLAY_ROUGH ; Last Resort → egg move
	learnset 42, DOUBLE_EDGE
	learnset 46, SEED_BOMB

	evos_attacks Donphan
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; evolution move
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, HEADBUTT
	learnset 1, GROWL
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, BULLDOZE
	learnset 6, RAPID_SPIN
	learnset 10, ROLLOUT
	learnset 15, MAGNITUDE ; Assurance → Magnitude
	learnset 19, KNOCK_OFF
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Slam → HGSS tutor move
	learnset 27, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, IRON_TAIL ; Magnitude → TM move
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, SCARY_FACE_STRING_SHOT
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, EARTHQUAKE
	learnset 47, EXTREMESPEED ; Superpower
	learnset 50, GIGA_IMPACT
	learnset 54, ICE_SHARD_BULLET_PUNCH

	evos_attacks Porygon2
	evo_data EVOLVE_TRADE, DUBIOUS_DISC, PORYGON_Z
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 7, PSYBEAM
	learnset 12, AGILITY_ROCK_POLISH
	learnset 18, FRESH_SNACK_RECOVER
	learnset 20, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, GROWTH_WORK_UP ; Magnet Rise → new move
	learnset 24, TAILWIND ; Magnet Rise
	learnset 26, AURORA_BEAM ; Signal Beam → new move
	learnset 29, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 31, SHOCKWAVE
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, THUNDER_WAVE_GLARE_STUN_SPORE ; Recycle → TM move
	learnset 37, PSYSHOCK
	learnset 38, TRI_ATTACK
	learnset 40, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Discharge → event move
	learnset 45, THUNDERBOLT ; Lock-On → TM move
	learnset 47, ICE_BEAM
	learnset 56, MIRROR_COAT ; Magic Coat → new move
	learnset 62, ZAP_CANNON_LIGHT_OF_RUIN
	learnset 67, HYPER_BEAM

	evos_attacks Stantler
	evo_data EVOLVE_LOCATION, RUGGED_ROAD, WYRDEER
	evo_data EVOLVE_LOCATION, SNOWTOP_MOUNTAIN, WYRDEER
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, WYRDEER
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, WYRDEER
	learnset 1, TACKLE_SCRATCH
	learnset 3, LEER
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, SING_HYPNOSIS_SPORE
	learnset 13, STOMP_DIRE_CLAW
	learnset 16, MUD_SLAP_TWIN_BEAM ; Sand-Attack → similar move
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, HEADBUTT ; Take Down → tutor move
	learnset 23, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 27, CALM_MIND
	learnset 30, STEEL_WING_PSYSHIELD_BASH ; Psyshield Bash
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, BODY_SLAM ; Role Play → Take Down
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, PSYSHOCK
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, ZEN_HEADBUTT
	learnset 40, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 43, THRASH ; Jump Kick → egg move
	learnset 49, SKILL_SWAP ; Imprison → tutor move
	learnset 50, HI_JUMP_KICK ; Captivate → new move
	learnset 50, CAPTIVATE
	learnset 55, POWER_WHIP_WOOD_HAMMER ; Me First → egg move
	learnset 60, DOUBLE_EDGE ; new move

evos_attacks Smeargle
	learnset 1, SKETCH
	learnset 5, SKETCH
	learnset 10, SKETCH
	learnset 15, SKETCH
	learnset 20, SKETCH
	learnset 25, SKETCH
	learnset 30, SKETCH
	learnset 35, SKETCH
	learnset 40, SKETCH
	learnset 45, SKETCH
	learnset 50, SKETCH
	learnset 55, SKETCH
	learnset 60, SKETCH
	learnset 65, SKETCH
	learnset 70, SKETCH
	learnset 75, SKETCH
	learnset 80, SKETCH
	learnset 85, SKETCH
	learnset 90, SKETCH
	learnset 95, SKETCH
	learnset 100, SKETCH

	evos_attacks Tyrogue
	evo_data EVOLVE_STAT, 20, ATK_LT_DEF, HITMONCHAN
	evo_data EVOLVE_STAT, 20, ATK_GT_DEF, HITMONLEE
	evo_data EVOLVE_STAT, 20, ATK_EQ_DEF, HITMONTOP
	learnset 1, TACKLE_SCRATCH
	learnset 1, RAGE ; Fake Out → event move
	learnset 1, FAKE_OUT
	learnset 1, FORESIGHT

	evos_attacks Hitmontop
	learnset 1, LOW_KICK ; Rolling Kick → HGSS tutor move ; evolution move
	learnset 1, BULK_UP ; Revenge → TM move
	learnset 1, FAKE_OUT
	learnset 6, FOCUS_ENERGY
	learnset 10, PURSUIT
	learnset 15, QUICK_ATTACK
	learnset 19, RAPID_SPIN
	learnset 24, FEINT_ATTACK ; Feint → new move
	learnset 28, COUNTER
	learnset 30, TELEPORT ; Coaching (TM move)
	learnset 33, DOUBLE_KICK ; Triple Kick (shares its slot)
	learnset 37, AGILITY_ROCK_POLISH
	learnset 38, DRILL_RUN
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 42, GYRO_BALL
	learnset 44, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 46, FORESIGHT ; Wide Guard + Quick Guard → new move
	learnset 48, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Victory Dance
	learnset 50, PROTECT ; Detect → similar move
	learnset 52, PLAY_ROUGH ; Thunder Kick (non-canon)
	learnset 55, CLOSE_COMBAT
	learnset 60, REVERSAL ; Endeavor → new move

	evos_attacks Smoochum
	evo_data EVOLVE_LEVEL, 30, JYNX
	learnset 1, LICK
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 4, EMBER ; Powder Snow
	learnset 8, METRO_TRANSFORM ; Copycat → Jynx RBY TM move
	learnset 11, ICY_WIND
	learnset 12, CONFUSION
	learnset 14, WING_ATTACK ; Covet
	learnset 16, THIEF ; Covet → similar move
	learnset 20, SING_HYPNOSIS_SPORE
	learnset 24, MEAN_LOOK_SPIDER_WEB ; Fake Tears → Mean Look
	learnset 24, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 26, FLATTER
	learnset 28, ICE_PUNCH_ICE_FANG
	learnset 28, PSYSHOCK
	learnset 30, FLAMETHROWER ; Freeze-Dry
	learnset 32, PSYCHIC_M
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 36, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 38, AMNESIA ; Spell Ward; new move
	learnset 40, NASTY_PLOT ; Mean Look → egg move
	learnset 42, FORESIGHT ; Aurora Veil; new move
	learnset 44, PERISH_SONG
	learnset 46, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 48, BLIZZARD
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Elekid
	evo_data EVOLVE_LEVEL, 30, ELECTABUZZ
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, THUNDERSHOCK
	learnset 8, LOW_KICK
	learnset 12, SWIFT
	learnset 15, BULK_UP ; Shock Wave → TM move
	learnset 16, SHOCKWAVE
	learnset 17, TAUNT
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 22, KARATE_CHOP ; Electro Ball → egg move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, LIGHT_SCREEN
	learnset 28, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 29, THUNDERPUNCH_THUNDER_FANG
	learnset 31, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 33, SCREECH ; Discharge → Screech
	learnset 35, DREAM_EATER ; Crystal Bolt
	learnset 36, CROSS_CHOP ; Screech → new move
	learnset 40, THUNDERBOLT
	learnset 43, THUNDER
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 47, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)

	evos_attacks Magby
	evo_data EVOLVE_LEVEL, 30, MAGMAR
	learnset 1, HAZE ; Smog → new move
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (stands in for Smog)
	learnset 1, LEER
	learnset 5, EMBER
	learnset 8, SMOKESCREEN_FLASH
	learnset 12, FEINT_ATTACK
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 19, LOW_KICK ; Clear Smog → HGSS tutor move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 24, BUBBLE_BEAM ; Laughing Gas
	learnset 26, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 29, FIRE_PUNCH_FIRE_FANG
	learnset 31, MOONBLAST ; Boil
	learnset 33, SUNNY_DAY ; Lava Plume → Sunny Day
	learnset 36, FOCUS_BLAST ; Sunny Day → TM move
	learnset 40, FLAMETHROWER
	learnset 43, FIRE_BLAST
	learnset 44, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Miltank
	learnset 1, TACKLE_SCRATCH
	learnset 3, GROWL
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 8, STOMP_DIRE_CLAW
	learnset 11, FRESH_SNACK_RECOVER ; Milk Drink → similar move
	learnset 15, DIZZY_PUNCH ; Bide → egg move
	learnset 19, ROLLOUT
	learnset 20, GROWTH_WORK_UP
	learnset 24, BODY_SLAM
	learnset 29, ZEN_HEADBUTT
	learnset 32, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 35, SEISMIC_TOSS_NIGHT_SHADE ; Captivate → egg move
	learnset 35, CAPTIVATE
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 41, GYRO_BALL
	learnset 45, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 48, HEAL_BELL
	learnset 50, REVERSAL ; Wake-Up Slap → egg move
	learnset 62, CROSS_CHOP ; Hammer Arm substitute
	learnset 69, DOUBLE_EDGE

	evos_attacks Blissey
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WING_ATTACK ; Covet
	learnset 5, LEER ; Tail Whip → similar move
	learnset 9, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Refresh → Happiny move
	learnset 12, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, FRESH_SNACK_RECOVER ; Soft-Boiled → similar move
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, METRO_TRANSFORM ; Bestow → egg move
	learnset 23, MINIMIZE
	learnset 28, COUNTER
	learnset 31, SING_HYPNOSIS_SPORE
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, CHARM ; Fling → Happiny move
	learnset 37, WISH
	learnset 39, HEAL_BELL ; Heal Pulse → HGSS tutor move
	learnset 50, LIGHT_SCREEN
	learnset 50, HYPER_VOICE
	learnset 57, SUBSTITUTE ; Healing Wish → TM move

	evos_attacks Raikou
	learnset 1, BITE
	learnset 1, LEER
	learnset 8, THUNDERSHOCK
	learnset 15, ROAR_SPELLBIND
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 22, QUICK_ATTACK
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 29, SPARK
	learnset 33, DREAM_EATER ; Crystal Bolt
	learnset 34, SHOCKWAVE
	learnset 36, REFLECT
	learnset 39, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 40, SIGNAL_BEAM
	learnset 43, CRUNCH
	learnset 47, THUNDERPUNCH_THUNDER_FANG ; Thunder Fang
	learnset 47, THUNDERBOLT
	learnset 50, WILD_CHARGE ; Thunder Fang → TM move
	learnset 50, CALM_MIND
	learnset 54, HEALINGLIGHT ; new move
	learnset 54, AURA_SPHERE
	learnset 57, EXTREMESPEED ; Discharge → event move
	learnset 60, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 64, EXTRASENSORY
	learnset 71, RAIN_DANCE
	learnset 92, THUNDER
	learnset 99, HIDDEN_POWER ; TM move

	evos_attacks Entei
	learnset 1, BITE
	learnset 1, LEER
	learnset 8, EMBER
	learnset 15, ROAR_SPELLBIND
	learnset 22, FIRE_SPIN_INFESTATION
	learnset 29, STOMP_DIRE_CLAW
	learnset 33, MOONBLAST ; Boil
	learnset 36, FLAMETHROWER
	learnset 39, CAPTIVATE
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 41, SCALD ; Scorching Sands (TM move)
	learnset 43, SWAGGER
	learnset 47, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 47, CRUNCH
	learnset 50, FLAME_CHARGE_ESPER_WING ; Fire Fang → TM move
	learnset 50, FLARE_BLITZ_WAVE_CRASH
	learnset 54, HEALINGLIGHT ; new move
	learnset 57, EXTREMESPEED ; Lava Plume → event move
	learnset 57, STONE_EDGE
	learnset 64, EXTRASENSORY
	learnset 64, POWER_WHIP_WOOD_HAMMER ; Sacred Fire
	learnset 71, FIRE_BLAST
	learnset 78, CALM_MIND
	learnset 99, HIDDEN_POWER ; TM move

	evos_attacks Suicune
	learnset 1, BITE
	learnset 1, LEER
	learnset 8, BUBBLE_BEAM
	learnset 15, RAIN_DANCE
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, GUST
	learnset 29, AURORA_BEAM
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, LIGHT_SCREEN ; Mist → new move
	learnset 39, CAPTIVATE
	learnset 43, MIRROR_COAT
	learnset 43, SURF
	learnset 47, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 50, AIR_SLASH ; Ice Fang → event move
	learnset 50, CALM_MIND
	learnset 54, HEALINGLIGHT ; new move
	learnset 54, ICE_BEAM
	learnset 57, EXTREMESPEED ; Tailwind → event move
	learnset 60, TAILWIND ; new move
	learnset 64, EXTRASENSORY
	learnset 71, HYDRO_PUMP_ARMOR_CANNON
	learnset 85, HYPER_BEAM ; Blizzard → TM move
	learnset 92, BLIZZARD
	learnset 99, HIDDEN_POWER ; TM move

	evos_attacks Larvitar
	evo_data EVOLVE_LEVEL, 30, PUPITAR
	learnset 1, TACKLE_SCRATCH ; Sw/Sh move
	learnset 1, BITE
	learnset 1, LEER
	learnset 5, SANDSTORM
	learnset 10, SCREECH
	learnset 14, RAGE ; Chip Away → event move
	learnset 19, ROCK_SLIDE
	learnset 23, SCARY_FACE_STRING_SHOT
	learnset 25, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, THRASH
	learnset 30, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, TAUNT
	learnset 32, DARK_PULSE
	learnset 35, HI_JUMP_KICK ; Dragon Tail
	learnset 37, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Payback → HGSS tutor move
	learnset 41, CRUNCH
	learnset 46, EARTHQUAKE
	learnset 50, STONE_EDGE
	learnset 55, OUTRAGE ; Hyper Beam → HGSS tutor move
	learnset 61, HYPER_BEAM
	learnset 68, CLOSE_COMBAT ; new move

	evos_attacks Pupitar
	evo_data EVOLVE_LEVEL, 55, TYRANITAR
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; evolution move
	learnset 1, TACKLE_SCRATCH ; Sw/Sh move
	learnset 1, BITE
	learnset 1, LEER
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 5, SANDSTORM
	learnset 10, SCREECH
	learnset 14, RAGE ; Chip Away → event move
	learnset 19, ROCK_SLIDE
	learnset 23, SCARY_FACE_STRING_SHOT
	learnset 25, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, THRASH
	learnset 30, TAUNT
	learnset 34, DARK_PULSE
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 41, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Payback → HGSS tutor move
	learnset 47, CRUNCH
	learnset 54, EARTHQUAKE
	learnset 60, STONE_EDGE
	learnset 67, OUTRAGE ; Hyper Beam → HGSS tutor move
	learnset 75, HYPER_BEAM
	learnset 84, CLOSE_COMBAT ; new move

	evos_attacks Tyranitar
	learnset 1, STOMP_DIRE_CLAW ; evolution move
	learnset 1, LOW_KICK ; HGSS tutor move
	learnset 1, DRAGONBREATH ; GSC TM move
	learnset 1, TACKLE_SCRATCH ; Sw/Sh move
	learnset 1, BITE
	learnset 1, LEER
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 5, SANDSTORM
	learnset 10, SCREECH
	learnset 14, RAGE ; Chip Away → event move
	learnset 19, ROCK_SLIDE
	learnset 23, SCARY_FACE_STRING_SHOT
	learnset 25, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, THRASH
	learnset 30, TAUNT
	learnset 34, DARK_PULSE
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 41, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Payback → HGSS tutor move
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 47, CRUNCH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 54, EARTHQUAKE
	learnset 63, STONE_EDGE
	learnset 70, DRAGON_DANCE
	learnset 73, OUTRAGE ; Hyper Beam → HGSS tutor move
	learnset 82, HYPER_BEAM
	learnset 92, CLOSE_COMBAT ; new move

	evos_attacks Lugia
	learnset 1, DRAINING_KISS ; Storm Front
	learnset 9, GUST
	learnset 15, DRAGONBREATH ; Dragon Rush → GSC TM move
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 23, EXTRASENSORY
	learnset 25, ACID ; Air Cutter
	learnset 27, CHARM ; Feather Dance
	learnset 29, RAIN_DANCE
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, SHOCKWAVE
	learnset 37, HYDRO_PUMP_ARMOR_CANNON
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 43, DRAGON_PULSE_POLLEN_PUFF ; Aeroblast → TM move
	learnset 45, DIZZY_PUNCH ; Dragon Rush
	learnset 47, CAPTIVATE
	learnset 47, PSYSHOCK
	learnset 50, PETAL_DANCE_AEROBLAST ; Aeroblast
	learnset 53, VENOSHOCK ; Gravel Storm (new move)
	learnset 57, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 61, HEALINGLIGHT ; new move
	learnset 65, SAFEGUARD
	learnset 71, FRESH_SNACK_RECOVER
	learnset 79, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 85, REFLECT ; Natural Gift → TM move
	learnset 93, CALM_MIND
	learnset 99, HURRICANE ; Sky Attack → new move

	evos_attacks HoOh
	learnset 1, DRAINING_KISS ; Storm Front
	learnset 9, GUST
	learnset 15, DRAGONBREATH ; Brave Bird → GSC TM move
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 23, EXTRASENSORY
	learnset 25, ACID ; Air Cutter
	learnset 27, CHARM ; Feather Dance
	learnset 29, SUNNY_DAY
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, MOONBLAST ; Boil
	learnset 35, SHOCKWAVE
	learnset 37, FIRE_BLAST
	learnset 40, SCALD ; Scorching Sands (TM move)
	learnset 43, SOLAR_BEAM ; Sacred Fire → Solar Beam
	learnset 46, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 47, CAPTIVATE
	learnset 50, POWER_WHIP_WOOD_HAMMER ; Sacred Fire
	learnset 54, VENOSHOCK ; Gravel Storm (new move)
	learnset 57, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 61, HEALINGLIGHT ; new move
	learnset 65, SAFEGUARD
	learnset 71, FRESH_SNACK_RECOVER
	learnset 79, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 85, LIGHT_SCREEN ; Natural Gift → TM move
	learnset 93, CALM_MIND
	learnset 99, BRAVE_BIRD ; Sky Attack → Brave Bird

	evos_attacks Celebi
	learnset 1, LEECH_SEED
	learnset 1, CONFUSION
	learnset 1, FRESH_SNACK_RECOVER
	learnset 1, METRO_TRANSFORM ; Heal Bell → new move
	learnset 10, SAFEGUARD
	learnset 19, ENERGY_BALL ; Magical Leaf → TM move
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 24, PSYCHO_CUT
	learnset 28, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 32, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 37, BATON_PASS
	learnset 41, DRAGON_PULSE_POLLEN_PUFF
	learnset 46, MOONBLAST ; Natural Gift → new move
	learnset 55, LIGHT_SCREEN ; Heal Block → TM move
	learnset 64, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 73, HEAL_BELL ; Healing Wish → Heal Bell
	learnset 82, NASTY_PLOT ; Leaf Storm → event move
	learnset 86, OVERHEAT_LEAF_DRACO
	learnset 91, PERISH_SONG
	learnset 95, SUPER_FANG ; Solar Blade (TM move)
	learnset 100, AURA_SPHERE ; Sw/Sh move

	evos_attacks Azurill
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, MARILL
	learnset 1, WATER_GUN
	learnset 2, GROWL ; Tail Whip → new move
	learnset 5, FORESIGHT ; Water Sport → Marill egg move
	learnset 7, AQUA_JET ; Bubble → egg move
	learnset 10, CHARM
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, BUBBLE_BEAM
	learnset 16, SING_HYPNOSIS_SPORE ; Helping Hand → egg move
	learnset 20, ROLLOUT ; Slam → tutor move
	learnset 23, BODY_SLAM ; Bounce → egg move
	learnset 27, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Wynaut
	evo_data EVOLVE_LEVEL, 15, WOBBUFFET
	learnset 1, CHARM
	learnset 1, ENCORE
	learnset 1, AMNESIA
	learnset 1, COUNTER
	learnset 1, MIRROR_COAT
	learnset 1, SAFEGUARD
	learnset 1, DESTINY_BOND

	evos_attacks Ambipom
	learnset 1, HEADBUTT ; Dual Chop → tutor move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 4, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 8, MEGA_DRAIN ; Astonish
	learnset 11, BATON_PASS
	learnset 15, THIEF ; Tickle → TM move
	learnset 18, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 20, GROWTH_WORK_UP
	learnset 22, SWIFT
	learnset 24, TAUNT
	learnset 25, SCREECH
	learnset 27, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 29, AGILITY_ROCK_POLISH
	learnset 30, MAGNITUDE ; Bullet Seed (new move)
	learnset 32, DOUBLE_SLAP_PIN_MISSILE ; Double Hit → egg move
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, ACROBATICS ; Fling → TM move
	learnset 39, NASTY_PLOT
	learnset 43, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 47, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Mismagius
	learnset 1, POWER_GEM
	learnset 1, SHADOW_BALL ; Phantom Force → TM move
	learnset 1, MYSTIC_FIRE ; Mystical Fire
	learnset 1, DAZZLINGLEAM ; Magical Leaf → TM move ; evolution move
	learnset 1, GROWL
	learnset 1, TELEPORT ; Psywave → new move
	learnset 1, DISARM_VOICE ; new move
	learnset 1, CONFUSION ; Spite → new move
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, DIG_PHANTOM_FORCE_DIVE
	learnset 1, TAUNT
	learnset 1, PSYSHOCK
	learnset 5, CONFUSION ; Spite → new move
	learnset 8, DRAGON_RAGE ; Psywave
	learnset 10, MEGA_DRAIN ; Astonish
	learnset 14, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 19, MEAN_LOOK_SPIDER_WEB
	learnset 21, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 23, HEX
	learnset 26, INFERNAL_PARADE_BITTER_MALICE ; new move
	learnset 28, PSYBEAM
	learnset 29, FLATTER
	learnset 32, PAIN_SPLIT
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 37, DESTINY_BOND ; Payback → egg move
	learnset 39, PSYSHOCK
	learnset 41, SHADOW_BALL
	learnset 43, AMNESIA ; Spell Ward; new move
	learnset 44, DAZZLE ; Séance
	learnset 46, PERISH_SONG
	learnset 47, HEAL_BELL ; Magus Robe; new move
	learnset 48, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 50, DAZZLINGLEAM ; Grudge → TM move
	learnset 50, SHELL_SMASH ; Grudge
	learnset 55, POWER_GEM
	learnset 62, NASTY_PLOT ; egg move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Honchkrow
	learnset 1, SUCKER_PUNCH
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, PURSUIT
	learnset 1, HAZE
	learnset 1, WING_ATTACK
	learnset 1, TAUNT
	learnset 1, NIGHT_SLASH ; evolution move
	learnset 1, ACID ; Air Cutter
	learnset 1, BUG_BITE ; Pluck (TM move)
	learnset 23, CHARM ; Feather Dance
	learnset 25, FLATTER
	learnset 30, SNARL ; SNARL
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, SHELL_SMASH ; Grudge
	learnset 35, NASTY_PLOT
	learnset 36, TELEPORT ; Parting Shot (new move)
	learnset 38, MINIMIZE ; Defog (new move)
	learnset 45, FOUL_PLAY
	learnset 48, VENOSHOCK ; Gravel Storm (new move)
	learnset 52, TAILWIND ; new move
	learnset 55, PERISH_SONG ; Night Slash → egg move
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 65, BRAVE_BIRD ; Quash → egg move
	learnset 75, DARK_PULSE

	evos_attacks Bonsly
	evo_data EVOLVE_MOVE, ROCK_THROW_VINE_WHIP, SUDOWOODO
	learnset 1, CHARM ; Fake Tears → new move
	learnset 1, SUBSTITUTE ; Copycat → Sudowoodo event move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 5, REVERSAL ; Flail → similar move
	learnset 8, LOW_KICK
	learnset 12, LEER ; Rock Throw → new move
	learnset 15, ROCK_THROW_VINE_WHIP ; Mimic → Rock Throw
	learnset 19, FEINT_ATTACK
	learnset 20, TAUNT
	learnset 22, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Rock Tomb → new move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, FLATTER
	learnset 26, PROTECT ; Block → TM move
	learnset 29, ROCK_SLIDE
	learnset 33, COUNTER
	learnset 36, SUCKER_PUNCH
	learnset 40, DOUBLE_EDGE
	learnset 43, HEAD_SMASH

	evos_attacks MimeJr
	evo_data EVOLVE_LOCATION, ICE_PATH, MR__MIME, GALARIAN_FORM
	evo_data EVOLVE_LEVEL, 30, MR__MIME, PLAIN_FORM
	evo_data EVOLVE_ITEM, ICE_STONE, MR__MIME, GALARIAN_FORM
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, CONFUSION
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 4, SING_HYPNOSIS_SPORE ; Copycat → egg move
	learnset 8, CALM_MIND ; Meditate → TM move
	learnset 11, DOUBLE_SLAP_PIN_MISSILE
	learnset 13, PROTECT ; Mimic → event move
	learnset 15, METRO_TRANSFORM ; Psywave → RBY TM move
	learnset 16, DRAGON_RAGE ; Psywave
	learnset 18, ENCORE
	learnset 20, TAUNT
	learnset 22, LIGHT_SCREEN
	learnset 22, REFLECT
	learnset 25, PSYBEAM
	learnset 27, FIRE_SPIN_INFESTATION ; new move
	learnset 29, SUBSTITUTE
	learnset 32, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Recycle → egg move
	learnset 32, PSYSHOCK
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 35, DAZZLE
	learnset 36, TRICK
	learnset 37, DAZZLINGLEAM
	learnset 39, PSYCHIC_M
	learnset 41, AMNESIA ; Spell Ward; new move
	learnset 43, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Role Play → egg move
	learnset 46, BATON_PASS
	learnset 48, THUNDERBOLT
	learnset 50, SAFEGUARD
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Happiny
	evo_data EVOLVE_HOLDING, OVAL_STONE, TR_MORNDAY, CHANSEY
	learnset 1, MINIMIZE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, METRO_TRANSFORM ; Copycat → egg move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 12, DISARM_VOICE
	learnset 16, WING_ATTACK ; Covet
	learnset 20, CHARM

	evos_attacks Munchlax
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, SNORLAX
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Recycle → event move
	learnset 1, METRO_TRANSFORM
	learnset 1, TACKLE_SCRATCH
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 9, AMNESIA
	learnset 12, LICK
	learnset 12, WING_ATTACK ; Covet
	learnset 17, RAGE ; Chip Away → RBY TM move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, BODY_SLAM
	learnset 28, SCREECH ; Stockpile → Screech
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, PROTECT ; Swallow → TM move
	learnset 36, ROLLOUT
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 41, OUTRAGE ; Fling → HGSS tutor move
	learnset 44, BELLY_DRUM
	learnset 49, CRUNCH ; Natural Gift → Snorlax move
	learnset 50, GUNK_SHOT ; Snatch → egg move
	learnset 57, DOUBLE_EDGE ; Last Resort → egg move

	evos_attacks Mantyke
	evo_data EVOLVE_PARTY, REMORAID, MANTINE
	learnset 1, GUST ; event move
	learnset 1, TACKLE_SCRATCH
	learnset 1, WATER_GUN ; Bubble → similar move
	learnset 3, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 7, BUBBLE_BEAM
	learnset 14, WING_ATTACK
	learnset 16, HEADBUTT
	learnset 19, WATER_PULSE
	learnset 23, AQUA_JET ; Wide Guard → new move
	learnset 27, BODY_SLAM
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 32, AGILITY_ROCK_POLISH
	learnset 36, AIR_SLASH
	learnset 37, TAILWIND ; new move
	learnset 39, ROOST ; Aqua Ring → similar move
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 46, MIRROR_COAT ; Bounce → Dream World move
	learnset 49, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Weavile
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 1, TAUNT
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, ICE_SHARD_BULLET_PUNCH ; Icy Wind → Ice Shard
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, NASTY_PLOT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, ICICLE_CRASH ; Fling → egg move
	learnset 30, FLATTER
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, SCREECH
	learnset 35, NIGHT_SLASH
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, PSYCHO_CUT
	learnset 40, HEALINGLIGHT ; Snatch → event move (Moonlight)
	learnset 42, FOUL_PLAY ; tutor move
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 47, CRUNCH ; Dark Pulse → new move
	learnset 51, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Magnezone
	learnset 1, TRI_ATTACK ; evolution move
	learnset 1, MIRROR_COAT
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, TACKLE_SCRATCH
	learnset 5, THUNDERSHOCK
	learnset 7, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 11, QUICK_ATTACK ; Magnet Bomb → TCG move
	learnset 13, LIGHT_SCREEN
	learnset 15, DRAGON_RAGE ; Sonic Boom
	learnset 17, DOUBLE_TEAM
	learnset 19, SPARK
	learnset 21, SWIFT ; Mirror Shot → TM move
	learnset 23, OCTAZOOKA_MIRROR_SHOT ; Mirror Shot → TM move
	learnset 24, SHOCKWAVE
	learnset 25, SCREECH ; Metal Sound → Screech
	learnset 26, MYSTIC_FIRE ; Electroweb
	learnset 27, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 29, THUNDERBOLT ; Electro Ball → TM move
	learnset 33, FLASH_CANNON
	learnset 36, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 39, EXPLOSION ; Screech → TM move
	learnset 43, HIDDEN_POWER ; Discharge → TM move
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 46, TAILWIND ; Magnet Rise
	learnset 49, AGILITY_ROCK_POLISH ; Lock-On → event move
	learnset 51, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 53, GYRO_BALL ; Magnet Rise → Gyro Ball
	learnset 56, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 59, THUNDER ; Gyro Ball → TM move
	learnset 63, ZAP_CANNON_LIGHT_OF_RUIN

	evos_attacks Lickilicky
	learnset 1, LICK
	learnset 5, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 9, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 13, KNOCK_OFF
	learnset 17, WRAP
	learnset 21, STOMP_DIRE_CLAW
	learnset 25, DISABLE
	learnset 29, HEADBUTT ; Slam → TM move
	learnset 33, ROLLOUT
	learnset 37, SCREECH ; Chip Away → Screech
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, AMNESIA ; Me First → egg move
	learnset 45, BODY_SLAM ; Refresh → egg move
	learnset 49, CURSE ; Screech → egg move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, POWER_WHIP_WOOD_HAMMER
	learnset 57, BELLY_DRUM ; Wring Out → egg move
	learnset 61, GYRO_BALL

	evos_attacks Rhyperior
	learnset 1, OUTRAGE ; Hammer Arm → HGSS tutor move ; evolution move
	learnset 1, POISON_JAB
	learnset 1, TACKLE_SCRATCH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand-Attack → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 3, HEADBUTT
	learnset 6, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Attack → similar move
	learnset 9, SCARY_FACE_STRING_SHOT
	learnset 13, MAGNITUDE ; Smack Down → egg move
	learnset 17, STOMP_DIRE_CLAW
	learnset 21, BULLDOZE
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Chip Away → HGSS tutor move
	learnset 27, SCALD ; Scorching Sands (TM move)
	learnset 29, ROCK_BLAST
	learnset 31, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 33, BODY_SLAM ; Drill Run → Take Down
	learnset 35, DRILL_RUN
	learnset 37, STONE_EDGE ; Take Down → Stone Edge
	learnset 39, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 41, DOUBLE_EDGE ; Double Edge → event move
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 48, EARTHQUAKE
	learnset 52, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 55, CLOSE_COMBAT ; Megahorn → new move
	learnset 58, CRUNCH
	learnset 62, POWER_WHIP_WOOD_HAMMER ; Horn Drill → Megahorn
	learnset 69, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Rock Wrecker

	evos_attacks Tangrowth
	learnset 1, WRAP ; Constrict → similar move
	learnset 4, SLEEP_POWDER
	learnset 7, ROCK_THROW_VINE_WHIP
	learnset 10, ABSORB
	learnset 14, POISONPOWDER_POISON_GAS
	learnset 17, PROTECT ; Bind → TM move
	learnset 20, GROWTH_WORK_UP
	learnset 23, MEGA_DRAIN
	learnset 27, KNOCK_OFF
	learnset 30, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 33, HEALINGLIGHT ; Natural Gift → new move
	learnset 36, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 40, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 43, BODY_SLAM ; Slam → similar move
	learnset 46, PAIN_SPLIT ; Tickle → HGSS tutor move
	learnset 48, SWORDS_DANCE ; Wring Out → TM move
	learnset 50, BATON_PASS ; Grassy Terrain → new move
	learnset 50, OVERHEAT_LEAF_DRACO
	learnset 53, POWER_WHIP_WOOD_HAMMER
	learnset 63, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Electivire
	learnset 1, CLOSE_COMBAT ; evolution move
	learnset 1, FIRE_PUNCH_FIRE_FANG
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, THUNDERSHOCK
	learnset 8, LOW_KICK
	learnset 12, SWIFT
	learnset 15, BULK_UP ; Shock Wave → TM move
	learnset 16, SHOCKWAVE
	learnset 17, TAUNT
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 22, KARATE_CHOP ; Electro Ball → egg move
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, LIGHT_SCREEN
	learnset 29, THUNDERPUNCH_THUNDER_FANG
	learnset 33, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 36, SCREECH ; Discharge → Screech
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 39, SIGNAL_BEAM
	learnset 40, DREAM_EATER ; Crystal Bolt
	learnset 42, CROSS_CHOP ; Screech → new move
	learnset 46, PLAY_ROUGH ; Thunder Kick (non-canon)
	learnset 49, THUNDERBOLT
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, THUNDER
	learnset 58, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)
	learnset 62, GIGA_IMPACT
	learnset 66, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 70, WILD_CHARGE

	evos_attacks Magmortar
	learnset 1, FLASH_CANNON ; evolution move
	learnset 1, THUNDERPUNCH_THUNDER_FANG
	learnset 1, HAZE ; Smog → new move
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas (stands in for Smog)
	learnset 1, LEER
	learnset 5, EMBER
	learnset 8, SMOKESCREEN_FLASH
	learnset 12, FEINT_ATTACK
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 17, TAUNT
	learnset 19, LOW_KICK ; Clear Smog → HGSS tutor move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Flame Burst → TM move
	learnset 24, BUBBLE_BEAM ; Laughing Gas
	learnset 26, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 29, FIRE_PUNCH_FIRE_FANG
	learnset 31, SCALD ; Scorching Sands (TM move)
	learnset 33, MOONBLAST ; Boil
	learnset 36, SUNNY_DAY ; Lava Plume → Sunny Day
	learnset 42, FOCUS_BLAST ; Sunny Day → TM move
	learnset 49, FLAMETHROWER
	learnset 50, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, FIRE_BLAST
	learnset 62, HYPER_BEAM
	learnset 68, HYDRO_PUMP_ARMOR_CANNON ; Armor Cannon

	evos_attacks Togekiss
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, DISARM_VOICE ; evolution move
	learnset 1, HURRICANE ; Sky Attack → new move
	learnset 1, EXTREMESPEED
	learnset 1, AURA_SPHERE
	learnset 1, AIR_SLASH
	learnset 1, PLAY_ROUGH ; Sw/Sh move
	learnset 1, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Sw/Sh move
	learnset 1, WISH
	learnset 1, CAPTIVATE ; new move
	learnset 1, PSYSHOCK
	learnset 1, WING_ATTACK ; Covet (tutor or egg move)
	learnset 1, ACID ; Air Cutter
	learnset 20, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 25, BUG_BITE ; Pluck (TM move)
	learnset 35, TAILWIND ; new move
	learnset 38, MINIMIZE ; Defog (new move)
	learnset 50, MOONBLAST ; non-canon
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Yanmega
	learnset 1, DRAGONBREATH ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, TACKLE_SCRATCH
	learnset 1, FORESIGHT
	learnset 1, BUG_BITE
	learnset 6, QUICK_ATTACK
	learnset 11, DOUBLE_TEAM
	learnset 14, GUST
	learnset 14, ACID ; Air Cutter
	learnset 17, PROTECT ; Detect → similar move
	learnset 20, DRAGON_RAGE ; Supersonic → new move
	learnset 27, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Uproar → Supersonic
	learnset 30, PURSUIT
if DEF(FAITHFUL)
	learnset 33, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
else
	learnset 35, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 36, TAILWIND ; new move
endc
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 38, SLASH ; Feint → Slash
	learnset 40, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 43, WING_ATTACK ; Slash → Wing Attack
	learnset 46, SCREECH
	learnset 49, U_TURN
	learnset 54, AIR_SLASH
	learnset 57, BUG_BUZZ
	learnset 62, FLY ; new move

	evos_attacks Leafeon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, RAZOR_LEAF ; evolution move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, HEADBUTT
	learnset 20, ENERGY_BALL ; Magical Leaf → TM move
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 29, SWORDS_DANCE
	learnset 30, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Sappy Seed (LGPE move)
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 33, HEALINGLIGHT ; Synthesis → similar move
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, SEED_BOMB ; Sunny Day → tutor move
	learnset 39, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, SUNNY_DAY ; Leaf Blade → Sunny Day
	learnset 45, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 50, OVERHEAT_LEAF_DRACO
	learnset 60, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Glaceon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, ICY_WIND ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 13, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, WATER_PULSE
	learnset 20, ICE_SHARD_BULLET_PUNCH ; Ice Fang → Ice Shard
	learnset 20, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, HAIL ; Ice Shard → Hail
	learnset 29, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, FLASH_CANNON ; Freezy Frost (LGPE move)
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, MIRROR_COAT
	learnset 34, FLAMETHROWER ; Freeze-Dry
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, ICE_BEAM ; Hail → TM move
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 43, FORESIGHT ; Aurora Veil; new move
	learnset 45, BLIZZARD

	evos_attacks Mamoswine
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 1, PECK
	learnset 1, FORESIGHT ; Odor Sleuth → similar move
	learnset 1, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 5, BITE ; Mud Sport → egg move
	learnset 8, EMBER ; Powder Snow
	learnset 11, MUD_SLAP_TWIN_BEAM
	learnset 14, ENDURE
	learnset 15, ICE_SHARD_BULLET_PUNCH
	learnset 18, MAGNITUDE ; Mud Bomb → new move
	learnset 21, HAIL
	learnset 24, AVALANCHE ; Ice Fang → egg move
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, BODY_SLAM
	learnset 31, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 34, ROCK_BLAST ; Double Hit → Sw/Sh move
	learnset 37, BULLDOZE ; Mist → TM move
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 41, THRASH
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 46, EARTHQUAKE
	learnset 49, EXTREMESPEED ; Superpower
	learnset 52, BLIZZARD
	learnset 58, SCARY_FACE_STRING_SHOT

	evos_attacks PorygonZ
	learnset 1, TRICK_ROOM
	learnset 1, TACKLE_SCRATCH
	learnset 1, NASTY_PLOT ; evolution move
	learnset 7, PSYBEAM
	learnset 12, AGILITY_ROCK_POLISH
	learnset 18, FRESH_SNACK_RECOVER
	learnset 20, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, GROWTH_WORK_UP ; Magnet Rise → new move
	learnset 24, TAILWIND ; Magnet Rise
	learnset 26, AURORA_BEAM ; Signal Beam → new move
	learnset 29, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 31, SHOCKWAVE
	learnset 34, PAIN_SPLIT ; Embargo → HGSS tutor move
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 37, PSYSHOCK
	learnset 38, TRI_ATTACK
	learnset 40, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Discharge → event move
	learnset 45, THUNDERBOLT ; Lock-On → TM move
	learnset 47, ICE_BEAM
	learnset 56, MIRROR_COAT ; Magic Coat → new move
	learnset 62, ZAP_CANNON_LIGHT_OF_RUIN
	learnset 67, HYPER_BEAM

	evos_attacks Sylveon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, DISARM_VOICE ; evolution move
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 9, DOUBLE_KICK ; Baby-Doll Eyes → LGPE move
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, SWIFT
	learnset 20, DRAINING_KISS
	learnset 23, CAPTIVATE ; new move
	learnset 25, SKILL_SWAP
	learnset 27, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 28, DAZZLE
	learnset 29, HEAL_BELL ; Misty Terrain → HGSS tutor move
	learnset 30, STRANGE_STEAM ; Sparkly Swirl (LGPE move)
	learnset 31, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 33, LIGHT_SCREEN
	learnset 35, SING_HYPNOSIS_SPORE
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, MOONBLAST
	learnset 39, MYSTIC_FIRE
	learnset 39, PSYSHOCK
	learnset 41, DOUBLE_EDGE ; Last Resort → tutor move
	learnset 45, PLAY_ROUGH ; Psych Up → new move

	evos_attacks Perrserker
	learnset 1, IRON_HEAD_HYPER_FANG ; evolution move
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, PLAY_ROUGH ; Iron Defense → TR move
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, FAKE_OUT
	learnset 1, GROWL
	learnset 1, HONE_CLAWS
	learnset 1, TACKLE_SCRATCH
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 12, PAY_DAY
	learnset 16, METAL_CLAW
	learnset 20, PURSUIT ; Taunt → new move
	learnset 20, TAUNT
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, SWAGGER
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 36, SCREECH
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SLASH
	learnset 42, CEASELESS_EDGE_STONE_AXE
	learnset 48, CRUNCH ; Metal Sound → TR move
	learnset 48, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 54, THRASH
	learnset 56, CAPTIVATE
	learnset 60, CLOSE_COMBAT ; TR move
	learnset 64, RAGE ; VikingCleave (shares its slot)

	evos_attacks Cursola
	learnset 1, PERISH_SONG
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, DISABLE
	learnset 15, HAZE ; Spite → egg move
	learnset 20, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 25, HEX
	learnset 30, CURSE
	learnset 35, GIGA_DRAIN_PARABOLIC_CHARGE ; Strength Sap → TM move
	learnset 35, TRICK ; Strength Sap
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, POWER_GEM
	learnset 42, DAZZLE ; Séance
	learnset 45, SEISMIC_TOSS_NIGHT_SHADE
	learnset 50, HYDRO_PUMP_ARMOR_CANNON ; Grudge → TR move
	learnset 50, SHELL_SMASH ; Grudge
	learnset 55, MIRROR_COAT

	evos_attacks SirfetchD
	learnset 1, CUT ; Fury Cutter → HM move
	learnset 1, COUNTER ; Iron Defense → egg move ; evolution move
	learnset 1, QUICK_ATTACK ; First Impression → egg move
	learnset 1, PECK
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 1, LEER
	learnset 1, FAKE_OUT ; First Impression
if DEF(FAITHFUL)
	learnset 15, ROCK_SMASH
else
	learnset 15, REVERSAL ; Rock Smash → TM move
endc
	learnset 20, FEINT_ATTACK ; Brutal Swing → similar move
	learnset 21, ACID ; Air Cutter
	learnset 23, CHARM ; Feather Dance
	learnset 25, PROTECT ; Detect → similar move
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 30, KNOCK_OFF
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, STEEL_WING_PSYSHIELD_BASH ; Defog → TM move
	learnset 35, MINIMIZE ; Defog (new move)
	learnset 37, TAILWIND ; new move
if DEF(FAITHFUL)
	learnset 40, NIGHT_SLASH ; Brick Break → egg move
else
	learnset 40, ROCK_SMASH ; Brick Break
endc
	learnset 45, SWORDS_DANCE
	learnset 47, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 50, BODY_SLAM ; Slam → TR move
	learnset 55, POISON_JAB ; Leaf Blade → TR move
	learnset 55, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 60, CLOSE_COMBAT ; Final Gambit → TR move
	learnset 62, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; No Retreat
	learnset 65, BRAVE_BIRD
	learnset 70, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Meteor Assault
	learnset 75, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks MrMimeGalarian
	evo_data EVOLVE_LEVEL, 42, MR__RIME
	MrRimeEvosAttacks:
	learnset 1, FRESH_SNACK_RECOVER ; Slack Off → similar move
	learnset 1, ENCORE
	learnset 1, PROTECT
	learnset 1, LIGHT_SCREEN
	learnset 1, REFLECT
	learnset 1, SAFEGUARD
	learnset 1, DAZZLINGLEAM
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, RAPID_SPIN
	learnset 1, BATON_PASS
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (Mr. Rime move)
	learnset 12, CONFUSION
	learnset 16, METRO_TRANSFORM ; Ally Switch → TR move
	learnset 20, ICY_WIND
	learnset 24, DOUBLE_KICK
	learnset 26, FIRE_SPIN_INFESTATION ; new move
	learnset 28, PSYBEAM
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, SING_HYPNOSIS_SPORE
	learnset 34, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 36, MIRROR_COAT
	learnset 38, TAUNT
	learnset 38, PSYSHOCK
	learnset 40, SUCKER_PUNCH
	learnset 42, AMNESIA ; Spell Ward; new move
	learnset 44, ICE_BEAM ; Freeze-Dry → TR move
	learnset 46, DAZZLE
	learnset 48, PSYCHIC_M
	learnset 52, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Teeter Dance → egg move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Wyrdeer
	learnset 1, EXTRASENSORY ; evolution move
	learnset 1, TACKLE_SCRATCH
	learnset 3, LEER
	learnset 7, MEGA_DRAIN ; Astonish
	learnset 10, SING_HYPNOSIS_SPORE
	learnset 13, STOMP_DIRE_CLAW
	learnset 16, MUD_SLAP_TWIN_BEAM ; Sand-Attack → similar move
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, HEADBUTT ; Take Down → tutor move
	learnset 23, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 27, CALM_MIND
	learnset 30, STEEL_WING_PSYSHIELD_BASH ; Psyshield Bash
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, BODY_SLAM ; Role Play → Take Down
	learnset 36, PSYSHOCK
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, ZEN_HEADBUTT
	learnset 40, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 43, THRASH ; Jump Kick → egg move
	learnset 49, SKILL_SWAP ; Imprison → tutor move
	learnset 55, HI_JUMP_KICK ; Captivate → new move
	learnset 55, CAPTIVATE
	learnset 60, POWER_WHIP_WOOD_HAMMER ; Me First → egg move
	learnset 65, DOUBLE_EDGE ; new move

	evos_attacks Kleavor
	learnset 1, ROCK_THROW_VINE_WHIP ; evolution move
	learnset 1, QUICK_ATTACK
	learnset 1, LEER
	learnset 5, FOCUS_ENERGY
	learnset 9, PURSUIT
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 17, AGILITY_ROCK_POLISH
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, AERIAL_ACE
	learnset 23, ACID ; Air Cutter
	learnset 25, BUG_BITE ; Fury Cutter → similar move
	learnset 29, SLASH
	learnset 33, THUNDER_WAVE_GLARE_STUN_SPORE ; Razor Wind → new move
	learnset 35, PSYCHO_CUT
	learnset 37, DEFENSE_CURL_WITHDRAW_HARDEN ; Stealth Rock → new move
	learnset 41, X_SCISSOR
	learnset 45, CRUNCH ; Night Slash → Prism tutor move
	learnset 49, CLOSE_COMBAT ; Double Hit → SV TM move
	learnset 50, CEASELESS_EDGE_STONE_AXE ; Stone Axe
	learnset 57, SWORDS_DANCE
	learnset 65, NIGHT_SLASH

	evos_attacks UrsalunaPlain
	learnset 1, HEAD_SMASH ; Headlong Rush (evolution move)
	learnset 1, BULLDOZE
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, THIEF ; Covet → TM move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, HEALINGLIGHT ; Moonlight
	learnset 1, FOCUS_ENERGY ; Fake Tears → egg move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, WING_ATTACK ; Covet
	learnset 8, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 18, TAUNT
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, BELLY_DRUM ; Sweet Scent → egg move
	learnset 25, PLAY_ROUGH ; Play Nice → egg move
	learnset 29, SLASH
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 38, SCARY_FACE_STRING_SHOT
	learnset 41, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 45, SUNNY_DAY ; Twilight Night
	learnset 47, REST
	learnset 49, EARTHQUAKE ; High Horsepower → TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 58, THRASH
	learnset 67, CLOSE_COMBAT ; Hammer Arm → SV TM move
	learnset 76, DOUBLE_EDGE ; new move
	learnset 85, GUNK_SHOT ; SV TM move

	evos_attacks UrsalunaBloodmoon
	learnset 1, HEAD_SMASH ; Headlong Rush (evolution move)
	learnset 1, BULLDOZE
	learnset 1, GUNK_SHOT ; HGSS tutor move
	learnset 1, THIEF ; Covet → TM move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, HEALINGLIGHT ; Moonlight → similar move
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, WING_ATTACK ; Covet
	learnset 8, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 15, FEINT_ATTACK
	learnset 18, TAUNT
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → similar move
	learnset 25, SHADOW_BALL ; new move
	learnset 29, SLASH
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, SCARY_FACE_STRING_SHOT
	learnset 43, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Lumina Crash
	learnset 45, SUNNY_DAY ; Twilight Night
	learnset 47, REST
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, EARTH_POWER
	learnset 58, MOONBLAST
	learnset 62, PSYSHOCK ; Night Daze (non-canon)
	learnset 67, FOCUS_BLAST ; Hammer Arm → SV TM move
	learnset 76, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Blood Moon
	learnset 85, GUNK_SHOT ; SV TM move

	evos_attacks Sneasler
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, BITE ; Taunt → egg move
	learnset 1, TAUNT
	learnset 8, QUICK_ATTACK
	learnset 10, FEINT_ATTACK
	learnset 14, LOW_KICK ; Rock Smash → Low Kick
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, AGILITY_ROCK_POLISH
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, METAL_CLAW
	learnset 25, HONE_CLAWS
	learnset 28, POISON_JAB
	learnset 30, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 32, SCREECH
	learnset 35, SLASH
	learnset 40, SWORDS_DANCE
	learnset 44, X_SCISSOR ; Punishment → TM move
	learnset 47, CLOSE_COMBAT
	learnset 50, GUNK_SHOT ; SV TM move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Overqwil
	learnset 1, AQUA_JET ; Water Gun → SV TM move
	learnset 1, SPIKES
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISON_STING
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN ; Harden → TM move
	learnset 9, MINIMIZE
	learnset 12, FELL_STINGER
	learnset 13, DOUBLE_SLAP_PIN_MISSILE
	learnset 17, ROLLOUT
	learnset 21, TOXIC_SPIKES
	learnset 23, TAUNT
	learnset 25, PAIN_SPLIT ; Stockpile + Spit Up → HGSS move tutor
	learnset 27, WRAP ; Mortal Spin
	learnset 28, INFERNAL_PARADE_BITTER_MALICE ; Barb Barrage
	learnset 29, REVERSAL ; Revenge → Sw/Sh move
	learnset 31, DIG_PHANTOM_FORCE_DIVE
	learnset 33, WATER_PULSE ; Brine → TM move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, SIGNAL_BEAM ; SIGNAL BEAM
	learnset 37, CRUNCH ; Dark Pulse → SV TM move
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 41, BODY_SLAM
	learnset 45, AQUA_TAIL
	learnset 49, POISON_JAB
	learnset 53, DESTINY_BOND
	learnset 57, EXPLOSION ; Self-Destruct → similar move
	learnset 60, DOUBLE_EDGE ; Fell Stinger → event move

	evos_attacks Dudunsparce
	learnset 1, RAGE
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 3, ROLLOUT
	learnset 6, MEGA_DRAIN ; Astonish
	learnset 8, PURSUIT
	learnset 11, SCREECH
	learnset 13, MUD_SLAP_TWIN_BEAM
	learnset 14, KARATE_CHOP ; Poison Tail
	learnset 16, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Yawn → event move (Fury Attack)
	learnset 18, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 21, BODY_SLAM
	learnset 23, DRAGON_RAGE ; Drill Run → new move
	learnset 24, DRILL_RUN
	learnset 26, ROOST
	learnset 29, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 31, DRAGON_DANCE ; new move
	learnset 31, BULK_UP ; Coil
	learnset 32, GIGA_IMPACT ; Hyper Drill
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 34, TAILWIND ; new move
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 38, DOUBLE_EDGE
	learnset 39, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, EARTHQUAKE ; Endeavor → TM move
	learnset 43, AIR_SLASH
	learnset 44, DIZZY_PUNCH ; Dragon Rush
	learnset 46, HEX ; Dragon Rush → egg move
	learnset 48, ENDURE
	learnset 51, REVERSAL ; Flail → similar move
	learnset 53, HURRICANE
	learnset 56, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 58, OUTRAGE ; new move

	evos_attacks Clodsire
	learnset 1, POWER_WHIP_WOOD_HAMMER ; evolution move
	learnset 1, MUD_SLAP_TWIN_BEAM ; Mud Shot → similar move
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, TACKLE_SCRATCH
	learnset 9, POISON_STING ; Poison Tail → similar move
	learnset 12, KARATE_CHOP ; Poison Tail
	learnset 15, HEADBUTT ; Slam → tutor move
	learnset 19, FRESH_SNACK_RECOVER ; Mud Bomb → egg move
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, AMNESIA
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 31, BELLY_DRUM ; Yawn → event move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, EARTHQUAKE
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 41, POISON_JAB
	learnset 48, TOXIC_SPIKES
	learnset 53, GUNK_SHOT ; Sludge Wave → similar move

	evos_attacks Annihilape
	learnset 1, SHADOW_CLAW ; Shadow Punch → similar move ; evolution move
	learnset 1, OUTRAGE
	learnset 1, RAGE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LOW_KICK
	learnset 1, LEER
	learnset 1, FOCUS_ENERGY
	learnset 5, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes → similar move
	learnset 8, KARATE_CHOP
	learnset 10, TAUNT
	learnset 12, PURSUIT
	learnset 15, SEISMIC_TOSS_NIGHT_SHADE
	learnset 19, SWAGGER
	learnset 22, CROSS_CHOP
	learnset 26, REVERSAL ; Assurance → egg move
	learnset 28, FIRE_PUNCH_FIRE_FANG
	learnset 28, ICE_PUNCH_ICE_FANG
	learnset 28, THUNDERPUNCH_THUNDER_FANG
	learnset 30, FEINT_ATTACK ; Punishment → new move
	learnset 32, SHELL_SMASH ; Grudge
	learnset 35, THRASH
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, CLOSE_COMBAT
	learnset 42, DAZZLE ; Séance
	learnset 44, SCREECH
	learnset 48, GUNK_SHOT ; Stomping Tantrum → HGSS tutor move
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, OUTRAGE
	learnset 58, DRAIN_PUNCH

	evos_attacks Torkoal
	learnset 1, EMBER
	learnset 1, MUD_SLAP_TWIN_BEAM ; Smog → HGSS tutor move
	learnset 4, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 8, RAPID_SPIN
	learnset 12, SMOKESCREEN_FLASH
	learnset 16, HAZE ; Clear Smog → similar move
	learnset 20, FLAME_CHARGE_ESPER_WING ; Flame Wheel → new move
	learnset 22, BUBBLE_BEAM ; Laughing Gas
	learnset 24, PROTECT
	learnset 28, FIRE_SPIN_INFESTATION ; Lava Plume → TM move
	learnset 30, SCALD ; Scorching Sands (TM move)
	learnset 32, BODY_SLAM
	learnset 34, MOONBLAST ; Boil
	learnset 36, CURSE ; Iron Defense → Curse
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, FLAMETHROWER
	learnset 43, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 44, ROLLOUT ; Curse → HGSS tutor move
	learnset 48, AMNESIA
	learnset 50, STRANGE_STEAM
	learnset 52, SLUDGE_BOMB ; Inferno → TM move
	learnset 56, SHELL_SMASH
	learnset 60, FIRE_BLAST

	evos_attacks Feebas
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, MILOTIC
	learnset 1, TACKLE_SCRATCH
	learnset 15, REVERSAL ; Flail → event move
	learnset 20, DAZZLE
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)

	evos_attacks Milotic
	learnset 1, TACKLE_SCRATCH
	learnset 1, REVERSAL ; Flail → event move
	learnset 1, WATER_GUN
	learnset 1, WATER_PULSE ; evolution move
	learnset 1, WRAP
	learnset 4, DISARM_VOICE
	learnset 8, GUST ; Twister → new move
	learnset 12, CALM_MIND ; Aqua Ring → new move
	learnset 15, SING_HYPNOSIS_SPORE ; Attract → egg move
	learnset 17, WHIRLPOOL
	learnset 20, FRESH_SNACK_RECOVER
	learnset 24, DRAGONBREATH ; Dragon Tail → egg move
	learnset 24, CAPTIVATE
	learnset 26, DRAINING_KISS
	learnset 28, AGILITY_ROCK_POLISH ; Recover → new move
	learnset 30, DAZZLE
	learnset 32, AQUA_TAIL
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, DIG_PHANTOM_FORCE_DIVE
	learnset 36, SAFEGUARD
	learnset 40, HURRICANE ; Surf → new move
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, RAIN_DANCE
	learnset 46, BULK_UP ; Coil
	learnset 48, HYDRO_PUMP_ARMOR_CANNON
	learnset 52, HYPER_BEAM
	learnset 58, DAZZLINGLEAM
	learnset 62, MOONBLAST ; non-canon

	evos_attacks Beldum
	evo_data EVOLVE_LEVEL, 20, METANG
	learnset 1, TACKLE_SCRATCH
	learnset 1, BODY_SLAM
	learnset 1, STEEL_WING_PSYSHIELD_BASH

	evos_attacks Metang
	evo_data EVOLVE_LEVEL, 45, METAGROSS
	learnset 1, TACKLE_SCRATCH
	learnset 1, BODY_SLAM
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, CONFUSION ; evolution move
	learnset 1, METAL_CLAW
	learnset 1, HONE_CLAWS
	learnset 6, ZEN_HEADBUTT
	learnset 12, RAPID_SPIN ; Magnet Rise → new move
	learnset 18, FLASH_CANNON
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, PURSUIT
	learnset 24, STEEL_WING_PSYSHIELD_BASH
	learnset 26, DOUBLE_EDGE
	learnset 28, TAILWIND ; Magnet Rise
	learnset 29, FORESIGHT ; Miracle Eye → similar move
	learnset 30, PSYCHO_CUT
	learnset 32, PSYSHOCK
	learnset 34, PSYCHIC_M
	learnset 38, SIGNAL_BEAM
	learnset 42, SCARY_FACE_STRING_SHOT
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 52, IRON_HEAD_HYPER_FANG ; TM move
	learnset 54, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 58, DEFENSE_CURL_WITHDRAW_HARDEN ; Iron Defense → similar move
	learnset 66, AGILITY_ROCK_POLISH
	learnset 70, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 74, HYPER_BEAM

	evos_attacks Metagross
	learnset 1, TACKLE_SCRATCH
	learnset 1, BODY_SLAM
	learnset 1, CONFUSION
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, CLOSE_COMBAT ; Hammer Arm → similar move ; evolution move
	learnset 1, EXPLOSION
	learnset 1, METAL_CLAW
	learnset 1, HONE_CLAWS
	learnset 6, ZEN_HEADBUTT
	learnset 12, RAPID_SPIN ; Magnet Rise → new move
	learnset 18, FLASH_CANNON
	learnset 20, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, PURSUIT
	learnset 24, STEEL_WING_PSYSHIELD_BASH
	learnset 26, DOUBLE_EDGE
	learnset 28, TAILWIND ; Magnet Rise
	learnset 29, FORESIGHT ; Miracle Eye → similar move
	learnset 30, PSYCHO_CUT
	learnset 32, PSYSHOCK
	learnset 34, PSYCHIC_M
	learnset 38, SIGNAL_BEAM
	learnset 42, SCARY_FACE_STRING_SHOT
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 50, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 52, IRON_HEAD_HYPER_FANG ; TM move
	learnset 58, DEFENSE_CURL_WITHDRAW_HARDEN ; Iron Defense → similar move
	learnset 62, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 66, AGILITY_ROCK_POLISH
	learnset 70, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 74, HYPER_BEAM

	evos_attacks Gible
	evo_data EVOLVE_LEVEL, 24, GABITE
	learnset 1, TACKLE_SCRATCH
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 7, DRAGONBREATH
	learnset 13, SANDSTORM
	learnset 15, BODY_SLAM
	learnset 18, DRAGON_DANCE
	learnset 21, BULLDOZE ; Sand Tomb → TM move
	learnset 23, SCALD ; Scorching Sands (TM move)
	learnset 25, DRAGON_RAGE
	learnset 28, BITE
	learnset 30, HI_JUMP_KICK ; Dragon Tail
	learnset 33, SLASH
	learnset 36, DRAGON_CLAW
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, DIG_PHANTOM_FORCE_DIVE
	learnset 42, DIZZY_PUNCH ; Dragon Rush
	learnset 45, OUTRAGE ; Dragon Rush → new move

	evos_attacks Gabite
	evo_data EVOLVE_LEVEL, 48, GARCHOMP
	learnset 1, TACKLE_SCRATCH
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 1, DOUBLE_KICK ; Dual Chop → similar move ; evolution move
	learnset 7, DRAGONBREATH
	learnset 13, SANDSTORM
	learnset 15, BODY_SLAM
	learnset 20, DRAGON_DANCE
	learnset 26, BULLDOZE ; Sand Tomb → TM move
	learnset 28, SCALD ; Scorching Sands (TM move)
	learnset 30, DRAGON_RAGE
	learnset 32, HI_JUMP_KICK ; Dragon Tail
	learnset 34, BITE
	learnset 37, SLASH
	learnset 38, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, DRAGON_CLAW
	learnset 44, DIG_PHANTOM_FORCE_DIVE
	learnset 47, DIZZY_PUNCH ; Dragon Rush
	learnset 49, OUTRAGE ; Dragon Rush → new move

	evos_attacks Garchomp
	learnset 1, TACKLE_SCRATCH
	learnset 1, CRUNCH ; evolution move
	learnset 1, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 1, DOUBLE_KICK ; Dual Chop → similar move
	learnset 1, DRAGON_RAGE
	learnset 12, DRAGONBREATH
	learnset 16, SANDSTORM
	learnset 19, BODY_SLAM
	learnset 22, DRAGON_DANCE
	learnset 26, BULLDOZE ; Sand Tomb → TM move
	learnset 28, SCALD ; Scorching Sands (TM move)
	learnset 33, HI_JUMP_KICK ; Dragon Tail
	learnset 35, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 38, SLASH
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 45, DRAGON_CLAW
	learnset 48, DIG_PHANTOM_FORCE_DIVE
	learnset 51, AQUA_TAIL ; TM move
	learnset 52, DIZZY_PUNCH ; Dragon Rush
	learnset 55, OUTRAGE ; Dragon Rush → new move
	learnset 58, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 60, OVERHEAT_LEAF_DRACO

	evos_attacks Riolu
	evo_data EVOLVE_HAPPINESS, TR_MORNDAY, LUCARIO
	learnset 1, ENDURE
	learnset 1, QUICK_ATTACK
	learnset 4, FEINT_ATTACK ; Feint → new move
	learnset 8, METAL_CLAW
	learnset 12, COUNTER
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, BULK_UP ; Work Up → similar move
	learnset 18, GROWTH_WORK_UP
	learnset 20, ROCK_SMASH ; Brick Break
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ICE_SHARD_BULLET_PUNCH ; Vacuum Wave → TM move
	learnset 26, TELEPORT ; Coaching (TM move)
	learnset 28, SCREECH
	learnset 32, PROTECT
	learnset 36, LOW_KICK ; Force Palm → new move
	learnset 40, SWORDS_DANCE
	learnset 44, CALM_MIND ; Helping Hand → new move
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 48, BODY_SLAM ; Copycat → new move
	learnset 52, CLOSE_COMBAT ; Final Gambit → new move
	learnset 56, REVERSAL

	evos_attacks Lucario
	learnset 1, AURA_SPHERE ; evolution move
	learnset 1, ENDURE
	learnset 1, QUICK_ATTACK
	learnset 1, FRESH_SNACK_RECOVER ; Life Dew → similar move
	learnset 1, REVERSAL
	learnset 1, ICE_SHARD_BULLET_PUNCH ; Vacuum Wave → TM move
	learnset 1, FEINT_ATTACK ; Feint → new move
	learnset 1, METAL_CLAW
	learnset 12, COUNTER
	learnset 14, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 16, BULK_UP ; Work Up → similar move
	learnset 18, GROWTH_WORK_UP
	learnset 20, LOW_KICK ; Force Palm → new move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, CALM_MIND
	learnset 24, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 26, TELEPORT ; Coaching (TM move)
	learnset 28, SCREECH
	learnset 32, PROTECT
	learnset 36, DOUBLE_KICK ; Bone Rush → new move
	learnset 40, SWORDS_DANCE
	learnset 44, HEAL_BELL ; Heal Pulse → new move
	learnset 46, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 48, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Meteor Mash
	learnset 50, IRON_TAIL ; TM move
	learnset 52, DRAGON_PULSE_POLLEN_PUFF
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, EXTREMESPEED
	learnset 60, CLOSE_COMBAT

	evos_attacks Absol
	learnset 1, TACKLE_SCRATCH
	learnset 1, FEINT_ATTACK
	learnset 1, SHADOW_SNEAK_MACH_PUNCH
	learnset 4, LEER
	learnset 9, SNARL ; Taunt → Snarl
	learnset 9, TAUNT
	learnset 12, QUICK_ATTACK
	learnset 17, AERIAL_ACE ; Razor Wind → Aerial Ace
	learnset 20, PURSUIT
	learnset 22, ACID ; Air Cutter
	learnset 23, CAPTIVATE
	learnset 25, SWORDS_DANCE
	learnset 28, BITE
	learnset 30, STOMP_DIRE_CLAW ; Dire Claw
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, DOUBLE_TEAM
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, SLASH
	learnset 38, PSYCHO_CUT
	learnset 40, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 41, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 43, PLAY_ROUGH
	learnset 44, SUCKER_PUNCH
	learnset 46, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 47, FOUL_PLAY ; tutor move
	learnset 49, PROTECT ; Detect → Protect
	learnset 50, SUNNY_DAY ; Twilight Night
	learnset 50, CLOSE_COMBAT
	learnset 52, NIGHT_SLASH
	learnset 55, CEASELESS_EDGE_STONE_AXE ; Ceaseless Edge (non-canon)
	learnset 57, SWAGGER ; Me First → Swagger
	learnset 60, ZEN_HEADBUTT ; Psycho Cut → Zen Headbutt
	learnset 65, PERISH_SONG

	evos_attacks Larvesta
	evo_data EVOLVE_LEVEL, 49, VOLCARONA
	learnset 1, EMBER
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 8, ABSORB
	learnset 13, FLAME_CHARGE_ESPER_WING
	learnset 17, BODY_SLAM
	learnset 23, FIRE_PUNCH_FIRE_FANG
	learnset 27, DAZZLE
	learnset 30, BUG_BITE
	learnset 33, SIGNAL_BEAM
	learnset 36, MEGA_DRAIN
	learnset 40, DOUBLE_EDGE
	learnset 43, TAILWIND ; new move
	learnset 47, BUG_BUZZ
	learnset 58, AMNESIA
	learnset 62, THRASH
	learnset 70, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Volcarona
	learnset 1, EMBER
	learnset 1, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 10, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 20, GUST
	learnset 25, DAZZLE
	learnset 30, FIRE_SPIN_INFESTATION
	learnset 35, ACID ; Air Cutter
	learnset 38, DRAINING_KISS ; Storm Front
	learnset 40, HURRICANE ; Whirlwind → Hurricane
	learnset 43, TAILWIND ; new move
	learnset 45, SIGNAL_BEAM
	learnset 49, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 50, BUG_BUZZ ; Silver Wind → Bug Buzz
	learnset 50, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 51, MINIMIZE ; Defog (new move)
	learnset 52, MYSTIC_FIRE
	learnset 55, FLAMETHROWER ; Heat Wave → Flamethrower
	learnset 59, NASTY_PLOT ; Quiver Dance → Nasty Plot
	learnset 62, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 68, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Rage Powder → Confuse Ray
	learnset 75, FIRE_BLAST ; Fiery Dance → Fire Blast

	evos_attacks Arctibax
	evo_data EVOLVE_LEVEL, 54, BAXCALIBUR
	learnset 1, IRON_TAIL
	learnset 1, LEER
	learnset 1, TACKLE_SCRATCH
	learnset 6, ICY_WIND
	learnset 12, DRAGONBREATH
	learnset 18, FOCUS_ENERGY
	learnset 24, BITE
	learnset 29, ICE_PUNCH_ICE_FANG
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 37, HI_JUMP_KICK ; Dragon Tail
	learnset 40, BODY_SLAM
	learnset 45, ICE_BEAM
	learnset 50, CRUNCH
	learnset 55, ICICLE_CRASH

	evos_attacks Baxcalibur
	learnset 1, CLOSE_COMBAT ; Glaive Rush (evolution move)
	learnset 1, ROCK_SMASH
	learnset 1, IRON_TAIL
	learnset 1, HAIL
	learnset 1, LEER
	learnset 1, TACKLE_SCRATCH
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 6, ICY_WIND
	learnset 12, DRAGONBREATH
	learnset 18, FOCUS_ENERGY
	learnset 24, BITE
	learnset 29, ICE_PUNCH_ICE_FANG
	learnset 35, DRAGON_CLAW
	learnset 37, HI_JUMP_KICK ; Dragon Tail
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, BODY_SLAM
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 48, ICE_BEAM
	learnset 55, CRUNCH
	learnset 55, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 58, OUTRAGE ; non-canon
	learnset 62, ICICLE_CRASH
	learnset 68, OVERHEAT_LEAF_DRACO

	evos_attacks Wimpod
	evo_data EVOLVE_LEVEL, 30, GOLISOPOD
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, BUG_BITE
	learnset 24, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter

	evos_attacks Golisopod
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, BUG_BITE
	learnset 1, FAKE_OUT ; First Impression
	learnset 4, ROCK_SMASH
	learnset 8, CUT
	learnset 12, BUBBLE_BEAM
	learnset 16, BUG_BITE
	learnset 20, REFLECT
	learnset 22, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 24, SUCKER_PUNCH
	learnset 24, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 26, TAUNT
	learnset 28, SLASH
	learnset 30, DRILL_RUN
	learnset 32, SHADOW_CLAW
	learnset 33, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, DIG_PHANTOM_FORCE_DIVE
	learnset 36, DOUBLE_SLAP_PIN_MISSILE
	learnset 38, STOMP_DIRE_CLAW ; Dire Claw
	learnset 40, SWORDS_DANCE
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 44, WATERFALL
	learnset 50, POISON_JAB

	evos_attacks Applin
	evo_data EVOLVE_ITEM, LEAF_STONE, FLAPPLE
	evo_data EVOLVE_ITEM, FIRE_STONE, APPLETUN
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, ABSORB
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 5, GROWTH_WORK_UP
	learnset 10, ACID
	learnset 16, PROTECT
	learnset 20, DRAGONBREATH

	evos_attacks Flapple
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, GROWTH_WORK_UP
	learnset 1, WHIRLPOOL
	learnset 1, WING_ATTACK
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, ACID
	learnset 8, ACROBATICS
	learnset 12, LEECH_SEED
	learnset 16, PROTECT
	learnset 20, DRAGONBREATH
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, DRAGON_DANCE
	learnset 28, DRAGON_PULSE_POLLEN_PUFF
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, BONEMERANG_DRAGON_DARTS ; Grav Apple
	learnset 36, REFLECT
	learnset 38, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, FLY
	learnset 44, OUTRAGE
	learnset 46, DIZZY_PUNCH ; Dragon Rush
	learnset 48, OVERHEAT_LEAF_DRACO

	evos_attacks Appletun
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, GROWTH_WORK_UP
	learnset 1, HEADBUTT
	learnset 1, TOXIC
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, CURSE
	learnset 8, STOMP_DIRE_CLAW
	learnset 12, LEECH_SEED
	learnset 16, PROTECT
	learnset 20, MAGNITUDE ; Bullet Seed
	learnset 20, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, FRESH_SNACK_RECOVER
	learnset 28, EARTH_POWER ; Apple Acid
	learnset 30, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 32, BODY_SLAM
	learnset 36, REFLECT
	learnset 38, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, DRAGON_PULSE_POLLEN_PUFF
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 44, ENERGY_BALL
	learnset 48, OVERHEAT_LEAF_DRACO

	evos_attacks Grubbin
	evo_data EVOLVE_LEVEL, 40, CHARJABUG
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, WRAP
	learnset 5, SCARY_FACE_STRING_SHOT
	learnset 8, BITE
	learnset 11, BUG_BITE
	learnset 15, SPARK
	learnset 21, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 25, THUNDERPUNCH_THUNDER_FANG
	learnset 27, STICKY_WEB
	learnset 30, X_SCISSOR
	learnset 35, CRUNCH
	learnset 38, DREAM_EATER ; Crystal Bolt
	learnset 40, DIG_PHANTOM_FORCE_DIVE
	learnset 45, SIGNAL_BEAM

	evos_attacks Charjabug
	evo_data EVOLVE_ITEM, THUNDERSTONE, VIKAVOLT
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, WRAP
	learnset 1, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 5, SCARY_FACE_STRING_SHOT
	learnset 8, BITE
	learnset 11, BUG_BITE
	learnset 15, SPARK
	learnset 21, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 25, THUNDERPUNCH_THUNDER_FANG
	learnset 26, SHOCKWAVE
	learnset 28, STICKY_WEB
	learnset 30, X_SCISSOR
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 35, CRUNCH
	learnset 38, DREAM_EATER ; Crystal Bolt
	learnset 40, DIG_PHANTOM_FORCE_DIVE
	learnset 45, SIGNAL_BEAM
	learnset 50, THUNDER
	learnset 55, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 60, BUG_BUZZ

	evos_attacks Vikavolt
	learnset 1, BUG_BITE
	learnset 1, CRUNCH
	learnset 1, DIG_PHANTOM_FORCE_DIVE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, THUNDER
	learnset 1, THUNDERBOLT
	learnset 1, WRAP
	learnset 1, X_SCISSOR
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 15, BITE
	learnset 23, SPARK
	learnset 26, SHOCKWAVE
	learnset 29, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 29, STICKY_WEB
	learnset 36, BUG_BUZZ
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 40, DREAM_EATER ; Crystal Bolt
	learnset 43, IRON_HEAD_HYPER_FANG
	learnset 45, SIGNAL_BEAM
	learnset 47, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 50, FLY
	learnset 57, AGILITY_ROCK_POLISH
	learnset 64, ZAP_CANNON_LIGHT_OF_RUIN

	evos_attacks Rowlet
	evo_data EVOLVE_LEVEL, 17, DARTRIX
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 3, RAZOR_LEAF
	learnset 6, MEGA_DRAIN ; Astonish
	learnset 9, PECK
	learnset 12, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 14, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 15, SWORDS_DANCE
	learnset 18, HEALINGLIGHT
	learnset 19, PSYCHO_CUT
	learnset 20, BUG_BITE ; Pluck
	learnset 21, AERIAL_ACE
	learnset 22, ACID ; Air Cutter
	learnset 23, TAILWIND ; new move
	learnset 24, NASTY_PLOT
	learnset 25, MAGNITUDE ; Bullet Seed (TM move)
	learnset 27, SUCKER_PUNCH
	learnset 30, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, CHARM ; Feather Dance
	learnset 36, BRAVE_BIRD
	learnset 39, OVERHEAT_LEAF_DRACO

	evos_attacks Dartrix
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, DECIDUEYE, HISUIAN_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, DECIDUEYE, HISUIAN_FORM
	evo_data EVOLVE_LEVEL, 34, DECIDUEYE
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, GROWL
	learnset 1, RAZOR_LEAF
	learnset 1, TACKLE_SCRATCH
	learnset 9, PECK
	learnset 12, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 15, RAZOR_LEAF
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, HEALINGLIGHT
	learnset 21, BUG_BITE ; Pluck
	learnset 22, PSYCHO_CUT
	learnset 24, ACID ; Air Cutter
	learnset 25, AERIAL_ACE
	learnset 27, TAILWIND ; new move
	learnset 28, MAGNITUDE ; Bullet Seed (TM move)
	learnset 30, NASTY_PLOT
	learnset 35, SUCKER_PUNCH
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 40, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 43, OVERHEAT_LEAF_DRACO
	learnset 45, CHARM ; Feather Dance
	learnset 50, BRAVE_BIRD

	evos_attacks DecidueyePlain
	learnset 1, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Shackle Shot
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, GROWL
	learnset 1, MEAN_LOOK_SPIDER_WEB
	learnset 1, RAZOR_LEAF
	learnset 1, SHADOW_CLAW
	learnset 1, SUCKER_PUNCH
	learnset 1, TACKLE_SCRATCH
	learnset 1, U_TURN
	learnset 9, PECK
	learnset 12, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 15, RAZOR_LEAF
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, HEALINGLIGHT
	learnset 21, BUG_BITE ; Pluck
	learnset 22, PSYCHO_CUT
	learnset 24, ACID ; Air Cutter
	learnset 25, AERIAL_ACE
	learnset 30, NASTY_PLOT
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, TAILWIND ; new move
	learnset 33, SHELL_SMASH ; Grudge
	learnset 34, DIG_PHANTOM_FORCE_DIVE
	learnset 37, SUCKER_PUNCH
	learnset 40, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Shackle Shot
	learnset 41, MINIMIZE ; Defog (new move)
	learnset 42, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 44, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 45, DAZZLE ; Séance
	learnset 47, OVERHEAT_LEAF_DRACO
	learnset 51, CHARM ; Feather Dance
	learnset 58, BRAVE_BIRD
	learnset 64, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Glimmet
	evo_data EVOLVE_LEVEL, 35, GLIMMORA
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 7, ACID
	learnset 11, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 15, AGILITY_ROCK_POLISH
	learnset 18, TOXIC_SPIKES
	learnset 22, VENOSHOCK
	learnset 26, SANDSTORM
	learnset 29, EXPLOSION
	learnset 30, DAZZLE
	learnset 33, ROCK_SLIDE
	learnset 35, EXTRASENSORY ; Steel Eater
	learnset 37, POWER_GEM
	learnset 39, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 41, AMNESIA
	learnset 46, SLUDGE_BOMB

	evos_attacks Glimmora
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, SPIKES
	learnset 1, TOXIC_SPIKES
	learnset 7, ACID
	learnset 11, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 15, AGILITY_ROCK_POLISH
	learnset 18, TOXIC_SPIKES
	learnset 22, VENOSHOCK
	learnset 26, SANDSTORM
	learnset 29, EXPLOSION
	learnset 30, DAZZLE
	learnset 33, ROCK_SLIDE
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 39, POWER_GEM
	learnset 42, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 44, AMNESIA
	learnset 47, EARTH_POWER
	learnset 50, SLUDGE_BOMB
	learnset 55, ENERGY_BALL

	evos_attacks Litten
	evo_data EVOLVE_LEVEL, 17, TORRACAT
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 3, EMBER
	learnset 6, LICK
	learnset 9, ROAR_SPELLBIND
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 15, BITE
	learnset 17, DOUBLE_KICK
	learnset 19, GROWL ; Noble Roar
	learnset 21, FIRE_PUNCH_FIRE_FANG
	learnset 25, SCARY_FACE_STRING_SHOT
	learnset 29, SWAGGER
	learnset 30, TAUNT
	learnset 32, TELEPORT ; Parting Shot (egg move)
	learnset 33, FLAMETHROWER
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, THRASH
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 44, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Torracat
	evo_data EVOLVE_LEVEL, 34, INCINEROAR
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, EMBER
	learnset 1, LICK
	learnset 9, ROAR_SPELLBIND
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 15, BITE
	learnset 20, DOUBLE_KICK
	learnset 22, GROWL ; Noble Roar
	learnset 25, FIRE_PUNCH_FIRE_FANG
	learnset 30, SCARY_FACE_STRING_SHOT
	learnset 30, TAUNT
	learnset 32, SWAGGER
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, TELEPORT ; Parting Shot (egg or TM move of its line)
	learnset 37, FLAMETHROWER
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 44, THRASH
	learnset 50, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Incineroar
	learnset 1, RAGE ; Darkest Lariat (shares its slot); evolution move
	learnset 1, BULK_UP
	learnset 1, CROSS_CHOP
	learnset 1, EMBER
	learnset 1, LICK
	learnset 9, ROAR_SPELLBIND
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 15, BITE
	learnset 20, DOUBLE_KICK
	learnset 22, GROWL ; Noble Roar
	learnset 25, FIRE_PUNCH_FIRE_FANG
	learnset 30, SCARY_FACE_STRING_SHOT
	learnset 30, TAUNT
	learnset 32, SWAGGER
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, SCALD ; Scorching Sands (TM move)
	learnset 40, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 40, TELEPORT ; Parting Shot (egg or TM move of its line)
	learnset 44, FLAMETHROWER
	learnset 47, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 51, THRASH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, CRUNCH
	learnset 58, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Spiritomb
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, SEISMIC_TOSS_NIGHT_SHADE
	learnset 5, SHADOW_SNEAK_MACH_PUNCH
	learnset 10, CURSE
	learnset 12, FIRE_SPIN_INFESTATION ; new move
	learnset 15, FEINT_ATTACK
	learnset 20, NASTY_PLOT
	learnset 25, HEX
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 30, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 30, TAUNT
	learnset 32, SHELL_SMASH ; Grudge
	learnset 35, SUCKER_PUNCH
	learnset 37, DAZZLE ; Séance
	learnset 40, PSYSHOCK
	learnset 40, WILL_O_WISP
	learnset 43, FOUL_PLAY ; egg move
	learnset 45, SHADOW_BALL
	learnset 45, DIG_PHANTOM_FORCE_DIVE
	learnset 50, DARK_PULSE
	learnset 55, SING_HYPNOSIS_SPORE
	learnset 60, DREAM_EATER

	evos_attacks Popplio
	evo_data EVOLVE_LEVEL, 17, BRIONNE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 4, DISARM_VOICE
	learnset 9, AQUA_JET
	learnset 12, CHARM
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, ICY_WIND
	learnset 20, SING_HYPNOSIS_SPORE
	learnset 22, BUBBLE_BEAM
	learnset 24, DAZZLE
	learnset 26, ENCORE
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, HEALINGLIGHT
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, HYPER_VOICE
	learnset 39, MOONBLAST
	learnset 39, CAPTIVATE
	learnset 44, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Brionne
	evo_data EVOLVE_LEVEL, 34, PRIMARINA
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 1, DISARM_VOICE
	learnset 9, AQUA_JET
	learnset 12, CHARM
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, ICY_WIND
	learnset 20, SING_HYPNOSIS_SPORE
	learnset 25, BUBBLE_BEAM
	learnset 27, DAZZLE
	learnset 30, ENCORE
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, HEALINGLIGHT
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, HYPER_VOICE
	learnset 45, MOONBLAST
	learnset 46, CAPTIVATE
	learnset 52, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Primarina
	learnset 1, BUG_BUZZ ; Sparkling Aria, evolution move
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 1, DISARM_VOICE
	learnset 9, AQUA_JET
	learnset 12, CHARM
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, ICY_WIND
	learnset 20, SING_HYPNOSIS_SPORE
	learnset 25, BUBBLE_BEAM
	learnset 28, DAZZLE
	learnset 30, ENCORE
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 37, HEALINGLIGHT
	learnset 39, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 44, HYPER_VOICE
	learnset 49, CAPTIVATE
	learnset 51, MOONBLAST
	learnset 58, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Cutiefly
	evo_data EVOLVE_LEVEL, 25, RIBOMBEE
	learnset 1, ABSORB
	learnset 1, DISARM_VOICE
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 9, FIRE_SPIN_INFESTATION ; new move
	learnset 13, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 18, DRAINING_KISS
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, PSYBEAM
	learnset 27, TELEPORT ; Fairy Dust (new move)
	learnset 28, THIEF
	learnset 30, SIGNAL_BEAM
	learnset 30, WING_ATTACK ; Covet
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, DRAGON_PULSE_POLLEN_PUFF ; Pollen Puff
	learnset 35, TAILWIND ; new move
	learnset 37, AGILITY_ROCK_POLISH
	learnset 44, DAZZLINGLEAM
	learnset 47, BUG_BUZZ
	learnset 52, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 55, CALM_MIND

	evos_attacks Ribombee
	learnset 1, ABSORB
	learnset 1, DISARM_VOICE
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 9, FIRE_SPIN_INFESTATION ; new move
	learnset 13, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 18, DRAINING_KISS
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, PSYBEAM
	learnset 27, TELEPORT ; Fairy Dust (new move)
	learnset 30, TAUNT ; Powder Dust (new move)
	learnset 32, THIEF
	learnset 32, WING_ATTACK ; Covet
	learnset 34, SIGNAL_BEAM
	learnset 36, DRAGON_PULSE_POLLEN_PUFF ; Pollen Puff
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 38, TAILWIND ; new move
	learnset 40, AGILITY_ROCK_POLISH
	learnset 48, DAZZLINGLEAM
	learnset 56, BUG_BUZZ
	learnset 60, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 64, CALM_MIND

	evos_attacks Falinks
	learnset 1, PROTECT
	learnset 1, TACKLE_SCRATCH
	learnset 5, ROCK_SMASH
	learnset 10, FOCUS_ENERGY
	learnset 15, HEADBUTT
	learnset 20, BULK_UP
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, ENDURE
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 30, REVERSAL
	learnset 32, STEEL_WING_PSYSHIELD_BASH
	learnset 35, EXTREMESPEED
	learnset 35, FAKE_OUT ; First Impression
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SWORDS_DANCE
	learnset 42, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 45, REFLECT
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 50, CLOSE_COMBAT
	learnset 55, POWER_WHIP_WOOD_HAMMER
	learnset 55, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; No Retreat
	learnset 60, COUNTER

	evos_attacks Mareanie
	evo_data EVOLVE_LEVEL, 38, TOXAPEX
	learnset 1, BITE
	learnset 1, PECK
	learnset 1, POISON_STING
	learnset 1, PROTECT
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 15, VENOSHOCK
	learnset 20, FRESH_SNACK_RECOVER
	learnset 25, DOUBLE_SLAP_PIN_MISSILE
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, TOXIC_SPIKES
	learnset 30, DIG_PHANTOM_FORCE_DIVE
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, WATERFALL
	learnset 42, GUNK_SHOT
	learnset 49, POISON_JAB
	learnset 56, TOXIC

	evos_attacks Toxapex
	learnset 1, BITE
	learnset 1, PECK
	learnset 1, POISON_STING
	learnset 1, PROTECT
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 15, VENOSHOCK
	learnset 20, FRESH_SNACK_RECOVER
	learnset 25, DOUBLE_SLAP_PIN_MISSILE
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, TOXIC_SPIKES
	learnset 33, DIG_PHANTOM_FORCE_DIVE
	learnset 35, WATERFALL
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, SPARK ; Cross Poison
	learnset 42, GUNK_SHOT
	learnset 49, POISON_JAB
	learnset 56, TOXIC

	evos_attacks Snom
	evo_data EVOLVE_HAPPINESS, TR_EVENITE, FROSMOTH
	learnset 1, EMBER ; Powder Snow
	learnset 1, SIGNAL_BEAM
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, BUG_BITE
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, SMOKESCREEN_FLASH
	learnset 14, ICY_WIND
	learnset 16, HAZE
	learnset 21, CHARM
	learnset 24, AURORA_BEAM
	learnset 28, HAIL
	learnset 32, BUG_BUZZ
	learnset 36, REFLECT
	learnset 36, LIGHT_SCREEN
	learnset 40, BLIZZARD
	learnset 44, AGILITY_ROCK_POLISH
	learnset 44, BATON_PASS
	learnset 48, PROTECT
	learnset 52, CALM_MIND

	evos_attacks Frosmoth
	learnset 1, ATTRACT
	learnset 1, BATON_PASS
	learnset 1, EMBER ; Powder Snow
	learnset 1, SIGNAL_BEAM
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, BUG_BITE
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, SMOKESCREEN_FLASH
	learnset 14, ICY_WIND
	learnset 16, HAZE
	learnset 16, MINIMIZE ; Defog (new move)
	learnset 21, CHARM ; Feather Dance
	learnset 24, AURORA_BEAM
	learnset 28, HAIL
	learnset 32, BUG_BUZZ
	learnset 34, FLAMETHROWER ; Freeze-Dry
	learnset 36, REFLECT
	learnset 36, LIGHT_SCREEN
	learnset 36, FORESIGHT ; Aurora Veil
	learnset 40, BLIZZARD
	learnset 44, AGILITY_ROCK_POLISH
	learnset 44, BATON_PASS
	learnset 46, TAILWIND ; new move
	learnset 48, PROTECT
	learnset 52, CALM_MIND
	learnset 56, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR

	evos_attacks Goomy
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, SLIGGOO, HISUIAN_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, SLIGGOO, HISUIAN_FORM
	evo_data EVOLVE_LEVEL, 33, SLIGGOO, PLAIN_FORM
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 4, BUBBLE_BEAM
	learnset 7, PROTECT
	learnset 10, DRAGONBREATH
	learnset 11, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 13, CHARM
	learnset 16, ACID
	learnset 19, REVERSAL
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 22, MUD_SLAP_TWIN_BEAM
	learnset 25, WATER_PULSE
	learnset 30, RAIN_DANCE
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, EXTRASENSORY ; Steel Eater
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, HI_JUMP_KICK ; Dragon Tail
	learnset 40, SLUDGE_BOMB

	evos_attacks SliggooPlain
	evo_data EVOLVE_LEVEL, 50, GOODRA, PLAIN_FORM
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 4, BUBBLE_BEAM
	learnset 7, PROTECT
	learnset 10, DRAGONBREATH
	learnset 11, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 13, CHARM
	learnset 16, ACID
	learnset 19, REVERSAL
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 22, MUD_SLAP_TWIN_BEAM
	learnset 25, WATER_PULSE
	learnset 28, POISON_JAB
	learnset 30, RAIN_DANCE
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, EXTRASENSORY ; Steel Eater
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, FEINT_ATTACK
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 40, SLUDGE_BOMB
	learnset 41, CURSE
	learnset 45, BODY_SLAM

	evos_attacks GoodraPlain
	learnset 1, TACKLE_SCRATCH
	learnset 1, ABSORB
	learnset 4, BUBBLE_BEAM
	learnset 7, PROTECT
	learnset 10, DRAGONBREATH
	learnset 11, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 13, CHARM
	learnset 16, ACID
	learnset 19, REVERSAL
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 22, MUD_SLAP_TWIN_BEAM
	learnset 25, WATER_PULSE
	learnset 28, POISON_JAB
	learnset 30, RAIN_DANCE
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, EXTRASENSORY ; Steel Eater
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 37, FEINT_ATTACK
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 40, SLUDGE_BOMB
	learnset 41, CURSE
	learnset 42, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 45, BODY_SLAM
	learnset 55, OUTRAGE
	learnset 55, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 60, OVERHEAT_LEAF_DRACO
	learnset 67, POWER_WHIP_WOOD_HAMMER

	evos_attacks SliggooHisuian
	evo_data EVOLVE_LEVEL, 50, GOODRA, HISUIAN_FORM
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 4, BUBBLE_BEAM
	learnset 7, PROTECT
	learnset 10, DRAGONBREATH
	learnset 11, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 13, CHARM
	learnset 16, METAL_CLAW
	learnset 19, REVERSAL
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 22, MUD_SLAP_TWIN_BEAM
	learnset 25, WATER_PULSE
	learnset 28, IRON_HEAD_HYPER_FANG
	learnset 30, RAIN_DANCE
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, OCTAZOOKA_MIRROR_SHOT
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, FEINT_ATTACK
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 40, FLASH_CANNON
	learnset 41, CURSE
	learnset 45, BODY_SLAM
	learnset 48, SHELL_SMASH ; new move

	evos_attacks GoodraHisuian
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 4, BUBBLE_BEAM
	learnset 7, PROTECT
	learnset 10, DRAGONBREATH
	learnset 11, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 13, CHARM
	learnset 16, METAL_CLAW
	learnset 19, REVERSAL
	learnset 20, FIRE_SPIN_INFESTATION ; new move
	learnset 22, MUD_SLAP_TWIN_BEAM
	learnset 25, WATER_PULSE
	learnset 28, IRON_HEAD_HYPER_FANG
	learnset 30, RAIN_DANCE
	learnset 31, FRESH_SNACK_RECOVER
	learnset 33, OCTAZOOKA_MIRROR_SHOT
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 37, FEINT_ATTACK
	learnset 38, HI_JUMP_KICK ; Dragon Tail
	learnset 40, FLASH_CANNON
	learnset 41, CURSE
	learnset 42, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 45, BODY_SLAM
	learnset 48, SHELL_SMASH ; new move
	learnset 55, OUTRAGE
	learnset 55, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 60, OVERHEAT_LEAF_DRACO
	learnset 67, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Salandit
	evo_data EVOLVE_LEVEL, 33, SALAZZLE
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 5, EMBER
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 13, DRAGON_RAGE
	learnset 15, POISON_FANG
	learnset 16, POISON_STING
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, BUBBLE_BEAM ; Laughing Gas
	learnset 21, DOUBLE_SLAP_PIN_MISSILE
	learnset 24, FIRE_SPIN_INFESTATION
	learnset 26, FLATTER
	learnset 28, TAUNT
	learnset 29, TOXIC
	learnset 32, NASTY_PLOT
	learnset 34, EXTRASENSORY ; Steel Eater
	learnset 36, MOONBLAST ; Boil
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Salazzle
	learnset 1, CHARM
	learnset 1, DISABLE
	learnset 1, EMBER
	learnset 1, SNARL
	learnset 1, FLATTER
	learnset 1, TACKLE_SCRATCH
	learnset 1, POISONPOWDER_POISON_GAS ; Poison Gas
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, CAPTIVATE
	learnset 13, DRAGON_RAGE
	learnset 15, POISON_FANG
	learnset 16, POISON_STING
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 20, BUBBLE_BEAM ; Laughing Gas
	learnset 21, DOUBLE_SLAP_PIN_MISSILE
	learnset 24, FIRE_SPIN_INFESTATION
	learnset 28, TAUNT
	learnset 29, TOXIC
	learnset 31, SPARK ; Cross Poison
	learnset 32, NASTY_PLOT
	learnset 34, EXTRASENSORY ; Steel Eater
	learnset 36, MOONBLAST ; Boil
	learnset 39, VENOSHOCK
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, FLAMETHROWER
	learnset 47, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 51, SLUDGE_BOMB
	learnset 56, DRAGON_PULSE_POLLEN_PUFF

	evos_attacks Starly
	evo_data EVOLVE_LEVEL, 14, STARAVIA
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 9, WING_ATTACK
	learnset 13, DOUBLE_TEAM
	learnset 17, CHARM ; Feather Dance
	learnset 19, BUG_BITE ; Pluck (TM move)
	learnset 21, AERIAL_ACE
	learnset 21, DRAINING_KISS ; Storm Front
	learnset 23, ACID ; Air Cutter
	learnset 25, AGILITY_ROCK_POLISH
	learnset 30, AIR_SLASH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 40, DOUBLE_EDGE
	learnset 45, BRAVE_BIRD
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Staravia
	evo_data EVOLVE_LEVEL, 34, STARAPTOR
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 9, WING_ATTACK
	learnset 13, DOUBLE_TEAM
	learnset 17, CHARM ; Feather Dance
	learnset 19, BUG_BITE ; Pluck (TM move)
	learnset 21, AERIAL_ACE
	learnset 23, ACID ; Air Cutter
	learnset 23, DRAINING_KISS ; Storm Front
	learnset 25, AGILITY_ROCK_POLISH
	learnset 30, AIR_SLASH
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 40, DOUBLE_EDGE
	learnset 45, BRAVE_BIRD
	learnset 56, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Staraptor
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 9, WING_ATTACK
	learnset 13, DOUBLE_TEAM
	learnset 17, CHARM ; Feather Dance
	learnset 19, BUG_BITE ; Pluck (TM move)
	learnset 21, AERIAL_ACE
	learnset 23, ACID ; Air Cutter
	learnset 23, DRAINING_KISS ; Storm Front
	learnset 25, AGILITY_ROCK_POLISH
	learnset 30, AIR_SLASH
	learnset 33, CLOSE_COMBAT
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 37, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 40, DOUBLE_EDGE
	learnset 41, MINIMIZE ; Defog (new move)
	learnset 43, VENOSHOCK ; Gravel Storm (new move)
	learnset 45, BRAVE_BIRD
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Shinx
	evo_data EVOLVE_LEVEL, 15, LUXIO
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERSHOCK
	learnset 1, LEER
	learnset 8, BITE
	learnset 11, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 13, MYSTIC_FIRE ; Electroweb
	learnset 15, GROWL ; Noble Roar
	learnset 20, SPARK
	learnset 25, CHARM
	learnset 28, SIGNAL_BEAM
	learnset 28, CAPTIVATE ; Eerie Impulse (egg move)
	learnset 28, SHOCKWAVE
	learnset 30, CRUNCH
	learnset 33, DREAM_EATER ; Crystal Bolt
	learnset 35, WILD_CHARGE
	learnset 37, PSYCHO_CUT ; Psychic Fangs
	learnset 40, SUPER_FANG
	learnset 45, THUNDER

	evos_attacks Luxio
	evo_data EVOLVE_LEVEL, 30, LUXRAY
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERSHOCK
	learnset 1, BITE
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 20, GROWL ; Noble Roar
	learnset 25, SPARK
	learnset 28, SIGNAL_BEAM
	learnset 28, SHOCKWAVE
	learnset 30, CRUNCH
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 35, WILD_CHARGE
	learnset 37, DREAM_EATER ; Crystal Bolt
	learnset 40, CHARM
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 45, THUNDER
	learnset 50, SUPER_FANG

	evos_attacks Luxray
	learnset 1, DRAGONBREATH
	learnset 1, QUICK_ATTACK
	learnset 1, THUNDERSHOCK
	learnset 1, BITE
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 20, GROWL ; Noble Roar
	learnset 25, SPARK
	learnset 27, SIGNAL_BEAM
	learnset 28, SHOCKWAVE
	learnset 29, CRUNCH
	learnset 32, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 35, WILD_CHARGE
	learnset 36, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 38, DREAM_EATER ; Crystal Bolt
	learnset 40, IRON_TAIL
	learnset 43, PSYCHO_CUT ; Psychic Fangs
	learnset 45, PLAY_ROUGH
	learnset 46, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 48, EXTREMESPEED ; Superpower
	learnset 50, OUTRAGE

	evos_attacks Croagunk
	evo_data EVOLVE_LEVEL, 27, TOXICROAK
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, POISON_STING
	learnset 6, MEGA_DRAIN ; Astonish
	learnset 8, TAUNT
	learnset 12, CHARM
	learnset 16, REVERSAL
	learnset 20, VENOSHOCK
	learnset 24, SUCKER_PUNCH
	learnset 26, FLATTER
	learnset 28, SWAGGER
	learnset 29, SPARK ; Cross Poison
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, POISON_JAB
	learnset 34, NASTY_PLOT
	learnset 40, SLUDGE_BOMB
	learnset 45, CLOSE_COMBAT
	learnset 52, TOXIC

	evos_attacks Toxicroak
	learnset 1, SWORDS_DANCE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, POISON_STING
	learnset 6, MEGA_DRAIN ; Astonish
	learnset 8, TAUNT
	learnset 12, CHARM
	learnset 16, REVERSAL
	learnset 20, VENOSHOCK
	learnset 24, SUCKER_PUNCH
	learnset 26, FLATTER
	learnset 28, SWAGGER
	learnset 30, SPARK ; Cross Poison
	learnset 32, POISON_JAB
	learnset 34, NASTY_PLOT
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, SLUDGE_BOMB
	learnset 45, CLOSE_COMBAT
	learnset 52, TOXIC

	evos_attacks Snover
	evo_data EVOLVE_LEVEL, 28, ABOMASNOW
	learnset 1, LEER
	learnset 1, HAIL
	learnset 1, EMBER ; Powder Snow
	learnset 1, ENERGY_BALL
	learnset 13, ICY_WIND
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, RAZOR_LEAF
	learnset 39, ICICLE_CRASH
	learnset 44, SEED_BOMB
	learnset 46, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 48, LEECH_SEED
	learnset 52, BLIZZARD

	evos_attacks Abomasnow
	learnset 1, LEER
	learnset 1, HAIL
	learnset 1, EMBER ; Powder Snow
	learnset 1, ENERGY_BALL
	learnset 13, ICY_WIND
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, RAZOR_LEAF
	learnset 39, ICICLE_CRASH
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, FORESIGHT ; Aurora Veil; new move
	learnset 45, SEED_BOMB
	learnset 47, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 50, BLIZZARD

	evos_attacks Snorunt
	evo_data EVOLVE_LEVEL, 32, GLALIE
	evo_data EVOLVE_ITEM, ICE_STONE, FROSLASS
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, LEER
	learnset 1, EMBER ; Powder Snow
	learnset 10, DOUBLE_TEAM
	learnset 18, PROTECT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, ICY_WIND
	learnset 30, BITE
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, ICE_BEAM
	learnset 35, HEADBUTT
	learnset 40, HAIL
	learnset 46, ICICLE_CRASH
	learnset 52, BLIZZARD

	evos_attacks Glalie
	learnset 1, EMBER ; Powder Snow
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 10, DOUBLE_TEAM
	learnset 18, PROTECT
	learnset 20, TAUNT
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, ICY_WIND
	learnset 30, BITE
	learnset 34, ICE_BEAM
	learnset 35, CRUNCH
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, EARTHQUAKE
	learnset 40, HAIL
	learnset 44, FOUL_PLAY
	learnset 46, ICICLE_CRASH
	learnset 48, EXPLOSION
	learnset 52, BLIZZARD

	evos_attacks Froslass
	learnset 1, EMBER ; Powder Snow
	learnset 1, BITE
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, HEX
	learnset 1, HAIL
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind (evolution move)
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, DRAINING_KISS
	learnset 28, ICY_WIND
	learnset 30, TAUNT
	learnset 31, CAPTIVATE
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, SPIKES
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, INFERNAL_PARADE_BITTER_MALICE ; new move
	learnset 38, DAZZLE ; Séance
	learnset 40, ICE_BEAM
	learnset 44, SHADOW_BALL
	learnset 49, WILL_O_WISP
	learnset 52, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 54, FORESIGHT ; Aurora Veil
	learnset 56, BLIZZARD

	evos_attacks Duskull
	evo_data EVOLVE_LEVEL, 27, DUSCLOPS
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, LEER
	learnset 1, DISABLE
	learnset 8, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 12, SEISMIC_TOSS_NIGHT_SHADE
	learnset 16, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 18, FIRE_SPIN_INFESTATION ; new move
	learnset 20, MEAN_LOOK_SPIDER_WEB
	learnset 22, TAUNT
	learnset 23, BUBBLE_BEAM ; Laughing Gas
	learnset 24, WILL_O_WISP
	learnset 25, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 27, HEX
	learnset 32, SHELL_SMASH ; Grudge
	learnset 34, SHADOW_BALL
	learnset 36, DAZZLE ; Séance
	learnset 38, DARK_PULSE
	learnset 42, DIG_PHANTOM_FORCE_DIVE ; PhantomForce
	learnset 45, PSYCHIC_M

	evos_attacks Dusclops
	evo_data EVOLVE_ITEM, DUSK_STONE, DUSKNOIR
	learnset 1, DISABLE
	learnset 1, HEX
	learnset 1, CURSE
	learnset 1, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 1, TAUNT
	learnset 1, BUBBLE_BEAM ; Laughing Gas
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 30, SHADOW_BALL
	learnset 32, SHELL_SMASH ; Grudge
	learnset 34, WILL_O_WISP
	learnset 36, EARTHQUAKE
	learnset 38, DARK_PULSE
	learnset 40, DAZZLE ; Séance
	learnset 42, DIG_PHANTOM_FORCE_DIVE ; PhantomForce
	learnset 45, PSYCHIC_M
	learnset 48, ICE_PUNCH_ICE_FANG
	learnset 52, DESTINY_BOND

	evos_attacks Dusknoir
	learnset 1, PAIN_SPLIT
	learnset 1, HEX
	learnset 1, CURSE
	learnset 1, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 1, MEGA_DRAIN ; Astonish
	learnset 1, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 1, TAUNT
	learnset 1, BUBBLE_BEAM ; Laughing Gas
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 1, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 30, SHADOW_BALL
	learnset 32, SHELL_SMASH ; Grudge
	learnset 34, WILL_O_WISP
	learnset 36, EARTHQUAKE
	learnset 38, DARK_PULSE
	learnset 40, DAZZLE ; Séance
	learnset 42, DIG_PHANTOM_FORCE_DIVE ; PhantomForce
	learnset 45, PSYCHIC_M
	learnset 48, ICE_PUNCH_ICE_FANG
	learnset 52, DESTINY_BOND

	evos_attacks Ralts
	evo_data EVOLVE_LEVEL, 15, KIRLIA
	learnset 1, DISARM_VOICE
	learnset 1, GROWL
	learnset 6, CONFUSION
	learnset 9, SING_HYPNOSIS_SPORE
	learnset 12, DRAINING_KISS
	learnset 18, PSYBEAM
	learnset 25, CALM_MIND
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 30, PSYCHIC_M
	learnset 32, PSYSHOCK
	learnset 33, MYSTIC_FIRE
	learnset 35, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 40, ENCORE
	learnset 45, ENERGY_BALL

	evos_attacks Kirlia
	evo_data EVOLVE_LEVEL, 30, GARDEVOIR
	evo_data EVOLVE_ITEM, SHINY_STONE, GALLADE
	learnset 1, DISARM_VOICE
	learnset 1, GROWL
	learnset 1, CAPTIVATE ; Ralts egg move
	learnset 6, CONFUSION
	learnset 9, SING_HYPNOSIS_SPORE
	learnset 12, DRAINING_KISS
	learnset 18, PSYBEAM
	learnset 25, CALM_MIND
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 30, PSYCHIC_M
	learnset 32, PSYSHOCK
	learnset 33, MYSTIC_FIRE
	learnset 35, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 40, ENCORE
	learnset 45, ENERGY_BALL

	evos_attacks Gardevoir
	learnset 1, DISARM_VOICE
	learnset 1, GROWL
	learnset 6, CONFUSION
	learnset 9, SING_HYPNOSIS_SPORE
	learnset 12, DRAINING_KISS
	learnset 18, PSYBEAM
	learnset 25, CALM_MIND
	learnset 28, WISH
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 30, PSYCHIC_M
	learnset 32, PSYSHOCK
	learnset 33, MYSTIC_FIRE
	learnset 35, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 40, MOONBLAST
	learnset 44, CAPTIVATE
	learnset 45, ENERGY_BALL
	learnset 50, DREAM_EATER
	learnset 55, CHARM

	evos_attacks Gallade
	learnset 1, DISARM_VOICE
	learnset 1, GROWL
	learnset 1, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 6, CONFUSION
	learnset 9, SING_HYPNOSIS_SPORE
	learnset 12, DRAINING_KISS
	learnset 18, PSYBEAM
	learnset 25, CALM_MIND
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 30, PSYCHIC_M
	learnset 32, PSYSHOCK
	learnset 35, SWORDS_DANCE
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, PSYCHO_CUT
	learnset 40, ZEN_HEADBUTT
	learnset 42, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 45, SEED_BOMB
	learnset 50, DRAIN_PUNCH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, AGILITY_ROCK_POLISH
	learnset 58, RAGE ; Sacred Sword (shares its slot)
	learnset 63, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Oshawott
	evo_data EVOLVE_LEVEL, 16, DEWOTT
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, LOW_KICK
	learnset 8, AQUA_JET
	learnset 10, FOCUS_ENERGY
	learnset 13, BITE
	learnset 19, WATER_PULSE
	learnset 22, SLASH
	learnset 28, AQUA_TAIL
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 31, HEADBUTT
	learnset 33, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 35, TAUNT
	learnset 37, REST
	learnset 40, HYDRO_PUMP_ARMOR_CANNON
	learnset 44, ICY_WIND
	learnset 48, X_SCISSOR
	learnset 52, SWORDS_DANCE
	learnset 56, RAGE ; Sacred Sword (shares its slot)

	evos_attacks Dewott
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, SAMUROTT, HISUIAN_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, SAMUROTT, HISUIAN_FORM
	evo_data EVOLVE_LEVEL, 34, SAMUROTT
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, AQUA_JET
	learnset 10, FOCUS_ENERGY
	learnset 13, BITE
	learnset 19, WATER_PULSE
	learnset 25, SLASH
	learnset 30, AQUA_TAIL
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, HEADBUTT
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, TAUNT
	learnset 37, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 40, REST
	learnset 45, HYDRO_PUMP_ARMOR_CANNON
	learnset 49, ICY_WIND
	learnset 54, X_SCISSOR
	learnset 58, SWORDS_DANCE
	learnset 62, RAGE ; Sacred Sword (shares its slot)

	evos_attacks SamurottPlain
	learnset 1, AERIAL_ACE
	learnset 1, QUICK_ATTACK
	learnset 1, KARATE_CHOP
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, AQUA_JET
	learnset 10, FOCUS_ENERGY
	learnset 13, BITE
	learnset 21, WATER_PULSE
	learnset 25, SLASH
	learnset 30, AQUA_TAIL
	learnset 33, HEADBUTT
	learnset 35, TAUNT
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 37, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 38, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, REST
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 45, HYDRO_PUMP_ARMOR_CANNON
	learnset 50, ICICLE_CRASH
	learnset 55, POWER_WHIP_WOOD_HAMMER
	learnset 60, SWORDS_DANCE
	learnset 65, RAGE ; Sacred Sword (shares its slot)

	evos_attacks Zorua
	evo_data EVOLVE_LEVEL, 30, ZOROARK
	learnset 1, SHADOW_SNEAK_MACH_PUNCH
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 8, HONE_CLAWS
	learnset 9, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 12, CURSE
	learnset 18, SWIFT
	learnset 20, TAUNT
	learnset 22, SLASH
	learnset 25, HEX
	learnset 27, INFERNAL_PARADE_BITTER_MALICE ; new move
	learnset 29, SHADOW_CLAW
	learnset 32, AGILITY_ROCK_POLISH
	learnset 33, SHELL_SMASH ; Grudge
	learnset 34, FLATTER
	learnset 36, SHADOW_BALL
	learnset 37, DAZZLE ; Séance
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, HYPER_VOICE
	learnset 41, SUNNY_DAY ; Twilight Night
	learnset 43, U_TURN
	learnset 44, NASTY_PLOT
	learnset 46, FOUL_PLAY
	learnset 48, EXTRASENSORY
	learnset 52, PSYSHOCK ; Night Daze

	evos_attacks Zoroark
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 8, HONE_CLAWS
	learnset 9, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 12, CURSE
	learnset 18, SWIFT
	learnset 20, TAUNT
	learnset 22, SLASH
	learnset 25, HEX
	learnset 27, INFERNAL_PARADE_BITTER_MALICE ; new move
	learnset 29, SHADOW_CLAW
	learnset 32, SUBSTITUTE
	learnset 33, SHELL_SMASH ; Grudge
	learnset 34, FLATTER
	learnset 36, SHADOW_BALL
	learnset 37, DAZZLE ; Séance
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, HYPER_VOICE
	learnset 41, SUNNY_DAY ; Twilight Night
	learnset 43, U_TURN
	learnset 44, NASTY_PLOT
	learnset 46, FOUL_PLAY
	learnset 48, EXTRASENSORY
	learnset 50, FOCUS_BLAST
	learnset 55, DARK_PULSE
	learnset 60, PSYSHOCK ; Night Daze

	evos_attacks Rufflet
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, BRAVIARY, HISUIAN_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, BRAVIARY, HISUIAN_FORM
	evo_data EVOLVE_LEVEL, 36, BRAVIARY
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, HONE_CLAWS
	learnset 12, WING_ATTACK
	learnset 15, BUG_BITE ; Pluck (TM move)
	learnset 18, AGILITY_ROCK_POLISH
	learnset 21, ACID ; Air Cutter
	learnset 24, HYPER_VOICE
	learnset 27, CHARM ; Feather Dance
	learnset 30, AERIAL_ACE
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 36, SLASH
	learnset 37, TAILWIND ; new move
	learnset 41, AIR_SLASH
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 48, BRAVE_BIRD
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks BraviaryPlain
	learnset 1, PECK
	learnset 1, LEER
	learnset 6, HONE_CLAWS
	learnset 12, WING_ATTACK
	learnset 15, BUG_BITE ; Pluck (TM move)
	learnset 18, AGILITY_ROCK_POLISH
	learnset 21, ACID ; Air Cutter
	learnset 24, HYPER_VOICE
	learnset 27, CHARM ; Feather Dance
	learnset 30, AERIAL_ACE
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 36, SLASH
	learnset 37, TAILWIND ; new move
	learnset 41, AIR_SLASH
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 45, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 48, BRAVE_BIRD
	learnset 51, VENOSHOCK ; Gravel Storm (new move)
	learnset 53, CLOSE_COMBAT
	learnset 56, EXTREMESPEED ; Superpower
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks BraviaryHisuian
	learnset 1, NIGHT_SLASH
	learnset 1, LEER
	learnset 6, HONE_CLAWS
	learnset 12, WING_ATTACK
	learnset 18, AGILITY_ROCK_POLISH
	learnset 21, ACID ; Air Cutter
	learnset 24, HYPER_VOICE
	learnset 27, CHARM ; Feather Dance
	learnset 30, AERIAL_ACE
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 36, SLASH
	learnset 36, PSYBEAM
	learnset 37, TAILWIND ; new move
	learnset 38, FLAME_CHARGE_ESPER_WING
	learnset 41, AIR_SLASH
	learnset 41, PSYSHOCK
	learnset 42, DRAINING_KISS ; Storm Front
	learnset 45, PSYCHIC_M
	learnset 48, BRAVE_BIRD
	learnset 51, VENOSHOCK ; Gravel Storm (new move)
	learnset 53, HURRICANE
	learnset 56, EXTREMESPEED ; Superpower
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Bergmite
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, AVALUGG, HISUIAN_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, AVALUGG, HISUIAN_FORM
	evo_data EVOLVE_LEVEL, 37, AVALUGG
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH
	learnset 6, RAPID_SPIN
	learnset 6, EMBER ; Powder Snow
	learnset 9, CURSE
	learnset 12, ICY_WIND
	learnset 15, PROTECT
	learnset 18, AVALANCHE
	learnset 21, BITE
	learnset 24, FRESH_SNACK_RECOVER
	learnset 27, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, ICE_SHARD_BULLET_PUNCH
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, FORESIGHT ; Aurora Veil; new move
	learnset 40, ICICLE_CRASH
	learnset 43, ROCK_SLIDE
	learnset 46, CRUNCH
	learnset 51, EARTHQUAKE
	learnset 55, MIRROR_COAT
	learnset 60, AQUA_TAIL ; Mountain Gale

	evos_attacks AvaluggHisuian
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH
	learnset 6, RAPID_SPIN
	learnset 6, EMBER ; Powder Snow
	learnset 9, CURSE
	learnset 12, ICY_WIND
	learnset 15, PROTECT
	learnset 18, AVALANCHE
	learnset 21, BITE
	learnset 24, FRESH_SNACK_RECOVER
	learnset 27, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, ICE_SHARD_BULLET_PUNCH
	learnset 35, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 35, FORESIGHT ; Aurora Veil; new move
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, ICICLE_CRASH
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, ROCK_SLIDE
	learnset 46, CRUNCH
	learnset 51, EARTHQUAKE
	learnset 55, MIRROR_COAT
	learnset 61, AQUA_TAIL ; Mountain Gale

	evos_attacks Avalugg
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH
	learnset 6, RAPID_SPIN
	learnset 6, EMBER ; Powder Snow
	learnset 9, CURSE
	learnset 12, ICY_WIND
	learnset 15, PROTECT
	learnset 18, AVALANCHE
	learnset 21, BITE
	learnset 24, FRESH_SNACK_RECOVER
	learnset 27, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 30, ICE_SHARD_BULLET_PUNCH
	learnset 35, FORESIGHT ; Aurora Veil; new move
	learnset 36, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, BODY_SLAM
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 42, ICICLE_CRASH
	learnset 46, CRUNCH
	learnset 48, EXTREMESPEED ; Superpower
	learnset 51, DOUBLE_EDGE
	learnset 56, BLIZZARD
	learnset 61, AQUA_TAIL ; Mountain Gale

	evos_attacks Basculin
	evo_data EVOLVE_LEVEL, 40, BASCULEGION
	learnset 1, WATER_GUN
	learnset 1, LEER
	learnset 4, TACKLE_SCRATCH
	learnset 8, REVERSAL
	learnset 12, AQUA_JET
	learnset 16, BITE
	learnset 21, SCARY_FACE_STRING_SHOT
	learnset 24, HEADBUTT
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, CRUNCH
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, PSYCHO_CUT ; Psychic Fangs
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 38, DOUBLE_EDGE
	learnset 40, DIG_PHANTOM_FORCE_DIVE
	learnset 44, AQUA_TAIL
	learnset 51, OUTRAGE
	learnset 56, HEAD_SMASH
	learnset 60, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks Basculegion
	learnset 1, WATER_GUN
	learnset 1, DIG_PHANTOM_FORCE_DIVE
	learnset 8, REVERSAL
	learnset 16, AQUA_JET
	learnset 21, SCARY_FACE_STRING_SHOT
	learnset 24, AQUA_TAIL
	learnset 30, CRUNCH
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 33, SHELL_SMASH ; Grudge
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 36, DAZZLE ; Séance
	learnset 40, PSYCHO_CUT ; Psychic Fangs
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 46, ZEN_HEADBUTT
	learnset 50, DOUBLE_EDGE
	learnset 55, OUTRAGE
	learnset 56, HEAD_SMASH
	learnset 60, FLARE_BLITZ_WAVE_CRASH ; Wave Crash

	evos_attacks SamurottHisuian
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, AQUA_JET
	learnset 10, FOCUS_ENERGY
	learnset 13, BITE
	learnset 21, WATER_PULSE
	learnset 25, SLASH
	learnset 27, PSYCHO_CUT
	learnset 30, AQUA_TAIL
	learnset 33, HEADBUTT
	learnset 36, TAUNT
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, CEASELESS_EDGE_STONE_AXE
	learnset 40, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 42, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 45, HYDRO_PUMP_ARMOR_CANNON
	learnset 50, CRUNCH
	learnset 54, SWORDS_DANCE
	learnset 58, RAGE ; Sacred Sword (shares its slot)

	evos_attacks DecidueyeHisuian
	learnset 1, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Triple Arrows
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 6, SEISMIC_TOSS_NIGHT_SHADE
	learnset 10, RAZOR_LEAF
	learnset 12, SHADOW_SNEAK_MACH_PUNCH
	learnset 13, AERIAL_ACE
	learnset 16, PSYCHO_CUT
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 19, ROOST
	learnset 22, ENERGY_BALL
	learnset 23, BUG_BITE ; Pluck
	learnset 24, ACID ; Air Cutter
	learnset 25, TAUNT
	learnset 28, WING_ATTACK
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, TAILWIND ; new move
	learnset 35, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 38, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Triple Arrows
	learnset 44, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 45, PETAL_DANCE_AEROBLAST
	learnset 49, AIR_SLASH
	learnset 51, CHARM ; Feather Dance
	learnset 51, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Victory Dance
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 53, AURA_SPHERE
	learnset 55, OVERHEAT_LEAF_DRACO
	learnset 57, SOLAR_BEAM

	evos_attacks Swablu
	evo_data EVOLVE_LEVEL, 35, ALTARIA
	learnset 1, PECK
	learnset 1, GROWL
	learnset 4, SING_HYPNOSIS_SPORE
	learnset 7, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 10, SAFEGUARD
	learnset 13, CHARM ; Feather Dance
	learnset 16, SCARY_FACE_STRING_SHOT
	learnset 17, BUG_BITE ; Pluck (TM move)
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, HAZE
	learnset 25, ACID ; Air Cutter
	learnset 28, HEAL_BELL
	learnset 31, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 34, TAILWIND ; new move
	learnset 37, DRAGON_PULSE_POLLEN_PUFF
	learnset 40, PERISH_SONG
	learnset 43, MOONBLAST
	learnset 44, PLAY_ROUGH
	learnset 49, OUTRAGE
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Altaria
	learnset 1, DRAGONBREATH
	learnset 1, PECK
	learnset 1, GROWL
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 1, SAFEGUARD
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, HAZE
	learnset 1, HEAL_BELL
	learnset 1, BUG_BITE ; Pluck
	learnset 13, CHARM ; Feather Dance
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, ACID ; Air Cutter
	learnset 35, DRAGON_DANCE
	learnset 36, TAILWIND ; new move
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 38, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 40, DRAGON_PULSE_POLLEN_PUFF
	learnset 44, PLAY_ROUGH
	learnset 46, PERISH_SONG
	learnset 49, OUTRAGE
	learnset 52, MOONBLAST
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Shroomish
	evo_data EVOLVE_LEVEL, 23, BRELOOM
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 5, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 5, POISONPOWDER_POISON_GAS
	learnset 8, LEECH_SEED
	learnset 10, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 12, HEADBUTT
	learnset 16, MEGA_DRAIN
	learnset 22, GROWTH_WORK_UP
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 36, SWORDS_DANCE
	learnset 40, SING_HYPNOSIS_SPORE

	evos_attacks Breloom
	learnset 1, SHADOW_SNEAK_MACH_PUNCH
	learnset 1, ABSORB
	learnset 1, TACKLE_SCRATCH
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, POISONPOWDER_POISON_GAS
	learnset 1, LEECH_SEED
	learnset 1, HEADBUTT
	learnset 1, MEGA_DRAIN
	learnset 1, GROWTH_WORK_UP
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (non-canon)
	learnset 28, REVERSAL
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 36, SWORDS_DANCE
	learnset 40, SING_HYPNOSIS_SPORE
	learnset 41, DRAIN_PUNCH
	learnset 45, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade (non-canon)
	learnset 48, ROCK_SLIDE
	learnset 50, DYNAMICPUNCH
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, CLOSE_COMBAT

	evos_attacks Buneary
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, LOPUNNY
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, FORESIGHT
	learnset 1, ENDURE
	learnset 14, WING_ATTACK ; Covet (tutor or egg move)
	learnset 16, QUICK_ATTACK
	learnset 20, GROWTH_WORK_UP
	learnset 23, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 26, BATON_PASS
	learnset 27, FLATTER
	learnset 30, LOW_KICK
	learnset 33, AGILITY_ROCK_POLISH
	learnset 36, DOUBLE_KICK
	learnset 39, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 41, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 41, DRAIN_PUNCH
	learnset 43, CHARM
	learnset 46, ATTRACT
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, HI_JUMP_KICK
	learnset 53, ACROBATICS

	evos_attacks Lopunny
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, FORESIGHT
	learnset 1, ENDURE
	learnset 14, WING_ATTACK ; Covet (tutor or egg move)
	learnset 16, QUICK_ATTACK
	learnset 20, GROWTH_WORK_UP
	learnset 23, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 26, BATON_PASS
	learnset 27, FLATTER
	learnset 30, LOW_KICK
	learnset 33, AGILITY_ROCK_POLISH
	learnset 36, DOUBLE_KICK
	learnset 39, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 41, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 41, DRAIN_PUNCH
	learnset 43, CHARM
	learnset 46, ATTRACT
	learnset 46, U_TURN
	learnset 48, PLAY_ROUGH ; Thunder Kick (non-canon)
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Victory Dance
	learnset 50, HI_JUMP_KICK
	learnset 53, ACROBATICS

	evos_attacks Mimikyu
	learnset 1, TACKLE_SCRATCH
	learnset 6, SHADOW_SNEAK_MACH_PUNCH
	learnset 8, CHARM
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 20, TAUNT
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, SLASH
	learnset 28, FLATTER
	learnset 32, SHELL_SMASH ; Grudge
	learnset 37, SHADOW_CLAW
	learnset 41, SWORDS_DANCE
	learnset 44, DAZZLE ; Séance
	learnset 46, PLAY_ROUGH
	learnset 48, POWER_WHIP_WOOD_HAMMER ; Wood Hammer (canon egg move)
	learnset 50, PERISH_SONG
	learnset 55, DIG_PHANTOM_FORCE_DIVE

	evos_attacks Phantump
	evo_data EVOLVE_LEVEL, 36, TREVENANT
	learnset 1, TACKLE_SCRATCH
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 4, PECK ; Branch Poke
	learnset 10, FEINT_ATTACK
	learnset 19, HEX
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, LEECH_SEED
	learnset 28, SHADOW_BALL
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, GROWTH_WORK_UP
	learnset 35, DAZZLE ; Séance
	learnset 37, CURSE
	learnset 39, DIG_PHANTOM_FORCE_DIVE ; PhantomForce
	learnset 42, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 46, DESTINY_BOND
	learnset 50, POWER_WHIP_WOOD_HAMMER ; Wood Hammer

	evos_attacks Trevenant
	learnset 1, SHADOW_CLAW
	learnset 1, TACKLE_SCRATCH
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, PECK ; Branch Poke
	learnset 6, RAZOR_LEAF
	learnset 10, FEINT_ATTACK
	learnset 15, WILL_O_WISP
	learnset 19, HEX
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, LEECH_SEED
	learnset 28, SHADOW_BALL
	learnset 32, SHELL_SMASH ; Grudge
	learnset 33, GROWTH_WORK_UP
	learnset 35, DAZZLE ; Séance
	learnset 37, CURSE
	learnset 39, DIG_PHANTOM_FORCE_DIVE ; PhantomForce
	learnset 42, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 46, DESTINY_BOND
	learnset 46, DRAIN_PUNCH
	learnset 50, POWER_WHIP_WOOD_HAMMER ; Wood Hammer

	evos_attacks Scraggy
	evo_data EVOLVE_LEVEL, 39, SCRAFTY
	learnset 1, LEER
	learnset 1, LOW_KICK
	learnset 5, SMOKESCREEN_FLASH
	learnset 9, FEINT_ATTACK
	learnset 12, HEADBUTT
	learnset 16, SWAGGER
	learnset 20, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 23, PURSUIT
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, TAUNT
	learnset 32, TELEPORT ; Parting Shot (new move)
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 34, SCARY_FACE_STRING_SHOT
	learnset 37, DRAIN_PUNCH ; non-canon
	learnset 40, CRUNCH
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 45, DOUBLE_EDGE
	learnset 50, HEAD_SMASH

	evos_attacks Scrafty
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, LOW_KICK
	learnset 1, SMOKESCREEN_FLASH
	learnset 1, FEINT_ATTACK
	learnset 1, HEADBUTT
	learnset 1, SWAGGER
	learnset 1, PURSUIT
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 26, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 30, TAUNT
	learnset 33, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, TELEPORT ; Parting Shot (new move)
	learnset 37, DRAIN_PUNCH ; non-canon
	learnset 43, CRUNCH
	learnset 49, DOUBLE_EDGE
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, HEAD_SMASH
	learnset 60, CLOSE_COMBAT ; non-canon

	evos_attacks Joltik
	evo_data EVOLVE_LEVEL, 36, GALVANTULA
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, MEAN_LOOK_SPIDER_WEB
	learnset 4, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 7, SCREECH
	learnset 9, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 11, FIRE_SPIN_INFESTATION ; new move
	learnset 14, THUNDERPUNCH_THUNDER_FANG
	learnset 16, MYSTIC_FIRE ; Electroweb
	learnset 18, DOUBLE_SLAP_PIN_MISSILE
	learnset 23, DISABLE
	learnset 26, SLASH
	learnset 29, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 32, SIGNAL_BEAM
	learnset 33, SHOCKWAVE
	learnset 35, SPARK ; Cross Poison
	learnset 37, AGILITY_ROCK_POLISH
	learnset 40, SUCKER_PUNCH
	learnset 45, THUNDERBOLT
	learnset 48, BUG_BUZZ

	evos_attacks Galvantula
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, MEAN_LOOK_SPIDER_WEB
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, SCREECH
	learnset 1, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 1, THUNDERPUNCH_THUNDER_FANG
	learnset 1, DOUBLE_SLAP_PIN_MISSILE
	learnset 1, DISABLE
	learnset 1, SLASH
	learnset 1, SIGNAL_BEAM
	learnset 1, STICKY_WEB
	learnset 1, FIRE_SPIN_INFESTATION ; new move
	learnset 1, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 1, MYSTIC_FIRE ; Electroweb
	learnset 33, SHOCKWAVE
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, SPARK ; Cross Poison
	learnset 40, AGILITY_ROCK_POLISH
	learnset 46, SUCKER_PUNCH
	learnset 54, THUNDERBOLT
	learnset 60, BUG_BUZZ

	evos_attacks Minccino
	evo_data EVOLVE_ITEM, SHINY_STONE, CINCCINO
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 3, GROWL
	learnset 10, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 15, ENCORE
	learnset 19, SWIFT
	learnset 20, GROWTH_WORK_UP
	learnset 21, SING_HYPNOSIS_SPORE
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, MAGNITUDE ; Bullet Seed (TM move)
	learnset 26, DOUBLE_SLAP_PIN_MISSILE ; Tail Slap
	learnset 30, CHARM
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, KNOCK_OFF
	learnset 37, BODY_SLAM
	learnset 39, CAPTIVATE
	learnset 41, U_TURN
	learnset 43, HYPER_VOICE
	learnset 46, AQUA_TAIL
	learnset 49, DOUBLE_EDGE

	evos_attacks Cinccino
	learnset 1, ROCK_BLAST
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWTH_WORK_UP
	learnset 3, GROWL
	learnset 10, WING_ATTACK ; Covet (tutor or egg move)
	learnset 13, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 15, ENCORE
	learnset 19, SWIFT
	learnset 21, SING_HYPNOSIS_SPORE
	learnset 24, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 26, DOUBLE_SLAP_PIN_MISSILE ; Tail Slap
	learnset 30, CHARM
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 33, KNOCK_OFF
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 37, BODY_SLAM
	learnset 39, CAPTIVATE
	learnset 41, U_TURN
	learnset 43, HYPER_VOICE
	learnset 46, AQUA_TAIL
	learnset 49, DOUBLE_EDGE

	evos_attacks Noibat
	evo_data EVOLVE_LEVEL, 48, NOIVERN
	learnset 1, SCREECH
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, TACKLE_SCRATCH
	learnset 6, ABSORB
	learnset 11, GUST
	learnset 15, BITE
	learnset 20, AGILITY_ROCK_POLISH
	learnset 22, TAUNT
	learnset 23, ACID ; Air Cutter
	learnset 25, HYPER_VOICE
	learnset 28, DRAINING_KISS ; Storm Front
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 35, TAILWIND ; new move
	learnset 36, AIR_SLASH
	learnset 39, ROAR_SPELLBIND
	learnset 43, CRUNCH
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 57, HURRICANE
	learnset 62, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 66, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Overdrive; new move

	evos_attacks Noivern
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, SCREECH
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, TACKLE_SCRATCH
	learnset 1, ABSORB
	learnset 1, GUST
	learnset 1, BITE
	learnset 1, AGILITY_ROCK_POLISH
	learnset 1, HYPER_VOICE
	learnset 1, AIR_SLASH
	learnset 1, ROAR_SPELLBIND
	learnset 1, TAUNT
	learnset 23, ACID ; Air Cutter
	learnset 28, DRAINING_KISS ; Storm Front
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 49, CRUNCH
	learnset 51, TAILWIND ; new move
	learnset 53, VENOSHOCK ; Gravel Storm (new move)
	learnset 56, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Wyvern Cry
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 62, HURRICANE
	learnset 68, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 72, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Overdrive; new move

	evos_attacks Flittle
	evo_data EVOLVE_LEVEL, 35, ESPATHRA
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, CONFUSION
	learnset 8, CHARM ; Feather Dance
	learnset 15, QUICK_ATTACK
	learnset 19, PSYBEAM
	learnset 24, BUG_BITE ; Pluck
	learnset 29, AGILITY_ROCK_POLISH
	learnset 29, PSYSHOCK
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Lumina Crash
	learnset 34, HYPER_VOICE

	evos_attacks Espathra
	learnset 1, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Lumina Crash, evolution move
	learnset 1, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 1, CHARM ; Feather Dance
	learnset 1, PECK
	learnset 1, GROWL
	learnset 5, CONFUSION
	learnset 15, QUICK_ATTACK
	learnset 19, PSYBEAM
	learnset 24, BUG_BITE ; Pluck
	learnset 29, AGILITY_ROCK_POLISH
	learnset 29, PSYSHOCK
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Lumina Crash
	learnset 34, HYPER_VOICE
	learnset 38, SHADOW_BALL
	learnset 43, DAZZLINGLEAM
	learnset 45, ENERGY_BALL
	learnset 49, PSYCHIC_M
	learnset 54, DOUBLE_EDGE

	evos_attacks Dreepy
	evo_data EVOLVE_LEVEL, 30, DRAKLOAK
	learnset 1, QUICK_ATTACK
	learnset 1, LICK
	learnset 5, BITE
	learnset 7, FIRE_SPIN_INFESTATION ; new move
	learnset 9, DRAGON_RAGE
	learnset 12, PURSUIT
	learnset 15, MEGA_DRAIN ; Astonish
	learnset 18, HEX
	learnset 20, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 21, DRAGONBREATH
	learnset 22, BUBBLE_BEAM ; Laughing Gas
	learnset 24, AGILITY_ROCK_POLISH
	learnset 27, U_TURN

	evos_attacks Drakloak
	evo_data EVOLVE_LEVEL, 50, DRAGAPULT
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, QUICK_ATTACK
	learnset 1, BITE
	learnset 7, FIRE_SPIN_INFESTATION ; new move
	learnset 12, PURSUIT
	learnset 18, HEX
	learnset 21, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 22, BUBBLE_BEAM ; Laughing Gas
	learnset 24, AGILITY_ROCK_POLISH
	learnset 35, SHADOW_CLAW
	learnset 39, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 42, DRAGON_DANCE
	learnset 44, PSYCHO_CUT ; Psychic Fangs
	learnset 45, DAZZLE ; Séance
	learnset 48, DIG_PHANTOM_FORCE_DIVE
	learnset 56, DRAGON_CLAW
	learnset 58, DIZZY_PUNCH ; Dragon Rush
	learnset 61, DOUBLE_EDGE

	evos_attacks Dragapult
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, QUICK_ATTACK
	learnset 1, BITE
	learnset 1, BONEMERANG_DRAGON_DARTS ; Dragon Darts; evolution move
	learnset 7, FIRE_SPIN_INFESTATION ; new move
	learnset 12, PURSUIT
	learnset 18, HEX
	learnset 21, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Ominous Wind
	learnset 22, BUBBLE_BEAM ; Laughing Gas
	learnset 24, AGILITY_ROCK_POLISH
	learnset 39, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 42, DRAGON_DANCE
	learnset 44, PSYCHO_CUT ; Psychic Fangs
	learnset 45, DAZZLE ; Séance
	learnset 52, DIG_PHANTOM_FORCE_DIVE
	learnset 55, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 56, DRAGON_CLAW
	learnset 61, DOUBLE_EDGE
	learnset 63, DIZZY_PUNCH ; Dragon Rush
	learnset 66, OVERHEAT_LEAF_DRACO

	evos_attacks Deino
	evo_data EVOLVE_LEVEL, 38, ZWEILOUS
	learnset 1, TACKLE_SCRATCH
	learnset 1, DRAGON_RAGE
	learnset 4, FOCUS_ENERGY
	learnset 9, BITE
	learnset 12, HEADBUTT
	learnset 17, DRAGONBREATH
	learnset 20, ROAR_SPELLBIND
	learnset 25, CRUNCH
	learnset 28, BODY_SLAM
	learnset 32, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, HONE_CLAWS
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 42, DRAGON_CLAW
	learnset 48, DARK_PULSE
	learnset 52, SCARY_FACE_STRING_SHOT
	learnset 54, DIZZY_PUNCH ; Dragon Rush
	learnset 58, HYPER_VOICE
	learnset 62, OUTRAGE

	evos_attacks Zweilous
	evo_data EVOLVE_LEVEL, 55, HYDREIGON
	learnset 1, TACKLE_SCRATCH
	learnset 1, DRAGON_RAGE
	learnset 4, FOCUS_ENERGY
	learnset 9, BITE
	learnset 12, HEADBUTT
	learnset 17, DRAGONBREATH
	learnset 20, ROAR_SPELLBIND
	learnset 25, CRUNCH
	learnset 28, BODY_SLAM
	learnset 32, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, HONE_CLAWS
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 42, DRAGON_CLAW
	learnset 44, MUD_SLAP_TWIN_BEAM ; Twin Beam
	learnset 48, DARK_PULSE
	learnset 52, SCARY_FACE_STRING_SHOT
	learnset 54, DIZZY_PUNCH ; Dragon Rush
	learnset 58, HYPER_VOICE
	learnset 64, OUTRAGE

	evos_attacks Hydreigon
	learnset 1, TRI_ATTACK
	learnset 1, TACKLE_SCRATCH
	learnset 1, DRAGON_RAGE
	learnset 4, FOCUS_ENERGY
	learnset 9, BITE
	learnset 12, HEADBUTT
	learnset 17, DRAGONBREATH
	learnset 20, ROAR_SPELLBIND
	learnset 25, CRUNCH
	learnset 28, BODY_SLAM
	learnset 32, DRAGON_PULSE_POLLEN_PUFF
	learnset 36, HONE_CLAWS
	learnset 39, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, DRAGON_CLAW
	learnset 44, MUD_SLAP_TWIN_BEAM ; Twin Beam
	learnset 48, DARK_PULSE
	learnset 52, SCARY_FACE_STRING_SHOT
	learnset 54, DIZZY_PUNCH ; Dragon Rush
	learnset 56, TAILWIND ; new move
	learnset 57, MINIMIZE ; Defog (new move)
	learnset 58, NASTY_PLOT
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 62, PSYSHOCK ; Night Daze (non-canon)
	learnset 64, HYPER_VOICE
	learnset 66, POWER_GEM ; Fiery Wrath (non-canon)
	learnset 68, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 70, VENOSHOCK ; Gravel Storm (new move)
	learnset 72, OUTRAGE
	learnset 76, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER ; Hydra Blast (new move)

	evos_attacks Axew
	evo_data EVOLVE_LEVEL, 38, FRAXURE
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER
	learnset 7, PURSUIT
	learnset 10, DRAGON_RAGE
	learnset 13, DRAGONBREATH
	learnset 16, SCARY_FACE_STRING_SHOT
	learnset 20, SLASH
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, METAL_CLAW
	learnset 26, HI_JUMP_KICK ; Dragon Tail
	learnset 28, DRAGON_CLAW
	learnset 30, FAKE_OUT ; First Impression (egg move)
	learnset 32, DRAGON_DANCE
	learnset 36, NIGHT_SLASH
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 41, DRAGON_PULSE_POLLEN_PUFF
	learnset 46, SWORDS_DANCE
	learnset 50, IRON_HEAD_HYPER_FANG
	learnset 56, OUTRAGE
	learnset 61, GIGA_IMPACT

	evos_attacks Fraxure
	evo_data EVOLVE_LEVEL, 48, HAXORUS
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER
	learnset 7, PURSUIT
	learnset 10, DRAGON_RAGE
	learnset 13, DRAGONBREATH
	learnset 16, SCARY_FACE_STRING_SHOT
	learnset 20, SLASH
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, METAL_CLAW
	learnset 26, HI_JUMP_KICK ; Dragon Tail
	learnset 28, DRAGON_CLAW
	learnset 32, DRAGON_DANCE
	learnset 34, FAKE_OUT ; First Impression (egg or TM move of its line)
	learnset 36, NIGHT_SLASH
	learnset 38, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, DRAGON_PULSE_POLLEN_PUFF
	learnset 48, SWORDS_DANCE
	learnset 54, IRON_HEAD_HYPER_FANG
	learnset 60, OUTRAGE
	learnset 66, GIGA_IMPACT

	evos_attacks Haxorus
	learnset 1, OUTRAGE
	learnset 1, TACKLE_SCRATCH
	learnset 4, LEER
	learnset 7, PURSUIT
	learnset 10, DRAGON_RAGE
	learnset 13, DRAGONBREATH
	learnset 16, SCARY_FACE_STRING_SHOT
	learnset 20, SLASH
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, METAL_CLAW
	learnset 26, HI_JUMP_KICK ; Dragon Tail
	learnset 28, DRAGON_CLAW
	learnset 32, DRAGON_DANCE
	learnset 36, NIGHT_SLASH
	learnset 38, FAKE_OUT ; First Impression (egg or TM move of its line)
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, DRAGON_PULSE_POLLEN_PUFF
	learnset 48, SWORDS_DANCE
	learnset 50, EARTHQUAKE
	learnset 54, CLOSE_COMBAT
	learnset 58, IRON_HEAD_HYPER_FANG
	learnset 66, OUTRAGE
	learnset 74, GIGA_IMPACT

	evos_attacks Gothita
	evo_data EVOLVE_LEVEL, 32, GOTHORITA
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 3, CONFUSION
	learnset 7, GROWL
	learnset 10, PURSUIT
	learnset 10, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 14, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, PSYBEAM
	learnset 19, DRAINING_KISS
	learnset 24, FEINT_ATTACK
	learnset 25, PSYSHOCK
	learnset 26, MYSTIC_FIRE
	learnset 28, FLATTER
	learnset 31, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 33, SING_HYPNOSIS_SPORE
	learnset 35, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 37, PSYCHIC_M
	learnset 40, DARK_PULSE
	learnset 43, AMNESIA ; Spell Ward; new move
	learnset 46, CHARM
	learnset 48, NASTY_PLOT
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Gothorita
	evo_data EVOLVE_LEVEL, 41, GOTHITELLE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 3, CONFUSION
	learnset 7, GROWL
	learnset 10, PURSUIT
	learnset 10, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 14, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, PSYBEAM
	learnset 19, DRAINING_KISS
	learnset 24, FEINT_ATTACK
	learnset 25, PSYSHOCK
	learnset 26, MYSTIC_FIRE
	learnset 28, FLATTER
	learnset 31, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 34, SING_HYPNOSIS_SPORE
	learnset 36, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 39, PSYCHIC_M
	learnset 43, DARK_PULSE
	learnset 46, AMNESIA ; Spell Ward; new move
	learnset 50, CHARM
	learnset 53, NASTY_PLOT
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Gothitelle
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 3, CONFUSION
	learnset 7, GROWL
	learnset 10, PURSUIT
	learnset 10, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 14, DOUBLE_SLAP_PIN_MISSILE
	learnset 16, PSYBEAM
	learnset 19, DRAINING_KISS
	learnset 24, FEINT_ATTACK
	learnset 25, PSYSHOCK
	learnset 26, MYSTIC_FIRE
	learnset 28, FLATTER
	learnset 31, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 34, SING_HYPNOSIS_SPORE
	learnset 37, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 39, PSYCHIC_M
	learnset 45, DARK_PULSE
	learnset 49, AMNESIA ; Spell Ward; new move
	learnset 54, CHARM
	learnset 59, NASTY_PLOT
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Venipede
	evo_data EVOLVE_LEVEL, 22, WHIRLIPEDE
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROLLOUT
	learnset 5, POISON_STING
	learnset 8, SCREECH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, PURSUIT
	learnset 15, PROTECT
	learnset 17, KARATE_CHOP ; Poison Tail
	learnset 19, POISON_FANG
	learnset 22, BUG_BITE
	learnset 24, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 26, VENOSHOCK
	learnset 27, WRAP ; Mortal Spin
	learnset 29, AGILITY_ROCK_POLISH
	learnset 33, X_SCISSOR
	learnset 36, TOXIC
	learnset 38, POISON_JAB
	learnset 40, TOXIC_SPIKES
	learnset 43, DOUBLE_EDGE

	evos_attacks Whirlipede
	evo_data EVOLVE_LEVEL, 30, SCOLIPEDE
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROLLOUT
	learnset 5, POISON_STING
	learnset 8, SCREECH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, PURSUIT
	learnset 15, PROTECT
	learnset 17, KARATE_CHOP ; Poison Tail
	learnset 19, POISON_FANG
	learnset 21, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 22, BUG_BITE
	learnset 24, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 27, WRAP ; Mortal Spin
	learnset 28, VENOSHOCK
	learnset 32, AGILITY_ROCK_POLISH
	learnset 37, X_SCISSOR
	learnset 41, TOXIC
	learnset 43, POISON_JAB
	learnset 46, TOXIC_SPIKES
	learnset 50, DOUBLE_EDGE

	evos_attacks Scolipede
	learnset 1, POWER_WHIP_WOOD_HAMMER
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, ROLLOUT
	learnset 5, POISON_STING
	learnset 8, SCREECH
	learnset 10, FIRE_SPIN_INFESTATION ; new move
	learnset 12, PURSUIT
	learnset 15, PROTECT
	learnset 17, KARATE_CHOP ; Poison Tail
	learnset 19, POISON_FANG
	learnset 22, BUG_BITE
	learnset 24, POISONPOWDER_POISON_GAS ; Toxic Thread
	learnset 27, WRAP ; Mortal Spin
	learnset 28, VENOSHOCK
	learnset 31, SPARK ; Cross Poison
	learnset 33, AGILITY_ROCK_POLISH
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, X_SCISSOR
	learnset 44, TOXIC
	learnset 47, POISON_JAB
	learnset 50, TOXIC_SPIKES
	learnset 55, DOUBLE_EDGE
	learnset 65, POWER_WHIP_WOOD_HAMMER

	evos_attacks Trapinch
	evo_data EVOLVE_LEVEL, 35, VIBRAVA
	learnset 1, BITE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, FEINT_ATTACK
	learnset 8, BULLDOZE
	learnset 12, MAGNITUDE
	learnset 15, ROCK_SLIDE
	learnset 19, DIG_PHANTOM_FORCE_DIVE
	learnset 22, CRUNCH
	learnset 24, SCALD ; Scorching Sands (TM move)
	learnset 26, EARTH_POWER
	learnset 29, X_SCISSOR
	learnset 30, FAKE_OUT ; First Impression (egg move)
	learnset 33, EARTHQUAKE
	learnset 36, SANDSTORM
	learnset 40, CLOSE_COMBAT
	learnset 42, EXTREMESPEED ; Superpower
	learnset 43, HYPER_BEAM

	evos_attacks Vibrava
	evo_data EVOLVE_LEVEL, 45, FLYGON
	learnset 1, BITE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, FEINT_ATTACK
	learnset 1, DRAGON_RAGE ; Sonic Boom
	learnset 8, BULLDOZE
	learnset 12, MAGNITUDE
	learnset 15, ROCK_SLIDE
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 22, SCREECH
	learnset 24, SCALD ; Scorching Sands (TM move)
	learnset 26, EARTH_POWER
	learnset 29, BUG_BUZZ
	learnset 33, EARTHQUAKE
	learnset 34, FAKE_OUT ; First Impression (egg or TM move of its line)
	learnset 35, DRAGONBREATH
	learnset 36, SANDSTORM
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, TAILWIND ; new move
	learnset 39, ACID ; Air Cutter
	learnset 40, HYPER_VOICE
	learnset 41, MINIMIZE ; Defog (new move)
	learnset 43, HYPER_BEAM
	learnset 47, EXTREMESPEED ; Superpower
	learnset 50, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 52, DIZZY_PUNCH ; Dragon Rush
	learnset 56, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Flygon
	learnset 1, DRAGON_CLAW
	learnset 1, DRAGON_DANCE
	learnset 1, BITE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, FEINT_ATTACK
	learnset 1, DRAGON_RAGE ; Sonic Boom
	learnset 8, BULLDOZE
	learnset 12, MAGNITUDE
	learnset 15, ROCK_SLIDE
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 22, SCREECH
	learnset 24, SCALD ; Scorching Sands (TM move)
	learnset 26, EARTH_POWER
	learnset 29, BUG_BUZZ
	learnset 33, EARTHQUAKE
	learnset 35, DRAGONBREATH
	learnset 36, SANDSTORM
	learnset 37, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, TAILWIND ; new move
	learnset 38, FAKE_OUT ; First Impression (egg or TM move of its line)
	learnset 39, ACID ; Air Cutter
	learnset 40, HYPER_VOICE
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 43, HYPER_BEAM
	learnset 45, MINIMIZE ; Defog (new move)
	learnset 47, OUTRAGE
	learnset 49, VENOSHOCK ; Gravel Storm (new move)
	learnset 53, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 55, EXTREMESPEED ; Superpower
	learnset 57, DIZZY_PUNCH ; Dragon Rush
	learnset 60, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Mawile
	learnset 1, GROWL
	learnset 1, LEER
	learnset 1, LICK
	learnset 1, DRAINING_KISS
	learnset 5, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 9, BITE
	learnset 13, DISARM_VOICE
	learnset 17, METAL_CLAW
	learnset 21, FEINT_ATTACK
	learnset 25, BATON_PASS
	learnset 27, FLATTER
	learnset 29, CRUNCH
	learnset 33, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 35, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 37, SUCKER_PUNCH
	learnset 41, ICE_SHARD_BULLET_PUNCH
	learnset 45, IRON_HEAD_HYPER_FANG
	learnset 47, PSYCHO_CUT ; Psychic Fangs
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 49, PLAY_ROUGH
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear

	evos_attacks Emolga
	learnset 1, THUNDERSHOCK
	learnset 4, QUICK_ATTACK
	learnset 7, GROWL
	learnset 10, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 13, SPARK
	learnset 16, PURSUIT
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 19, DOUBLE_TEAM
	learnset 22, SHOCKWAVE
	learnset 26, AIR_SLASH
	learnset 28, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 30, ACROBATICS
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 34, LIGHT_SCREEN
	learnset 38, ENCORE
	learnset 42, VOLT_SWITCH
	learnset 46, AGILITY_ROCK_POLISH
	learnset 50, THUNDERBOLT

	evos_attacks Charcadet
	evo_data EVOLVE_ITEM, SUN_STONE, ARMAROUGE
	evo_data EVOLVE_ITEM, MOON_STONE, CERULEDGE
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, SMOKESCREEN_FLASH
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 12, FIRE_SPIN_INFESTATION
	learnset 16, WILL_O_WISP
	learnset 20, SEISMIC_TOSS_NIGHT_SHADE
	learnset 24, FLAME_CHARGE_ESPER_WING
	learnset 28, FIRE_PUNCH_FIRE_FANG
	learnset 32, FLAMETHROWER
	learnset 33, SHELL_SMASH ; Grudge
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Armarouge
	learnset 1, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	learnset 1, PROTECT
	learnset 1, LEER
	learnset 1, EMBER
	learnset 1, PSYSHOCK
	learnset 4, SMOKESCREEN_FLASH
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 12, FIRE_SPIN_INFESTATION
	learnset 16, WILL_O_WISP
	learnset 20, SEISMIC_TOSS_NIGHT_SHADE
	learnset 24, FLAME_CHARGE_ESPER_WING
	learnset 28, FIRE_PUNCH_FIRE_FANG
	learnset 32, FLAMETHROWER
	learnset 33, SHELL_SMASH ; Grudge
	learnset 35, SCALD ; Scorching Sands (TM move)
	learnset 37, CALM_MIND
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 42, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 48, PSYCHIC_M
	learnset 52, AURA_SPHERE
	learnset 56, OVERHEAT_LEAF_DRACO
	learnset 62, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Ceruledge
	learnset 1, SUPER_FANG ; Solar Blade
	learnset 1, SHADOW_SNEAK_MACH_PUNCH
	learnset 1, LEER
	learnset 1, EMBER
	learnset 4, SMOKESCREEN_FLASH
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 12, FIRE_SPIN_INFESTATION
	learnset 16, WILL_O_WISP
	learnset 20, SEISMIC_TOSS_NIGHT_SHADE
	learnset 24, FLAME_CHARGE_ESPER_WING
	learnset 28, FIRE_PUNCH_FIRE_FANG
	learnset 32, FLAMETHROWER
	learnset 33, SHELL_SMASH ; Grudge
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, SWORDS_DANCE
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 42, NIGHT_SLASH
	learnset 44, DAZZLE ; Séance
	learnset 48, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 52, PSYCHO_CUT
	learnset 56, DIG_PHANTOM_FORCE_DIVE
	learnset 59, CLOSE_COMBAT
	learnset 62, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Dedenne
	learnset 1, THUNDERSHOCK
	learnset 1, GROWL
	learnset 5, TACKLE_SCRATCH
	learnset 10, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, SPARK
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, CHARM
	learnset 23, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 25, DRAINING_KISS
	learnset 26, SHOCKWAVE
	learnset 28, CAPTIVATE ; Eerie Impulse (egg move)
	learnset 30, VOLT_SWITCH
	learnset 35, REST
	learnset 35, SLEEP_TALK
	learnset 40, THUNDERBOLT
	learnset 45, PLAY_ROUGH
	learnset 50, SUPER_FANG
	learnset 55, ENCORE
	learnset 60, THUNDER

	evos_attacks Torchic
	evo_data EVOLVE_LEVEL, 16, COMBUSKEN
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 10, MUD_SLAP_TWIN_BEAM
	learnset 14, PECK
	learnset 19, FIRE_SPIN_INFESTATION
	learnset 23, QUICK_ATTACK
	learnset 28, FOCUS_ENERGY
	learnset 32, SLASH
	learnset 33, CHARM ; Feather Dance
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 37, AERIAL_ACE
	learnset 41, FLAMETHROWER
	learnset 44, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Combusken
	evo_data EVOLVE_LEVEL, 36, BLAZIKEN
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 10, MUD_SLAP_TWIN_BEAM
	learnset 14, PECK
	learnset 20, FIRE_SPIN_INFESTATION
	learnset 25, QUICK_ATTACK
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 30, BULK_UP
	learnset 33, CHARM ; Feather Dance
	learnset 35, SLASH
	learnset 38, MINIMIZE ; Defog (new move)
	learnset 40, FIRE_PUNCH_FIRE_FANG
	learnset 45, FLAMETHROWER
	learnset 48, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 50, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Blaziken
	learnset 1, HI_JUMP_KICK
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 10, MUD_SLAP_TWIN_BEAM
	learnset 14, PECK
	learnset 20, FIRE_SPIN_INFESTATION
	learnset 25, QUICK_ATTACK
	learnset 28, TELEPORT ; Coaching (TM move)
	learnset 30, BULK_UP
	learnset 33, CHARM ; Feather Dance
	learnset 35, SLASH
	learnset 36, ICICLE_CRASH ; Blaze Kick
	learnset 38, SCALD ; Scorching Sands (TM move)
	learnset 42, BRAVE_BIRD
	learnset 43, MINIMIZE ; Defog (new move)
	learnset 48, FLARE_BLITZ_WAVE_CRASH
	learnset 49, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 54, CLOSE_COMBAT

	evos_attacks Mudbray
	evo_data EVOLVE_LEVEL, 30, MUDSDALE
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, ROCK_SMASH
	learnset 4, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 8, DOUBLE_KICK
	learnset 12, BULLDOZE
	learnset 16, STOMP_DIRE_CLAW
	learnset 20, STRENGTH
	learnset 24, COUNTER
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, MAGNITUDE
	learnset 32, BODY_SLAM
	learnset 36, EARTHQUAKE
	learnset 40, DOUBLE_EDGE
	learnset 44, CLOSE_COMBAT
	learnset 48, EXTREMESPEED ; Superpower

	evos_attacks Mudsdale
	learnset 1, MUD_SLAP_TWIN_BEAM
	learnset 1, ROCK_SMASH
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 1, DOUBLE_KICK
	learnset 12, BULLDOZE
	learnset 16, STOMP_DIRE_CLAW
	learnset 20, STRENGTH
	learnset 24, COUNTER
	learnset 26, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 28, MAGNITUDE
	learnset 34, BODY_SLAM
	learnset 40, EARTHQUAKE
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 46, DOUBLE_EDGE
	learnset 52, CLOSE_COMBAT
	learnset 58, EXTREMESPEED ; Superpower

	evos_attacks Aron
	evo_data EVOLVE_LEVEL, 32, LAIRON
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 7, HEADBUTT
	learnset 10, METAL_CLAW
	learnset 13, ROCK_THROW_VINE_WHIP
	learnset 16, PROTECT
	learnset 19, ROAR_SPELLBIND
	learnset 22, IRON_HEAD_HYPER_FANG
	learnset 25, ROCK_SLIDE
	learnset 28, BODY_SLAM
	learnset 31, SCREECH
	learnset 31, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 34, IRON_TAIL
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 37, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 40, DOUBLE_EDGE
	learnset 43, AGILITY_ROCK_POLISH
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 46, GYRO_BALL
	learnset 49, HEAD_SMASH
	learnset 50, EXTREMESPEED ; Superpower
	learnset 52, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear

	evos_attacks Lairon
	evo_data EVOLVE_LEVEL, 42, AGGRON
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 7, HEADBUTT
	learnset 10, METAL_CLAW
	learnset 13, ROCK_THROW_VINE_WHIP
	learnset 16, PROTECT
	learnset 19, ROAR_SPELLBIND
	learnset 22, IRON_HEAD_HYPER_FANG
	learnset 25, ROCK_SLIDE
	learnset 28, BODY_SLAM
	learnset 35, SCREECH
	learnset 35, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 40, IRON_TAIL
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, DOUBLE_EDGE
	learnset 53, EXTREMESPEED ; Superpower
	learnset 55, AGILITY_ROCK_POLISH
	learnset 58, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 60, GYRO_BALL
	learnset 65, HEAD_SMASH

	evos_attacks Aggron
	learnset 1, TACKLE_SCRATCH
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 7, HEADBUTT
	learnset 10, METAL_CLAW
	learnset 13, ROCK_THROW_VINE_WHIP
	learnset 16, PROTECT
	learnset 19, ROAR_SPELLBIND
	learnset 22, IRON_HEAD_HYPER_FANG
	learnset 25, ROCK_SLIDE
	learnset 28, BODY_SLAM
	learnset 35, SCREECH
	learnset 35, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 40, IRON_TAIL
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 48, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 55, DOUBLE_EDGE
	learnset 58, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	learnset 60, EXTREMESPEED ; Superpower
	learnset 62, AGILITY_ROCK_POLISH
	learnset 66, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 69, GYRO_BALL
	learnset 76, HEAD_SMASH

	evos_attacks Numel
	evo_data EVOLVE_LEVEL, 33, CAMERUPT
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 8, FOCUS_ENERGY
	learnset 12, MAGNITUDE
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 19, AMNESIA
	learnset 22, BULLDOZE
	learnset 24, SCALD ; Scorching Sands (TM move)
	learnset 26, EARTH_POWER
	learnset 28, MOONBLAST ; Boil
	learnset 29, CURSE
	learnset 31, BODY_SLAM
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 36, FLAMETHROWER
	learnset 36, FOUL_PLAY ; Body Press (TM move)
	learnset 40, EARTHQUAKE
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 43, FIRE_BLAST
	learnset 47, DOUBLE_EDGE

	evos_attacks Camerupt
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 8, FOCUS_ENERGY
	learnset 12, MAGNITUDE
	learnset 15, FIRE_SPIN_INFESTATION
	learnset 19, AMNESIA
	learnset 22, BULLDOZE
	learnset 24, SCALD ; Scorching Sands (TM move)
	learnset 26, EARTH_POWER
	learnset 28, MOONBLAST ; Boil
	learnset 29, CURSE
	learnset 31, BODY_SLAM
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 39, FLAMETHROWER
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 42, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 46, EARTHQUAKE
	learnset 52, FIRE_BLAST
	learnset 59, DOUBLE_EDGE
	learnset 64, OVERHEAT_LEAF_DRACO

	evos_attacks Cottonee
	evo_data EVOLVE_ITEM, SUN_STONE, WHIMSICOTT
	learnset 1, ABSORB
	learnset 1, DISARM_VOICE
	learnset 3, GROWTH_WORK_UP
	learnset 6, LEECH_SEED
	learnset 9, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 12, MEGA_DRAIN
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 18, RAZOR_LEAF
	learnset 21, POISONPOWDER_POISON_GAS
	learnset 22, FLATTER
	learnset 24, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 27, CHARM
	learnset 30, DRAINING_KISS
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, ENERGY_BALL
	learnset 36, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 39, SUNNY_DAY
	learnset 42, MOONBLAST
	learnset 45, SOLAR_BEAM

	evos_attacks Whimsicott
	learnset 1, ABSORB
	learnset 1, DISARM_VOICE
	learnset 1, GROWTH_WORK_UP
	learnset 1, LEECH_SEED
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, MEGA_DRAIN
	learnset 1, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 1, CHARM
	learnset 1, GUST
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; egg move of its line
	learnset 1, WING_ATTACK ; Covet (tutor or egg move)
	learnset 10, RAZOR_LEAF
	learnset 19, POISONPOWDER_POISON_GAS
	learnset 24, FLATTER
	learnset 28, DRAINING_KISS
	learnset 28, TAILWIND ; new move
	learnset 36, MINIMIZE ; Defog (new move)
	learnset 37, ENERGY_BALL
	learnset 42, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Cotton Guard
	learnset 46, HURRICANE
	learnset 50, MOONBLAST

	evos_attacks Fennekin
	evo_data EVOLVE_LEVEL, 16, BRAIXEN
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 8, GROWTH_WORK_UP
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 17, FIRE_SPIN_INFESTATION
	learnset 20, PSYBEAM
	learnset 25, LIGHT_SCREEN
	learnset 29, MYSTIC_FIRE
	learnset 31, PSYSHOCK
	learnset 33, FLAMETHROWER
	learnset 35, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 37, CALM_MIND
	learnset 39, AMNESIA ; Spell Ward; new move
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 41, PSYCHIC_M
	learnset 43, HEAL_BELL ; Magus Robe; new move
	learnset 45, FIRE_BLAST
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Braixen
	evo_data EVOLVE_LEVEL, 36, DELPHOX
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, EMBER
	learnset 1, GROWTH_WORK_UP
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 18, FIRE_SPIN_INFESTATION
	learnset 22, PSYBEAM
	learnset 27, LIGHT_SCREEN
	learnset 31, MYSTIC_FIRE
	learnset 36, FLAMETHROWER
	learnset 36, PSYSHOCK
	learnset 39, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 41, CALM_MIND
	learnset 43, AMNESIA ; Spell Ward; new move
	learnset 45, HEAL_BELL ; Magus Robe; new move
	learnset 46, PSYCHIC_M
	learnset 48, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 51, FIRE_BLAST
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Delphox
	learnset 1, MYSTIC_FIRE
	learnset 1, SHADOW_BALL
	learnset 1, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, EMBER
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 18, FIRE_SPIN_INFESTATION
	learnset 22, PSYBEAM
	learnset 27, LIGHT_SCREEN
	learnset 31, MYSTIC_FIRE
	learnset 37, SCALD ; Scorching Sands (TM move)
	learnset 38, FLAMETHROWER
	learnset 38, PSYSHOCK
	learnset 40, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 42, CALM_MIND
	learnset 44, AMNESIA ; Spell Ward; new move
	learnset 46, HEAL_BELL ; Magus Robe; new move
	learnset 47, PSYCHIC_M
	learnset 49, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 51, TRICK_ROOM
	learnset 57, FIRE_BLAST
	learnset 62, OVERHEAT_LEAF_DRACO
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks FennekinPaldean
	evo_data EVOLVE_LEVEL, 16, BRAIXEN, PALDEAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, EMBER
	learnset 8, GROWTH_WORK_UP
	learnset 10, DISARM_VOICE ; new move
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 17, FIRE_SPIN_INFESTATION
	learnset 20, PSYBEAM
	learnset 23, DRAINING_KISS ; new move
	learnset 25, LIGHT_SCREEN
	learnset 29, MYSTIC_FIRE
	learnset 31, PSYSHOCK
	learnset 32, ROAR_SPELLBIND ; Spellbind
	learnset 33, FLAMETHROWER
	learnset 34, DAZZLINGLEAM ; new move
	learnset 36, AMNESIA ; Spell Ward
	learnset 37, CALM_MIND
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 40, HEAL_BELL ; Magus Robe
	learnset 41, PSYCHIC_M
	learnset 45, FIRE_BLAST
	learnset 48, MOONBLAST ; new move
	learnset 65, ROOST ; Arcane Bloom

	evos_attacks BraixenPaldean
	evo_data EVOLVE_LEVEL, 36, DELPHOX, PALDEAN_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, EMBER
	learnset 1, GROWTH_WORK_UP
	learnset 10, DISARM_VOICE ; new move
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 18, FIRE_SPIN_INFESTATION
	learnset 22, PSYBEAM
	learnset 25, DRAINING_KISS ; new move
	learnset 27, LIGHT_SCREEN
	learnset 31, MYSTIC_FIRE
	learnset 35, ROAR_SPELLBIND ; Spellbind
	learnset 36, FLAMETHROWER
	learnset 36, PSYSHOCK
	learnset 38, DAZZLINGLEAM ; new move
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 40, AMNESIA ; Spell Ward
	learnset 41, CALM_MIND
	learnset 42, HEAL_BELL ; Magus Robe
	learnset 45, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 46, PSYCHIC_M
	learnset 51, FIRE_BLAST
	learnset 53, MOONBLAST ; new move
	learnset 65, ROOST ; Arcane Bloom

	evos_attacks DelphoxPaldean
	learnset 1, MYSTIC_FIRE
	learnset 1, SHADOW_BALL
	learnset 1, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, EMBER
	learnset 10, DISARM_VOICE ; new move
	learnset 11, FLAME_CHARGE_ESPER_WING
	learnset 12, WING_ATTACK ; Covet (tutor or egg move)
	learnset 14, CONFUSION
	learnset 18, FIRE_SPIN_INFESTATION
	learnset 22, PSYBEAM
	learnset 25, DRAINING_KISS ; new move
	learnset 27, LIGHT_SCREEN
	learnset 31, MYSTIC_FIRE
	learnset 37, ROAR_SPELLBIND ; Spellbind
	learnset 37, SCALD ; Scorching Sands (TM move)
	learnset 38, FLAMETHROWER
	learnset 38, PSYSHOCK
	learnset 39, DAZZLINGLEAM ; new move
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 41, AMNESIA ; Spell Ward
	learnset 42, CALM_MIND
	learnset 43, HEAL_BELL ; Magus Robe
	learnset 46, HYDRO_PUMP_ARMOR_CANNON ; Eerie Spell
	learnset 47, PSYCHIC_M
	learnset 51, TRICK_ROOM
	learnset 53, MOONBLAST ; new move
	learnset 57, FIRE_BLAST
	learnset 62, OVERHEAT_LEAF_DRACO
	learnset 65, ROOST ; Arcane Bloom

	evos_attacks Fletchling
	evo_data EVOLVE_LEVEL, 17, FLETCHINDER
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 5, QUICK_ATTACK
	learnset 8, PECK
	learnset 11, AGILITY_ROCK_POLISH
	learnset 14, REVERSAL
	learnset 17, WING_ATTACK
	learnset 21, ROOST
	learnset 23, ACID ; Air Cutter
	learnset 25, AERIAL_ACE
	learnset 27, CHARM ; Feather Dance
	learnset 29, STEEL_WING_PSYSHIELD_BASH
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 34, DOUBLE_EDGE
	learnset 35, TAILWIND ; new move
	learnset 39, BRAVE_BIRD
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave

	evos_attacks Fletchinder
	evo_data EVOLVE_LEVEL, 35, TALONFLAME
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, QUICK_ATTACK
	learnset 1, PECK
	learnset 1, EMBER
	learnset 11, AGILITY_ROCK_POLISH
	learnset 14, REVERSAL
	learnset 17, FLAME_CHARGE_ESPER_WING
	learnset 20, WING_ATTACK
	learnset 24, ROOST
	learnset 26, ACID ; Air Cutter
	learnset 28, AERIAL_ACE
	learnset 30, CHARM ; Feather Dance
	learnset 32, STEEL_WING_PSYSHIELD_BASH
	learnset 36, FLAMETHROWER
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 40, DOUBLE_EDGE
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 43, TAILWIND ; new move
	learnset 45, BRAVE_BIRD

	evos_attacks Talonflame
	learnset 1, BRAVE_BIRD
	learnset 1, FLARE_BLITZ_WAVE_CRASH
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, QUICK_ATTACK
	learnset 1, PECK
	learnset 1, EMBER
	learnset 11, AGILITY_ROCK_POLISH
	learnset 14, REVERSAL
	learnset 17, FLAME_CHARGE_ESPER_WING
	learnset 20, WING_ATTACK
	learnset 24, ROOST
	learnset 26, ACID ; Air Cutter
	learnset 28, AERIAL_ACE
	learnset 30, CHARM ; Feather Dance
	learnset 32, STEEL_WING_PSYSHIELD_BASH
	learnset 35, ICICLE_CRASH ; Blaze Kick (non-canon)
	learnset 38, FLAMETHROWER
	learnset 41, PETAL_DANCE_AEROBLAST ; Heat Wave
	learnset 42, MINIMIZE ; Defog (new move)
	learnset 43, DOUBLE_EDGE
	learnset 45, VENOSHOCK ; Gravel Storm (new move)
	learnset 47, TAILWIND ; new move
	learnset 49, BRAVE_BIRD
	learnset 55, FLARE_BLITZ_WAVE_CRASH

	evos_attacks Scatterbug
	evo_data EVOLVE_LEVEL, 9, SPEWPA
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 6, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 15, BUG_BITE

	evos_attacks Spewpa
	evo_data EVOLVE_LEVEL, 12, VIVILLON
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 1, PROTECT
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 9, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 11, MYSTIC_FIRE ; Electroweb

	evos_attacks Vivillon
	learnset 1, GUST
	learnset 1, POISONPOWDER_POISON_GAS
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 1, TACKLE_SCRATCH
	learnset 1, SCARY_FACE_STRING_SHOT
	learnset 1, DEFENSE_CURL_WITHDRAW_HARDEN
	learnset 12, GUST
	learnset 13, TAILWIND ; new move
	learnset 15, BUG_BITE
	learnset 16, MYSTIC_FIRE ; Electroweb
	learnset 17, SLEEP_POWDER
	learnset 19, FIRE_SPIN_INFESTATION ; new move
	learnset 20, ACID ; Air Cutter
	learnset 21, LIGHT_SCREEN
	learnset 23, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND ; Silver Wind
	learnset 25, PSYBEAM
	learnset 27, SHOCKWAVE
	learnset 28, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 29, TAUNT ; Powder Dust (new move)
	learnset 30, DAZZLE
	learnset 31, DRAINING_KISS
	learnset 33, HEAL_BELL
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 37, BUG_BUZZ
	learnset 41, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR
	learnset 45, HURRICANE

	evos_attacks Flabebe
	evo_data EVOLVE_LEVEL, 19, FLOETTE
	learnset 1, TACKLE_SCRATCH
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 6, DISARM_VOICE
	learnset 10, RAZOR_LEAF
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, WISH
	learnset 18, CAPTIVATE ; new move
	learnset 20, DRAINING_KISS
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, MEGA_DRAIN
	learnset 26, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 28, HEAL_BELL
	learnset 30, DAZZLE
	learnset 31, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, DRAGON_PULSE_POLLEN_PUFF
	learnset 37, PETAL_DANCE_AEROBLAST
	learnset 41, MOONBLAST
	learnset 45, SOLAR_BEAM

	evos_attacks Floette
	evo_data EVOLVE_ITEM, SHINY_STONE, FLORGES
	evo_data EVOLVE_LOCATION, RUGGED_ROAD, FLOETTE, FLOETTE_ETERNAL_FORM
	evo_data EVOLVE_LOCATION, SNOWTOP_MOUNTAIN, FLOETTE, FLOETTE_ETERNAL_FORM
	evo_data EVOLVE_LOCATION, SINJOH_RUINS, FLOETTE, FLOETTE_ETERNAL_FORM
	evo_data EVOLVE_LOCATION, MYSTRI_STAGE, FLOETTE, FLOETTE_ETERNAL_FORM
	learnset 1, TACKLE_SCRATCH
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, DISARM_VOICE
	learnset 10, RAZOR_LEAF
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, WISH
	learnset 18, CAPTIVATE ; new move
	learnset 20, DRAINING_KISS
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, MEGA_DRAIN
	learnset 27, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 29, HEAL_BELL
	learnset 32, DAZZLE
	learnset 34, DRAGON_PULSE_POLLEN_PUFF
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, PETAL_DANCE_AEROBLAST
	learnset 43, MOONBLAST
	learnset 48, SOLAR_BEAM
	learnset 58, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Florges
	learnset 1, PETAL_DANCE_AEROBLAST
	learnset 1, MOONBLAST
	learnset 1, DISARM_VOICE
	learnset 1, WISH
	learnset 1, DRAINING_KISS
	learnset 1, HEAL_BELL
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, CALM_MIND
	learnset 1, CAPTIVATE ; new move
	learnset 1, WING_ATTACK ; Covet (tutor or egg move)
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 39, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 50, SOLAR_BEAM
	learnset 64, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Skiddo
	evo_data EVOLVE_LEVEL, 32, GOGOAT
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 7, ROCK_THROW_VINE_WHIP
	learnset 9, GROWL
	learnset 12, LEECH_SEED
	learnset 13, RAZOR_LEAF
	learnset 16, HEALINGLIGHT
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, BULLDOZE
	learnset 22, DOUBLE_EDGE
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 26, BULK_UP
	learnset 28, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SEED_BOMB
	learnset 34, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, FRESH_SNACK_RECOVER
	learnset 42, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 45, EARTHQUAKE

	evos_attacks Gogoat
	learnset 1, EARTHQUAKE
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWTH_WORK_UP
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, GROWL
	learnset 12, LEECH_SEED
	learnset 13, RAZOR_LEAF
	learnset 16, HEALINGLIGHT
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, BULLDOZE
	learnset 22, DOUBLE_EDGE
	learnset 26, BULK_UP
	learnset 28, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 30, SEED_BOMB
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, FRESH_SNACK_RECOVER
	learnset 47, LEECH_LIFE_HORN_LEECH_BITTER_BLADE
	learnset 55, EARTHQUAKE
	learnset 64, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Pancham
	evo_data EVOLVE_LEVEL, 32, PANGORO
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, KARATE_CHOP
	learnset 8, GROWTH_WORK_UP
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 16, TAUNT
	learnset 20, SEISMIC_TOSS_NIGHT_SHADE
	learnset 24, SLASH
	learnset 28, BODY_SLAM
	learnset 33, CRUNCH
	learnset 36, BULK_UP
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, CLOSE_COMBAT
	learnset 40, TELEPORT ; Parting Shot
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 48, HEAD_SMASH ; Headlong Rush

	evos_attacks Pangoro
	learnset 1, NIGHT_SLASH
	learnset 1, ICE_SHARD_BULLET_PUNCH
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, KARATE_CHOP
	learnset 1, GROWTH_WORK_UP
	learnset 12, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 16, TAUNT
	learnset 20, SEISMIC_TOSS_NIGHT_SHADE
	learnset 24, SLASH
	learnset 28, BODY_SLAM
	learnset 35, CRUNCH
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, BULK_UP
	learnset 46, KNOCK_OFF
	learnset 46, TELEPORT ; Parting Shot
	learnset 52, CLOSE_COMBAT
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 59, HEAD_SMASH ; Headlong Rush

	evos_attacks Espurr
	evo_data EVOLVE_LEVEL, 25, MEOWSTIC
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 3, FAKE_OUT
	learnset 5, CONFUSION
	learnset 9, DISARM_VOICE
	learnset 11, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 13, LIGHT_SCREEN
	learnset 13, REFLECT
	learnset 17, PSYBEAM
	learnset 18, WING_ATTACK ; Covet
	learnset 21, CHARM
	learnset 25, FEINT_ATTACK
	learnset 28, PSYSHOCK
	learnset 29, SKILL_SWAP
	learnset 31, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 33, PSYCHIC_M
	learnset 37, AMNESIA ; Spell Ward; new move
	learnset 41, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Meowstic ; mostly support moves
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, CONFUSION
	learnset 1, DISARM_VOICE
	learnset 1, LIGHT_SCREEN
	learnset 1, REFLECT
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, FAKE_OUT
	learnset 17, PSYBEAM
	learnset 18, WING_ATTACK ; Covet
	learnset 21, CHARM
	learnset 23, THUNDER_WAVE_GLARE_STUN_SPORE ; TM move
	learnset 25, SAFEGUARD
	learnset 27, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 28, PSYSHOCK
	learnset 29, HEAL_BELL ; tutor move
	learnset 30, AMNESIA ; Spell Ward; new move
	learnset 31, SKILL_SWAP
	learnset 33, DAZZLE
	learnset 35, PSYCHIC_M
	learnset 40, TRICK_ROOM
	learnset 44, WISH ; non-canon; Espurr egg move
	learnset 46, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks MeowsticFemale ; mostly attacks
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, CONFUSION
	learnset 1, DISARM_VOICE
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 1, FAKE_OUT
	learnset 17, PSYBEAM
	learnset 18, WING_ATTACK ; Covet
	learnset 21, SIGNAL_BEAM
	learnset 23, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, SUCKER_PUNCH
	learnset 27, FLATTER
	learnset 28, SHADOW_BALL
	learnset 28, PSYSHOCK
	learnset 30, EXTRASENSORY
	learnset 31, ENERGY_BALL
	learnset 33, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 35, PSYCHIC_M
	learnset 40, NASTY_PLOT ; TM move
	learnset 44, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST
	learnset 46, STRANGE_STEAM ; Freezing Glare (non-canon)
	learnset 48, THUNDERBOLT ; TM move
	learnset 52, AMNESIA ; Spell Ward; new move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Skrelp
	evo_data EVOLVE_LEVEL, 48, DRAGALGE
	learnset 1, TACKLE_SCRATCH
	learnset 1, SMOKESCREEN_FLASH
	learnset 5, WATER_GUN
	learnset 9, FEINT_ATTACK
	learnset 12, GROWL
	learnset 15, ACID
	learnset 19, DRAGON_RAGE
	learnset 21, KARATE_CHOP ; Poison Tail
	learnset 23, WATER_PULSE
	learnset 25, TOXIC_SPIKES
	learnset 28, DOUBLE_TEAM
	learnset 28, BUG_BITE ; Flip Turn (TM move)
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, POISON_JAB
	learnset 35, AQUA_TAIL
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 38, SLUDGE_BOMB
	learnset 42, HYDRO_PUMP_ARMOR_CANNON
	learnset 49, DRAGON_PULSE_POLLEN_PUFF

	evos_attacks Dragalge
	learnset 1, DRAGON_PULSE_POLLEN_PUFF
	learnset 1, TACKLE_SCRATCH
	learnset 1, SMOKESCREEN_FLASH
	learnset 1, WATER_GUN
	learnset 1, FEINT_ATTACK
	learnset 12, GROWL
	learnset 15, ACID
	learnset 19, DRAGON_RAGE
	learnset 21, KARATE_CHOP ; Poison Tail
	learnset 23, WATER_PULSE
	learnset 25, TOXIC_SPIKES
	learnset 28, DOUBLE_TEAM
	learnset 32, POISON_JAB
	learnset 32, BUG_BITE ; Flip Turn (TM move)
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, AQUA_TAIL
	learnset 36, EXTRASENSORY ; Steel Eater
	learnset 38, SLUDGE_BOMB
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, HYDRO_PUMP_ARMOR_CANNON
	learnset 53, DRAGON_PULSE_POLLEN_PUFF
	learnset 59, OVERHEAT_LEAF_DRACO

	evos_attacks Tyrunt
	evo_data EVOLVE_LEVEL, 39, TYRANTRUM
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 6, ROAR_SPELLBIND
	learnset 10, STOMP_DIRE_CLAW
	learnset 12, BITE
	learnset 15, ROCK_THROW_VINE_WHIP
	learnset 17, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 20, DRAGONBREATH
	learnset 23, FIRE_PUNCH_FIRE_FANG
	learnset 23, THUNDERPUNCH_THUNDER_FANG
	learnset 23, ICE_PUNCH_ICE_FANG
	learnset 26, CRUNCH
	learnset 30, DRAGON_CLAW
	learnset 34, ROCK_SLIDE
	learnset 36, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 37, THRASH
	learnset 40, DRAGON_DANCE
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 44, STONE_EDGE
	learnset 48, EXTREMESPEED ; Superpower

	evos_attacks Tyrantrum
	learnset 1, HEAD_SMASH
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 1, ROAR_SPELLBIND
	learnset 1, STOMP_DIRE_CLAW
	learnset 12, BITE
	learnset 15, ROCK_THROW_VINE_WHIP
	learnset 17, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 20, DRAGONBREATH
	learnset 23, FIRE_PUNCH_FIRE_FANG
	learnset 23, THUNDERPUNCH_THUNDER_FANG
	learnset 23, ICE_PUNCH_ICE_FANG
	learnset 26, CRUNCH
	learnset 30, DRAGON_CLAW
	learnset 34, ROCK_SLIDE
	learnset 37, THRASH
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, DRAGON_DANCE
	learnset 45, PSYCHO_CUT ; Psychic Fangs
	learnset 47, STONE_EDGE
	learnset 50, EXTREMESPEED ; Superpower
	learnset 53, OUTRAGE
	learnset 58, HEAD_SMASH

	evos_attacks Amaura
	evo_data EVOLVE_LEVEL, 39, AURORUS
	learnset 1, GROWL
	learnset 1, EMBER ; Powder Snow
	learnset 5, ROCK_THROW_VINE_WHIP
	learnset 8, ICY_WIND
	learnset 10, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 13, AURORA_BEAM
	learnset 15, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 20, ICE_SHARD_BULLET_PUNCH
	learnset 26, CALM_MIND
	learnset 28, FLAMETHROWER ; Freeze-Dry
	learnset 30, AVALANCHE
	learnset 33, LIGHT_SCREEN
	learnset 33, REFLECT
	learnset 36, VENOSHOCK ; Gravel Storm (new move)
	learnset 38, HAIL
	learnset 40, FORESIGHT ; Aurora Veil; new move
	learnset 41, ICE_BEAM
	learnset 44, POWER_GEM
	learnset 47, BLIZZARD
	learnset 50, HYPER_BEAM

	evos_attacks Aurorus
	learnset 1, BLIZZARD
	learnset 1, GROWL
	learnset 1, EMBER ; Powder Snow
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 8, ICY_WIND
	learnset 13, AURORA_BEAM
	learnset 15, ANCIENTPOWER_SILVER_WIND_OMINOUS_WIND
	learnset 20, ICE_SHARD_BULLET_PUNCH
	learnset 26, CALM_MIND
	learnset 28, FLAMETHROWER ; Freeze-Dry
	learnset 30, AVALANCHE
	learnset 33, LIGHT_SCREEN
	learnset 33, REFLECT
	learnset 35, DAZZLE
	learnset 36, VENOSHOCK ; Gravel Storm (new move)
	learnset 38, HAIL
	learnset 40, FORESIGHT ; Aurora Veil; new move
	learnset 41, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 43, ICE_BEAM
	learnset 46, POWER_GEM
	learnset 50, BLIZZARD
	learnset 56, HYPER_BEAM

	evos_attacks Tinkatink
	evo_data EVOLVE_LEVEL, 24, TINKATUFF
	learnset 1, GROWL
	learnset 1, DISARM_VOICE
	learnset 5, METAL_CLAW
	learnset 8, THIEF
	learnset 11, FEINT_ATTACK
	learnset 11, WING_ATTACK ; Covet
	learnset 13, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, DRAINING_KISS
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 23, ROCK_SMASH
	learnset 27, BODY_SLAM
	learnset 31, SWAGGER
	learnset 33, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 35, IRON_HEAD_HYPER_FANG
	learnset 39, PLAY_ROUGH
	learnset 43, KNOCK_OFF

	evos_attacks Tinkatuff
	evo_data EVOLVE_LEVEL, 38, TINKATON
	learnset 1, GROWL
	learnset 1, DISARM_VOICE
	learnset 5, METAL_CLAW
	learnset 8, THIEF
	learnset 11, FEINT_ATTACK
	learnset 11, WING_ATTACK ; Covet
	learnset 13, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, DRAINING_KISS
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 23, ROCK_SMASH
	learnset 28, BODY_SLAM
	learnset 32, SWAGGER
	learnset 34, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 36, IRON_HEAD_HYPER_FANG
	learnset 41, PLAY_ROUGH
	learnset 46, KNOCK_OFF

	evos_attacks Tinkaton
	learnset 1, GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	learnset 1, GROWL
	learnset 1, DISARM_VOICE
	learnset 5, METAL_CLAW
	learnset 8, THIEF
	learnset 11, FEINT_ATTACK
	learnset 11, WING_ATTACK ; Covet
	learnset 13, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 15, DRAINING_KISS
	learnset 19, SUPERSONIC_CONFUSE_RAY_SWEET_KISS
	learnset 23, ROCK_SMASH
	learnset 28, BODY_SLAM
	learnset 32, SWAGGER
	learnset 34, MYSTIC_FIRE ; Spirit Break (non-canon)
	learnset 36, IRON_HEAD_HYPER_FANG
	learnset 40, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower
	learnset 43, PLAY_ROUGH
	learnset 49, KNOCK_OFF
	learnset 56, GIGA_IMPACT

	evos_attacks Rockruff
	evo_data EVOLVE_LEVEL, 25, LYCANROC
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 6, ICE_SHARD_BULLET_PUNCH
	learnset 8, DOUBLE_TEAM
	learnset 12, ROCK_THROW_VINE_WHIP
	learnset 16, HONE_CLAWS
	learnset 20, BITE
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ROCK_BLAST
	learnset 28, ROAR_SPELLBIND
	learnset 32, ROCK_SLIDE
	learnset 36, CRUNCH
	learnset 38, PSYCHO_CUT ; Psychic Fangs
	learnset 40, SCARY_FACE_STRING_SHOT
	learnset 44, AGILITY_ROCK_POLISH
	learnset 48, STONE_EDGE

	evos_attacks Lycanroc
	learnset 1, QUICK_ATTACK
	learnset 1, ROCK_SMASH
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 6, ICE_SHARD_BULLET_PUNCH
	learnset 8, DOUBLE_TEAM
	learnset 12, ROCK_THROW_VINE_WHIP
	learnset 16, HONE_CLAWS
	learnset 20, BITE
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ROCK_BLAST
	learnset 28, DOUBLE_KICK
	learnset 31, ROAR_SPELLBIND
	learnset 34, ROCK_SLIDE
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, LOW_KICK
	learnset 40, CRUNCH
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 43, REVERSAL
	learnset 46, AGILITY_ROCK_POLISH
	learnset 50, STONE_EDGE
	learnset 53, HI_JUMP_KICK
	learnset 56, CLOSE_COMBAT
	learnset 60, SWORDS_DANCE

	evos_attacks Dewpider
	evo_data EVOLVE_LEVEL, 22, ARAQUANID
	learnset 1, WATER_GUN ; Bubble
	learnset 5, FIRE_SPIN_INFESTATION ; Infestation
	learnset 8, MEAN_LOOK_SPIDER_WEB ; Spider Web
	learnset 11, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 13, BUG_BITE
	learnset 16, BUBBLE_BEAM
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, BITE
	learnset 24, WATER_PULSE ; Aqua Ring
	learnset 27, POISON_FANG
	learnset 29, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Leech Life
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 32, CRUNCH
	learnset 34, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 37, X_SCISSOR ; Lunge
	learnset 40, MIRROR_COAT
	learnset 45, AQUA_TAIL ; Liquidation
	learnset 48, STICKY_WEB ; Entrainment

	evos_attacks Araquanid
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense (TR46)
	learnset 1, PROTECT ; Wide Guard
	learnset 1, WATER_GUN ; Bubble
	learnset 5, FIRE_SPIN_INFESTATION ; Infestation
	learnset 8, MEAN_LOOK_SPIDER_WEB ; Spider Web
	learnset 11, SHADOW_SNEAK_MACH_PUNCH ; Shadow Sneak
	learnset 13, BUG_BITE
	learnset 16, BUBBLE_BEAM
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, BITE
	learnset 26, WATER_PULSE ; Aqua Ring
	learnset 29, POISON_FANG
	learnset 33, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; Leech Life
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, CRUNCH
	learnset 41, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; Aqua Cutter
	learnset 45, X_SCISSOR ; Lunge
	learnset 50, MIRROR_COAT
	learnset 57, AQUA_TAIL ; Liquidation
	learnset 62, STICKY_WEB ; Entrainment

	evos_attacks Fomantis
	evo_data EVOLVE_LEVEL, 34, LURANTIS
	learnset 1, ABSORB ; Leafage → Absorb
	learnset 5, BUG_BITE ; Fury Cutter → similar move
	learnset 10, RAZOR_LEAF
	learnset 14, GROWTH_WORK_UP
	learnset 17, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 19, LEECH_SEED ; Ingrain → Leech Seed
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, HEALINGLIGHT ; Synthesis
	learnset 32, SLASH
	learnset 33, MINIMIZE ; Defog (new move)
	learnset 37, CHARM ; Sweet Scent → Charm
	learnset 41, SOLAR_BEAM
	learnset 46, SUNNY_DAY

	evos_attacks Lurantis
	learnset 1, CROSS_CHOP ; evolution move (non-canon)
	learnset 1, NIGHT_SLASH
	learnset 1, X_SCISSOR
	learnset 1, ABSORB ; Leafage → Absorb
	learnset 5, BUG_BITE ; Fury Cutter → similar move
	learnset 10, RAZOR_LEAF
	learnset 14, GROWTH_WORK_UP
	learnset 17, SING_HYPNOSIS_SPORE ; GrassWhistle
	learnset 19, LEECH_SEED ; Ingrain → Leech Seed
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 28, HEALINGLIGHT ; Synthesis
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, SLASH
	learnset 35, SPARK ; Cross Poison
	learnset 36, SUNNY_DAY
	learnset 37, MINIMIZE ; Defog (new move)
	learnset 40, CHARM ; Sweet Scent → Charm
	learnset 45, CLOSE_COMBAT
	learnset 48, EXTREMESPEED ; Superpower
	learnset 50, SUPER_FANG ; Solar Blade
	learnset 55, OVERHEAT_LEAF_DRACO ; Leaf Storm (egg move)

	evos_attacks Poochyena
	evo_data EVOLVE_LEVEL, 18, MIGHTYENA
	learnset 1, TACKLE_SCRATCH
	learnset 4, GROWTH_WORK_UP
	learnset 7, MUD_SLAP_TWIN_BEAM
	learnset 10, BITE
	learnset 13, FORESIGHT
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE ; Glare
	learnset 16, ROAR_SPELLBIND
	learnset 19, SWAGGER
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, FEINT_ATTACK
	learnset 25, SCARY_FACE_STRING_SHOT
	learnset 28, TAUNT
	learnset 31, PURSUIT
	learnset 34, DOUBLE_EDGE
	learnset 37, SUCKER_PUNCH
	learnset 40, CRUNCH
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 44, PLAY_ROUGH

	evos_attacks Mightyena
	learnset 1, SNARL
	learnset 1, TACKLE_SCRATCH
	learnset 4, GROWTH_WORK_UP
	learnset 7, MUD_SLAP_TWIN_BEAM
	learnset 10, BITE
	learnset 13, FORESIGHT
	learnset 14, THUNDER_WAVE_GLARE_STUN_SPORE ; Glare
	learnset 16, ROAR_SPELLBIND
	learnset 20, SWAGGER
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, POISON_FANG
	learnset 24, FEINT_ATTACK
	learnset 25, FIRE_PUNCH_FIRE_FANG
	learnset 25, ICE_PUNCH_ICE_FANG
	learnset 25, THUNDERPUNCH_THUNDER_FANG
	learnset 28, SCARY_FACE_STRING_SHOT
	learnset 30, NIGHT_SLASH
	learnset 32, TAUNT
	learnset 34, IRON_HEAD_HYPER_FANG ; Hyper Fang
	learnset 36, PURSUIT
	learnset 38, ZEN_HEADBUTT
	learnset 40, CRUNCH
	learnset 42, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 44, SUCKER_PUNCH
	learnset 46, PSYCHO_CUT ; Psychic Fangs
	learnset 48, DOUBLE_EDGE
	learnset 53, PLAY_ROUGH

	evos_attacks Zangoose
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 5, QUICK_ATTACK
	learnset 8, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK
	learnset 12, METAL_CLAW
	learnset 15, HONE_CLAWS
	learnset 19, SLASH
	learnset 22, COUNTER
	learnset 26, NIGHT_SLASH
	learnset 29, FOCUS_ENERGY
	learnset 31, STOMP_DIRE_CLAW
	learnset 33, TAUNT
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, PROTECT
	learnset 38, CEASELESS_EDGE_STONE_AXE
	learnset 40, X_SCISSOR
	learnset 43, DOUBLE_EDGE
	learnset 47, SWORDS_DANCE
	learnset 50, CLOSE_COMBAT

	evos_attacks Seviper
	learnset 1, WRAP
	learnset 1, SWAGGER
	learnset 1, FELL_STINGER
	learnset 4, BITE
	learnset 7, LICK
	learnset 10, POISON_STING
	learnset 11, KARATE_CHOP ; Poison Tail
	learnset 13, SCREECH
	learnset 16, VENOSHOCK
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, POISON_FANG
	learnset 25, NIGHT_SLASH
	learnset 26, FIRE_PUNCH_FIRE_FANG
	learnset 26, ICE_PUNCH_ICE_FANG
	learnset 26, THUNDERPUNCH_THUNDER_FANG
	learnset 28, HAZE
	learnset 29, SUPER_FANG
	learnset 31, POISON_JAB
	learnset 34, CRUNCH
	learnset 36, DRILL_RUN
	learnset 38, SUCKER_PUNCH
	learnset 40, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 42, GUNK_SHOT
	learnset 44, PSYCHO_CUT ; Psychic Fangs
	learnset 46, BULK_UP ; Coil

	evos_attacks Stufful
	evo_data EVOLVE_LEVEL, 27, BEWEAR
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN ; Bide → Defense Curl
	learnset 10, GROWL ; Baby-Doll Eyes → similar move
	learnset 14, BITE ; Brutal Swing → similar move
	learnset 19, REVERSAL ; Flail → similar move
	learnset 23, PURSUIT ; Payback → similar move
	learnset 24, SHADOW_SNEAK_MACH_PUNCH ; Mach Punch (non-canon)
	learnset 28, BODY_SLAM ; Take Down → similar move
	learnset 32, CROSS_CHOP ; Hammer Arm → similar move
	learnset 35, CRUNCH ; non-canon
	learnset 37, THRASH
	learnset 39, PLAY_ROUGH ; non-canon
	learnset 41, PAIN_SPLIT
	learnset 46, DOUBLE_EDGE
	learnset 50, CLOSE_COMBAT
	learnset 54, EXTREMESPEED ; Superpower

	evos_attacks Bewear
	learnset 1, SHADOW_SNEAK_MACH_PUNCH ; evolution move, Mach Punch (non-canon)
	learnset 1, WRAP ; Bind → Wrap
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 5, DEFENSE_CURL_WITHDRAW_HARDEN ; Bide → Defense Curl
	learnset 10, GROWL ; Baby-Doll Eyes → similar move
	learnset 14, BITE ; Brutal Swing → similar move
	learnset 19, REVERSAL ; Flail → similar move
	learnset 23, PURSUIT ; Payback → similar move
	learnset 30, BODY_SLAM ; Take Down → similar move
	learnset 36, CROSS_CHOP ; Hammer Arm → similar move
	learnset 40, CRUNCH ; non-canon
	learnset 40, FOUL_PLAY ; Body Press (TM move)
	learnset 43, THRASH
	learnset 46, PLAY_ROUGH ; non-canon
	learnset 49, PAIN_SPLIT
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, DOUBLE_EDGE
	learnset 62, CLOSE_COMBAT
	learnset 66, EXTREMESPEED ; Superpower

	evos_attacks Smoliv
	evo_data EVOLVE_LEVEL, 25, DOLLIV
	learnset 1, TACKLE_SCRATCH ; Tackle
	learnset 1, CHARM ; Sweet Scent → Charm
	learnset 5, ABSORB
	learnset 7, GROWTH_WORK_UP ; Growth
	learnset 10, RAZOR_LEAF
	learnset 13, ENCORE ; Helping Hand → Encore
	learnset 16, REVERSAL ; Flail → similar move
	learnset 18, CAPTIVATE ; new move
	learnset 20, MEGA_DRAIN
	learnset 23, HEALINGLIGHT ; Grassy Terrain → Synthesis
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 27, SEED_BOMB
	learnset 30, ENERGY_BALL
	learnset 30, TRICK ; Strength Sap (egg move)
	learnset 34, LEECH_SEED
	learnset 38, TRI_ATTACK ; Terrain Pulse → Tri Attack
	learnset 50, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Dolliv
	evo_data EVOLVE_LEVEL, 35, ARBOLIVA
	learnset 1, TACKLE_SCRATCH ; Tackle
	learnset 1, CHARM ; Sweet Scent → Charm
	learnset 5, ABSORB
	learnset 7, GROWTH_WORK_UP ; Growth
	learnset 10, RAZOR_LEAF
	learnset 13, ENCORE ; Helping Hand → Encore
	learnset 16, REVERSAL ; Flail → similar move
	learnset 18, CAPTIVATE ; new move
	learnset 20, MEGA_DRAIN
	learnset 23, HEALINGLIGHT ; Grassy Terrain → Synthesis
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 29, SEED_BOMB
	learnset 34, ENERGY_BALL
	learnset 34, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 37, LEECH_SEED
	learnset 41, EARTH_POWER
	learnset 42, TRI_ATTACK ; Terrain Pulse → Tri Attack
	learnset 55, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Arboliva
	learnset 1, HYPER_VOICE ; evolution move
	learnset 1, MIRROR_COAT
	learnset 1, SAFEGUARD
	learnset 1, TACKLE_SCRATCH ; Tackle
	learnset 1, CHARM ; Sweet Scent → Charm
	learnset 5, ABSORB
	learnset 7, GROWTH_WORK_UP ; Growth
	learnset 10, RAZOR_LEAF
	learnset 13, ENCORE ; Helping Hand → Encore
	learnset 16, REVERSAL ; Flail → similar move
	learnset 18, CAPTIVATE ; new move
	learnset 20, MEGA_DRAIN
	learnset 23, HEALINGLIGHT ; Grassy Terrain → Synthesis
	learnset 25, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 29, SEED_BOMB
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 34, ENERGY_BALL
	learnset 38, TRICK ; Strength Sap (egg or TM move of its line)
	learnset 39, LEECH_SEED
	learnset 41, EARTH_POWER
	learnset 46, TRI_ATTACK ; Terrain Pulse → Tri Attack
	learnset 48, DAZZLINGLEAM
	learnset 52, PETAL_DANCE_AEROBLAST ; Petal Blizzard → Petal Dance
	learnset 58, OVERHEAT_LEAF_DRACO ; Leaf Storm
	learnset 64, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Hatenna
	evo_data EVOLVE_LEVEL, 32, HATTREM
	learnset 1, CONFUSION
	learnset 1, GROWL ; Play Nice → similar move
	learnset 5, CHARM ; Life Dew → TM move
	learnset 10, DISARM_VOICE
	learnset 13, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 15, HEAL_BELL ; Aromatherapy
	learnset 18, DRAINING_KISS ; TM move
	learnset 20, PSYBEAM
	learnset 23, CAPTIVATE ; new move
	learnset 25, WISH ; Heal Pulse → similar move
	learnset 28, HEALINGLIGHT ; Moonlight
	learnset 30, DAZZLINGLEAM
	learnset 33, SING_HYPNOSIS_SPORE ; Hypnosis
	learnset 34, MYSTIC_FIRE ; TM move
	learnset 35, CALM_MIND
	learnset 36, HEX ; new move
	learnset 37, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 38, PSYSHOCK ; TM move
	learnset 40, PSYCHIC_M
	learnset 42, ENERGY_BALL ; new move
	learnset 43, AMNESIA ; Spell Ward; new move
	learnset 45, MOONBLAST ; Healing Wish → new move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Hattrem
	evo_data EVOLVE_LEVEL, 42, HATTERENE
	learnset 1, FEINT_ATTACK ; evolution move; Brutal Swing → similar move
	learnset 1, CONFUSION
	learnset 1, GROWL ; Play Nice → similar move
	learnset 5, CHARM ; Life Dew → TM move
	learnset 10, DISARM_VOICE
	learnset 13, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 15, HEAL_BELL ; Aromatherapy
	learnset 18, DRAINING_KISS ; TM move
	learnset 20, PSYBEAM
	learnset 23, CAPTIVATE ; new move
	learnset 25, WISH ; Heal Pulse → similar move
	learnset 28, HEALINGLIGHT ; Moonlight
	learnset 30, DAZZLINGLEAM
	learnset 33, SING_HYPNOSIS_SPORE ; Hypnosis
	learnset 34, MYSTIC_FIRE ; TM move
	learnset 36, HEX ; new move
	learnset 37, CALM_MIND
	learnset 39, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 41, PSYSHOCK ; TM move
	learnset 44, PSYCHIC_M
	learnset 47, ENERGY_BALL ; new move
	learnset 49, AMNESIA ; Spell Ward; new move
	learnset 51, MOONBLAST ; Healing Wish → new move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Hatterene
	learnset 1, PSYCHO_CUT ; evolution move
	learnset 1, FEINT_ATTACK ; Brutal Swing → similar move
	learnset 1, CONFUSION
	learnset 1, GROWL ; Play Nice → similar move
	learnset 5, CHARM ; Life Dew → TM move
	learnset 10, DISARM_VOICE
	learnset 13, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 18, DRAINING_KISS ; TM move
	learnset 20, PSYBEAM
	learnset 23, CAPTIVATE ; new move
	learnset 25, WISH ; Heal Pulse → similar move
	learnset 28, HEALINGLIGHT ; Moonlight
	learnset 30, DAZZLINGLEAM
	learnset 33, SING_HYPNOSIS_SPORE ; Hypnosis
	learnset 34, MYSTIC_FIRE ; TM move
	learnset 36, HEX ; new move
	learnset 37, CALM_MIND
	learnset 39, ROAR_SPELLBIND ; new move (Spellbind)
	learnset 41, PSYSHOCK ; TM move
	learnset 46, PSYCHIC_M
	learnset 48, HEAL_BELL ; Magus Robe; new move
	learnset 50, ENERGY_BALL ; new move
	learnset 52, AMNESIA ; Spell Ward; new move
	learnset 55, MOONBLAST ; Healing Wish → new move
	learnset 60, POWER_WHIP_WOOD_HAMMER ; Power Whip (TR move)
	learnset 64, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Magic Powder → TM move
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Toxel
	evo_data EVOLVE_LEVEL, 30, TOXTRICITY ; Amped or Low Key, by nature
	learnset 1, ACID
	learnset 1, LEER ; evolution's move
	learnset 4, THUNDERSHOCK ; Nuzzle → similar move
	learnset 8, THUNDER_WAVE_GLARE_STUN_SPORE ; Nuzzle → similar move
	learnset 10, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Supersonic; new move
	learnset 12, REVERSAL ; Flail → similar move
	learnset 14, CAPTIVATE ; Eerie Impulse; evolution's move
	learnset 16, CHARM ; Tearful Look → TM move
	learnset 18, GROWL ; Noble Roar; evolution's move
	learnset 20, SPARK ; new move
	learnset 24, ENCORE ; TM move
	learnset 28, SING_HYPNOSIS_SPORE ; Sing; new move
	learnset 34, HEX ; new move
	learnset 38, TELEPORT ; Parting Shot; new move
	learnset 42, SLUDGE_BOMB ; new move
	learnset 48, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear; new move
	learnset 54, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst; new move
	learnset 60, GUNK_SHOT ; new move

	evos_attacks Toxtricity
	learnset 1, SPARK ; evolution move
	learnset 1, ACID
	learnset 1, GROWL ; Noble Roar
	learnset 1, LEER
	learnset 1, CAPTIVATE ; Eerie Impulse
	learnset 4, THUNDERSHOCK
	learnset 8, SHOCKWAVE
	learnset 10, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Supersonic; new move
	learnset 12, SCARY_FACE_STRING_SHOT
	learnset 16, TAUNT
	learnset 18, SING_HYPNOSIS_SPORE ; Sing; new move
	learnset 20, VENOSHOCK
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, SCREECH
	learnset 26, ENCORE ; TM move
	learnset 28, SWAGGER
	learnset 30, TELEPORT ; Parting Shot; new move
	learnset 32, TOXIC
	learnset 34, HEX ; TR move
	learnset 36, VOLT_SWITCH ; Discharge → TM move
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, POISON_JAB
	learnset 42, SLUDGE_BOMB ; TM move
	learnset 44, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Overdrive
	learnset 48, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 52, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear
	learnset 56, ZAP_CANNON_LIGHT_OF_RUIN ; Zap Cannon
	learnset 60, GUNK_SHOT ; TM move

	evos_attacks Treecko
	evo_data EVOLVE_LEVEL, 16, GROVYLE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, LEER
	learnset 5, ABSORB
	learnset 9, QUICK_ATTACK
	learnset 13, MEGA_DRAIN
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 17, PURSUIT
	learnset 21, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, AGILITY_ROCK_POLISH
	learnset 29, SLASH
	learnset 33, ENERGY_BALL
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, SCREECH
	learnset 41, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade

	evos_attacks Grovyle
	evo_data EVOLVE_LEVEL, 36, SCEPTILE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, LEER
	learnset 5, ABSORB
	learnset 9, QUICK_ATTACK
	learnset 13, MEGA_DRAIN
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 18, PURSUIT
	learnset 23, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, AGILITY_ROCK_POLISH
	learnset 33, SLASH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 43, X_SCISSOR
	learnset 48, ENERGY_BALL
	learnset 58, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Sceptile
	learnset 1, DRAGON_CLAW
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, LEER
	learnset 5, ABSORB
	learnset 9, QUICK_ATTACK
	learnset 13, MEGA_DRAIN
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 18, PURSUIT
	learnset 23, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 28, AGILITY_ROCK_POLISH
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 33, SLASH
	learnset 35, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 42, SPARK ; Cross Poison
	learnset 44, DRAGON_PULSE_POLLEN_PUFF
	learnset 49, X_SCISSOR
	learnset 54, OVERHEAT_LEAF_DRACO ; Leaf Storm
	learnset 64, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Mudkip
	evo_data EVOLVE_LEVEL, 16, MARSHTOMP
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, WATER_GUN
	learnset 9, MUD_SLAP_TWIN_BEAM
	learnset 12, FORESIGHT
	learnset 17, ROCK_THROW_VINE_WHIP
	learnset 21, WATER_PULSE
	learnset 25, PROTECT
	learnset 28, WHIRLPOOL
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 33, DOUBLE_EDGE
	learnset 37, HYDRO_PUMP_ARMOR_CANNON
	learnset 41, REVERSAL
	learnset 44, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Marshtomp
	evo_data EVOLVE_LEVEL, 36, SWAMPERT
	learnset 1, BULLDOZE
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, WATER_GUN
	learnset 9, MUD_SLAP_TWIN_BEAM
	learnset 12, FORESIGHT
	learnset 18, ROCK_THROW_VINE_WHIP
	learnset 22, WATER_PULSE
	learnset 26, PROTECT
	learnset 30, WHIRLPOOL
	learnset 34, DOUBLE_EDGE
	learnset 35, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 38, EARTHQUAKE
	learnset 43, HYDRO_PUMP_ARMOR_CANNON
	learnset 48, REVERSAL
	learnset 49, CEASELESS_EDGE_STONE_AXE ; Focus Punch

	evos_attacks Swampert
	learnset 1, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 1, BULLDOZE
	learnset 1, TACKLE_SCRATCH
	learnset 1, GROWL
	learnset 4, WATER_GUN
	learnset 9, MUD_SLAP_TWIN_BEAM
	learnset 12, FORESIGHT
	learnset 18, ROCK_THROW_VINE_WHIP
	learnset 22, WATER_PULSE
	learnset 26, PROTECT
	learnset 30, WHIRLPOOL
	learnset 34, DOUBLE_EDGE
	learnset 36, BUG_BITE ; Flip Turn (TM move)
	learnset 39, EARTHQUAKE
	learnset 40, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 45, HYDRO_PUMP_ARMOR_CANNON
	learnset 51, REVERSAL
	learnset 52, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 56, EXTREMESPEED ; Superpower

	evos_attacks Pawmi
	evo_data EVOLVE_LEVEL, 18, PAWMO
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, GROWL
	learnset 3, THUNDERSHOCK
	learnset 6, QUICK_ATTACK
	learnset 12, THUNDER_WAVE_GLARE_STUN_SPORE ; Nuzzle → Thunder Wave
	learnset 15, DIG_PHANTOM_FORCE_DIVE ; Dig
	learnset 17, MYSTIC_FIRE ; Electroweb
	learnset 19, BITE
	learnset 23, SPARK
	learnset 27, THUNDERPUNCH_THUNDER_FANG ; Thunder Fang (TM move) → ThunderPunch
	learnset 28, SHOCKWAVE
	learnset 31, ENCORE ; Entrainment → Encore
	learnset 35, BODY_SLAM ; Slam → similar move
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, THUNDERBOLT ; Discharge → similar move
	learnset 40, AGILITY_ROCK_POLISH ; Agility
	learnset 44, WILD_CHARGE
	learnset 48, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)

	evos_attacks Pawmo
	evo_data EVOLVE_HAPPINESS, TR_ANYTIME, PAWMOT ; walk 1000 steps → friendship
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; evolution move (Arm Thrust → Comet Punch)
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, GROWL
	learnset 3, THUNDERSHOCK
	learnset 6, QUICK_ATTACK
	learnset 12, THUNDER_WAVE_GLARE_STUN_SPORE ; Nuzzle → Thunder Wave
	learnset 15, DIG_PHANTOM_FORCE_DIVE ; Dig
	learnset 19, BITE
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, SPARK
	learnset 25, SHADOW_SNEAK_MACH_PUNCH ; Mach Punch (egg move)
	learnset 27, THUNDERPUNCH_THUNDER_FANG ; ThunderPunch (TM move)
	learnset 28, SHOCKWAVE
	learnset 29, TELEPORT ; Coaching (TM move)
	learnset 32, BODY_SLAM ; Slam → similar move
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 38, ENCORE ; Entrainment → Encore
	learnset 42, THUNDERBOLT ; Discharge → similar move
	learnset 46, AGILITY_ROCK_POLISH ; Agility
	learnset 52, WILD_CHARGE
	learnset 54, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)
	learnset 57, CEASELESS_EDGE_STONE_AXE ; Focus Punch (TM move)

	evos_attacks Pawmot
	learnset 1, DRAIN_PUNCH ; evolution move (Revival Blessing → Drain Punch)
	learnset 1, WILD_CHARGE
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, GROWL
	learnset 3, THUNDERSHOCK
	learnset 6, QUICK_ATTACK
	learnset 12, THUNDER_WAVE_GLARE_STUN_SPORE ; Nuzzle → Thunder Wave
	learnset 15, DIG_PHANTOM_FORCE_DIVE ; Dig
	learnset 19, BITE
	learnset 21, MYSTIC_FIRE ; Electroweb
	learnset 23, SPARK
	learnset 25, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Arm Thrust → Comet Punch
	learnset 27, SHADOW_SNEAK_MACH_PUNCH ; Mach Punch (egg move)
	learnset 28, SHOCKWAVE
	learnset 29, THUNDERPUNCH_THUNDER_FANG ; ThunderPunch (TM move)
	learnset 31, TELEPORT ; Coaching (TM move)
	learnset 33, BODY_SLAM ; Slam → similar move
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 39, ENCORE ; Entrainment → Encore
	learnset 44, CLOSE_COMBAT
	learnset 49, THUNDERBOLT ; Discharge → similar move
	learnset 51, HI_JUMP_KICK ; Supercell Slam (TM move)
	learnset 54, AGILITY_ROCK_POLISH ; Agility
	learnset 57, CEASELESS_EDGE_STONE_AXE ; Focus Punch (TM move)
	learnset 60, THUNDER ; Double Shock → Thunder
	learnset 62, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Plasma Fists (non-canon)

	evos_attacks Sprigatito
	evo_data EVOLVE_LEVEL, 16, FLORAGATO
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, ABSORB ; Leafage → similar move
	learnset 7, BITE
	learnset 10, HONE_CLAWS
	learnset 13, RAZOR_LEAF ; Magical Leaf → similar move
	learnset 15, QUICK_ATTACK
	learnset 17, SEED_BOMB
	learnset 19, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 21, U_TURN
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, LEECH_SEED ; Worry Seed → egg move
	learnset 28, SLASH
	learnset 32, ENERGY_BALL
	learnset 36, PLAY_ROUGH
	learnset 40, FEINT_ATTACK ; Flower Trick (non-canon)

	evos_attacks Floragato
	evo_data EVOLVE_LEVEL, 36, MEOWSCARADA
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, ABSORB ; Leafage → similar move
	learnset 7, BITE
	learnset 10, HONE_CLAWS
	learnset 13, RAZOR_LEAF ; Magical Leaf → similar move
	learnset 15, QUICK_ATTACK
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, SEED_BOMB
	learnset 24, U_TURN
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, LEECH_SEED ; Worry Seed → egg move
	learnset 30, FLATTER
	learnset 33, SLASH
	learnset 38, ENERGY_BALL
	learnset 42, PLAY_ROUGH
	learnset 46, OVERHEAT_LEAF_DRACO ; Leaf Storm
	learnset 50, FEINT_ATTACK ; Flower Trick (non-canon)

	evos_attacks Meowscarada
	learnset 1, FEINT_ATTACK ; evolution move (Flower Trick)
	learnset 1, TRICK
	learnset 1, DOUBLE_TEAM
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, LEER ; Tail Whip → similar move
	learnset 1, ABSORB ; Leafage → similar move
	learnset 7, BITE
	learnset 10, HONE_CLAWS
	learnset 13, RAZOR_LEAF ; Magical Leaf → similar move
	learnset 15, QUICK_ATTACK
	learnset 18, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 20, SEED_BOMB
	learnset 24, U_TURN
	learnset 29, LEECH_SEED ; Worry Seed → egg move
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, FLATTER
	learnset 33, SLASH
	learnset 38, NIGHT_SLASH
	learnset 39, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 42, ENERGY_BALL
	learnset 47, PLAY_ROUGH
	learnset 52, KNOCK_OFF
	learnset 58, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade (for Grassy Terrain)
	learnset 64, OVERHEAT_LEAF_DRACO ; Leaf Storm

	evos_attacks Grookey
	evo_data EVOLVE_LEVEL, 16, THWACKEY
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, GROWL
	learnset 6, PECK ; Branch Poke
	learnset 8, TAUNT
	learnset 12, RAZOR_LEAF
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 17, SCREECH
	learnset 20, KNOCK_OFF
	learnset 24, BODY_SLAM ; Slam → similar move
	learnset 25, MAGNITUDE ; Bullet Seed (TM move)
	learnset 28, HYPER_VOICE ; Uproar → similar move
	learnset 32, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 36, REVERSAL ; Endeavor → new move
	learnset 50, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Thwackey
	evo_data EVOLVE_LEVEL, 35, RILLABOOM
	learnset 1, DOUBLE_KICK ; evolution move (Double Hit → similar move)
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, GROWL
	learnset 1, PECK ; Branch Poke
	learnset 1, TAUNT
	learnset 12, RAZOR_LEAF
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 19, SCREECH
	learnset 24, KNOCK_OFF
	learnset 27, MAGNITUDE ; Bullet Seed (TM move)
	learnset 30, BODY_SLAM ; Slam → similar move
	learnset 36, HYPER_VOICE ; Uproar → similar move
	learnset 42, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 48, REVERSAL ; Endeavor → new move
	learnset 58, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Rillaboom
	learnset 1, LEECH_LIFE_HORN_LEECH_BITTER_BLADE ; evolution move (Drum Beating)
	learnset 1, GROWL ; Noble Roar
	learnset 1, DOUBLE_KICK ; Double Hit → similar move
	learnset 1, TACKLE_SCRATCH ; Scratch
	learnset 1, PECK ; Branch Poke
	learnset 1, TAUNT
	learnset 12, RAZOR_LEAF
	learnset 15, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 19, SCREECH
	learnset 24, KNOCK_OFF
	learnset 30, BODY_SLAM ; Slam → similar move
	learnset 31, MAGNITUDE ; Bullet Seed (TM move)
	learnset 38, HYPER_VOICE ; Uproar → similar move
	learnset 42, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER ; High Horsepower (TM move)
	learnset 46, POWER_WHIP_WOOD_HAMMER ; Wood Hammer
	learnset 54, REVERSAL ; Endeavor → new move
	learnset 58, EXTREMESPEED ; Superpower
	learnset 62, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 68, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks Fuecoco
	evo_data EVOLVE_LEVEL, 16, CROCALOR
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, EMBER
	learnset 7, DISARM_VOICE ; Round → TM move
	learnset 12, BITE
	learnset 15, FIRE_SPIN_INFESTATION ; Incinerate → TM move
	learnset 17, SING_HYPNOSIS_SPORE ; Yawn → similar move
	learnset 21, SNARL
	learnset 25, ROAR_SPELLBIND
	learnset 28, FLAMETHROWER
	learnset 30, MOONBLAST ; Boil
	learnset 32, HYPER_VOICE
	learnset 36, FIRE_BLAST
	learnset 40, PETAL_DANCE_AEROBLAST ; Heat Wave (TM move)

	evos_attacks Crocalor
	evo_data EVOLVE_LEVEL, 36, SKELEDIRGE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, EMBER
	learnset 7, LICK
	learnset 10, DISARM_VOICE ; Round → TM move
	learnset 12, BITE
	learnset 15, SING_HYPNOSIS_SPORE ; Yawn → similar move
	learnset 17, FIRE_SPIN_INFESTATION ; Incinerate → TM move
	learnset 24, SNARL
	learnset 28, ROAR_SPELLBIND
	learnset 30, MOONBLAST ; Boil
	learnset 32, FLAMETHROWER
	learnset 38, HYPER_VOICE
	learnset 42, WILL_O_WISP
	learnset 47, FIRE_BLAST
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave (TM move)

	evos_attacks Skeledirge
	learnset 1, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Torch Song, evolution move
	learnset 1, SING_HYPNOSIS_SPORE
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, EMBER
	learnset 7, LICK
	learnset 10, DISARM_VOICE ; Round → TM move
	learnset 12, SCARY_FACE_STRING_SHOT
	learnset 15, BITE
	learnset 17, FIRE_SPIN_INFESTATION ; Incinerate → TM move
	learnset 24, SNARL
	learnset 28, ROAR_SPELLBIND
	learnset 30, MOONBLAST ; Boil
	learnset 32, FLAMETHROWER
	learnset 37, SCALD ; Scorching Sands (TM move)
	learnset 38, SHADOW_BALL
	learnset 42, HYPER_VOICE
	learnset 44, DAZZLE ; Séance
	learnset 47, HEX
	learnset 47, WILL_O_WISP
	learnset 52, PETAL_DANCE_AEROBLAST ; Heat Wave (TM move)
	learnset 58, FIRE_BLAST
	learnset 64, OVERHEAT_LEAF_DRACO ; Overheat

	evos_attacks Froakie
	evo_data EVOLVE_LEVEL, 16, FROGADIER
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 5, WATER_GUN
	learnset 8, QUICK_ATTACK
	learnset 10, LICK
	learnset 14, WATER_PULSE
	learnset 18, SMOKESCREEN_FLASH
	learnset 21, BUBBLE_BEAM ; Round → similar move
	learnset 25, FEINT_ATTACK ; Fling → new move
	learnset 28, BUG_BITE ; Flip Turn (non-canon)
	learnset 29, ROCK_THROW_VINE_WHIP ; Smack Down → similar move
	learnset 30, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 35, SUBSTITUTE
	learnset 39, ACROBATICS ; Bounce → similar move
	learnset 43, DOUBLE_TEAM
	learnset 48, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Frogadier
	evo_data EVOLVE_LEVEL, 36, GRENINJA
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 8, QUICK_ATTACK
	learnset 10, LICK
	learnset 14, WATER_PULSE
	learnset 19, SMOKESCREEN_FLASH
	learnset 23, BUBBLE_BEAM ; Round → similar move
	learnset 28, FEINT_ATTACK ; Fling → new move
	learnset 32, BUG_BITE ; Flip Turn (non-canon)
	learnset 33, ROCK_THROW_VINE_WHIP ; Smack Down → similar move
	learnset 34, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 40, SUBSTITUTE
	learnset 45, ACROBATICS ; Bounce → similar move
	learnset 50, DOUBLE_TEAM
	learnset 56, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Greninja
	learnset 1, ICICLE_SPEAR ; Water Shuriken, evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, HAZE
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 1, WATER_GUN
	learnset 1, QUICK_ATTACK
	learnset 10, LICK
	learnset 14, WATER_PULSE
	learnset 19, SMOKESCREEN_FLASH
	learnset 23, SHADOW_SNEAK_MACH_PUNCH
	learnset 28, SPIKES
	learnset 33, FEINT_ATTACK
	learnset 36, BUG_BITE ; Flip Turn (non-canon)
	learnset 38, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 42, SUBSTITUTE
	learnset 49, EXTRASENSORY
	learnset 56, DOUBLE_TEAM
	learnset 68, HYDRO_PUMP_ARMOR_CANNON

	evos_attacks Draconeon
	learnset 1, GROWL
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER ; Tail Whip → similar move
if DEF(FAITHFUL)
	learnset 1, DRAGONBREATH ; evolution move
else
	learnset 1, WHIRLPOOL ; Twister; evolution move
endc
	learnset 1, GROWTH_WORK_UP ; Work Up
	learnset 1, FAKE_TEARS_METAL_SOUND ; Fake Tears (egg move of its line)
	learnset 1, CAPTIVATE ; relearnable only
	learnset 1, WING_ATTACK ; Covet
	learnset 5, MUD_SLAP_TWIN_BEAM
	learnset 9, DOUBLE_KICK
	learnset 11, BITE
	learnset 13, QUICK_ATTACK
	learnset 17, EMBER
	learnset 20, DRAGONBREATH
	learnset 22, FLAME_CHARGE_ESPER_WING ; Flame Charge
	learnset 25, FIRE_PUNCH_FIRE_FANG ; Fire Fang
	learnset 29, DRAGON_DANCE
	learnset 30, AURA_SPHERE ; Regal Burst (signature move)
	learnset 33, HEALINGLIGHT ; Moonlight
	learnset 33, SIGNAL_BEAM
	learnset 35, SING_HYPNOSIS_SPORE ; Sing
	learnset 35, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Dragon Cheer
	learnset 37, DRAGON_PULSE_POLLEN_PUFF ; Dragon Pulse
	learnset 39, MYSTIC_FIRE
	learnset 41, DOUBLE_EDGE
	learnset 45, OUTRAGE
	learnset 47, PSYSHOCK ; Night Daze (non-canon)
	learnset 50, OVERHEAT_LEAF_DRACO ; Draco Meteor

	evos_attacks LycanrocMidnight
	learnset 1, COUNTER
	learnset 1, REVERSAL
	learnset 1, TAUNT
	learnset 1, PURSUIT
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 6, ICE_SHARD_BULLET_PUNCH
	learnset 8, DOUBLE_TEAM
	learnset 12, ROCK_THROW_VINE_WHIP
	learnset 16, HONE_CLAWS
	learnset 20, BITE
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ROCK_BLAST
	learnset 28, SNARL
	learnset 31, SUCKER_PUNCH
	learnset 34, ROCK_SLIDE
	learnset 36, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 37, NIGHT_SLASH
	learnset 40, CRUNCH
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 43, SCARY_FACE_STRING_SHOT
	learnset 46, AGILITY_ROCK_POLISH
	learnset 50, STONE_EDGE
	learnset 53, KNOCK_OFF
	learnset 56, CLOSE_COMBAT
	learnset 60, NASTY_PLOT

	evos_attacks LycanrocDusk
	learnset 1, THRASH
	learnset 1, QUICK_ATTACK
	learnset 1, COUNTER
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, MUD_SLAP_TWIN_BEAM
	learnset 6, ICE_SHARD_BULLET_PUNCH
	learnset 8, DOUBLE_TEAM
	learnset 12, ROCK_THROW_VINE_WHIP
	learnset 16, HONE_CLAWS
	learnset 20, BITE
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, ROCK_BLAST
	learnset 26, FIRE_PUNCH_FIRE_FANG
	learnset 27, THUNDERPUNCH_THUNDER_FANG
	learnset 28, ICE_PUNCH_ICE_FANG
	learnset 31, BULLDOZE
	learnset 34, ROCK_SLIDE
	learnset 36, POISON_FANG
	learnset 38, CRUNCH
	learnset 41, DIG_PHANTOM_FORCE_DIVE
	learnset 42, PSYCHO_CUT ; Psychic Fangs
	learnset 44, CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	learnset 46, AGILITY_ROCK_POLISH
	learnset 50, STONE_EDGE
	learnset 53, DRILL_RUN
	learnset 56, EARTHQUAKE

	evos_attacks JangmoO
	evo_data EVOLVE_LEVEL, 35, HAKAMO_O
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 4, PROTECT
	learnset 8, DRAGONBREATH
	learnset 8, HI_JUMP_KICK ; Dragon Tail
	learnset 12, SCARY_FACE_STRING_SHOT ; Scary Face
	learnset 16, HEADBUTT
	learnset 20, GROWTH_WORK_UP ; Work Up
	learnset 24, SCREECH
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense
	learnset 32, DRAGON_CLAW
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, GROWL ; Noble Roar
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 40, DRAGON_DANCE
	learnset 44, OUTRAGE
	learnset 45, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 48, HYDRO_PUMP_ARMOR_CANNON ; Clanging Scales
	learnset 52, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 56, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul

	evos_attacks HakamoO
	evo_data EVOLVE_LEVEL, 45, KOMMO_O
	learnset 1, DRAIN_PUNCH ; Sky Uppercut → punching move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, PROTECT
	learnset 1, DRAGONBREATH
	learnset 1, HI_JUMP_KICK ; Dragon Tail
	learnset 12, SCARY_FACE_STRING_SHOT
	learnset 16, HEADBUTT
	learnset 20, GROWTH_WORK_UP
	learnset 24, SCREECH
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 32, DRAGON_CLAW
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, TELEPORT ; Coaching (TM move)
	learnset 38, GROWL ; Noble Roar
	learnset 39, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, DRAGON_DANCE
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, OUTRAGE
	learnset 54, HYDRO_PUMP_ARMOR_CANNON ; Clanging Scales
	learnset 56, CLOSE_COMBAT
	learnset 60, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul
	learnset 64, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst

	evos_attacks KommoO
	learnset 1, HYDRO_PUMP_ARMOR_CANNON ; Clanging Scales ; evolution move
	learnset 1, BELLY_DRUM
	learnset 1, DRAIN_PUNCH
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, PROTECT
	learnset 1, DRAGONBREATH
	learnset 1, HI_JUMP_KICK ; Dragon Tail
	learnset 12, SCARY_FACE_STRING_SHOT
	learnset 16, HEADBUTT
	learnset 20, GROWTH_WORK_UP
	learnset 24, SCREECH
	learnset 28, BARRIER_IRON_DEFENSE_ACID_ARMOR
	learnset 32, DRAGON_CLAW
	learnset 34, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 36, TELEPORT ; Coaching (TM move)
	learnset 38, GROWL ; Noble Roar
	learnset 40, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, DRAGON_DANCE
	learnset 44, FOUL_PLAY ; Body Press (TM move)
	learnset 52, OUTRAGE
	learnset 53, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 60, CLOSE_COMBAT
	learnset 68, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Clangorous Soul
	learnset 76, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst

	evos_attacks Petilil
	evo_data EVOLVE_ITEM, SUN_STONE, LILLIGANT, PLAIN_FORM
	evo_data EVOLVE_ITEM, SHINY_STONE, LILLIGANT, HISUIAN_FORM
	learnset 1, ABSORB
	learnset 1, GROWTH_WORK_UP
	learnset 4, LEECH_SEED
	learnset 8, SLEEP_POWDER
	learnset 10, MEGA_DRAIN
	learnset 13, HEALINGLIGHT ; Synthesis
	learnset 14, WING_ATTACK ; Covet (tutor or egg move)
	learnset 16, RAZOR_LEAF ; Magical Leaf → Razor Leaf
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, CHARM
	learnset 24, MAGNITUDE ; Bullet Seed (TM move)
	learnset 25, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 28, HEAL_BELL ; Aromatherapy
	learnset 32, ENERGY_BALL
	learnset 36, SUNNY_DAY
	learnset 40, ENCORE ; Entrainment/After You → Encore
	learnset 44, OVERHEAT_LEAF_DRACO ; Leaf Storm

	evos_attacks LilligantPlain
	learnset 1, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Quiver Dance
	learnset 1, PETAL_DANCE_AEROBLAST
	learnset 1, ABSORB
	learnset 1, GROWTH_WORK_UP
	learnset 1, LEECH_SEED
	learnset 1, SLEEP_POWDER
	learnset 10, MEGA_DRAIN
	learnset 13, HEALINGLIGHT ; Synthesis
	learnset 14, WING_ATTACK ; Covet (tutor or egg move)
	learnset 16, RAZOR_LEAF
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, CHARM
	learnset 25, GIGA_DRAIN_PARABOLIC_CHARGE
	learnset 28, HEAL_BELL
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 32, ENERGY_BALL
	learnset 36, DRAGON_PULSE_POLLEN_PUFF ; Pollen Puff
	learnset 40, DAZZLINGLEAM ; Alluring Voice → Dazzling Gleam
	learnset 44, OVERHEAT_LEAF_DRACO ; Leaf Storm
	learnset 50, PETAL_DANCE_AEROBLAST
	learnset 60, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks LilligantHisuian
	learnset 1, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Victory Dance
	learnset 1, SUPER_FANG ; Solar Blade
	learnset 1, DOUBLE_KICK
	learnset 1, ABSORB
	learnset 1, GROWTH_WORK_UP
	learnset 1, LEECH_SEED
	learnset 1, SLEEP_POWDER
	learnset 10, MEGA_DRAIN
	learnset 13, HEALINGLIGHT ; Synthesis
	learnset 14, WING_ATTACK ; Covet (tutor or egg move)
	learnset 16, LOW_KICK
	learnset 18, FAKE_TEARS_METAL_SOUND ; Fake Tears
	learnset 19, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 21, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 22, AERIAL_ACE ; Acrobatics-style kick → Aerial Ace
	learnset 25, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Leaf Blade
	learnset 27, DIZZY_PUNCH ; Trop Kick (non-canon)
	learnset 29, DRAIN_PUNCH
	learnset 30, MAGNITUDE ; Bullet Seed (TM move)
	learnset 33, HI_JUMP_KICK ; Axe Kick → Hi Jump Kick
	learnset 34, MINIMIZE ; Defog (new move)
	learnset 37, SUNNY_DAY
	learnset 41, SWORDS_DANCE
	learnset 45, CLOSE_COMBAT
	learnset 50, POWER_WHIP_WOOD_HAMMER ; Power Whip
	learnset 55, OVERHEAT_LEAF_DRACO ; Leaf Storm

	evos_attacks FloetteEternal
	learnset 1, ZAP_CANNON_LIGHT_OF_RUIN ; Light of Ruin (also on evolving)
	learnset 1, TACKLE_SCRATCH
	learnset 1, ROCK_THROW_VINE_WHIP
	learnset 1, DISARM_VOICE
	learnset 10, RAZOR_LEAF
	learnset 13, WING_ATTACK ; Covet (tutor or egg move)
	learnset 15, WISH
	learnset 18, CAPTIVATE ; new move
	learnset 20, DRAINING_KISS
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 25, MEGA_DRAIN
	learnset 27, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 29, HEAL_BELL
	learnset 32, DAZZLE
	learnset 34, DRAGON_PULSE_POLLEN_PUFF
	learnset 38, PETAL_DANCE_AEROBLAST
	learnset 39, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 43, MOONBLAST
	learnset 48, SOLAR_BEAM
	learnset 58, SUPER_FANG ; Solar Blade (TM move)

	evos_attacks ToxtricityLowKey
	learnset 1, SPARK ; evolution move
	learnset 1, ACID
	learnset 1, GROWL ; Noble Roar
	learnset 1, LEER
	learnset 1, CAPTIVATE ; Eerie Impulse
	learnset 4, THUNDERSHOCK
	learnset 8, SHOCKWAVE
	learnset 10, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Supersonic; new move
	learnset 12, SCARY_FACE_STRING_SHOT
	learnset 16, TAUNT
	learnset 18, SING_HYPNOSIS_SPORE ; Sing; new move
	learnset 20, VENOSHOCK
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 24, SCREECH
	learnset 26, ENCORE ; TM move
	learnset 28, SWAGGER
	learnset 30, TELEPORT ; Parting Shot; new move
	learnset 32, TOXIC
	learnset 34, HEX ; TR move
	learnset 36, VOLT_SWITCH ; Discharge → TM move
	learnset 38, OCTAZOOKA_MIRROR_SHOT ; Throat Chop
	learnset 40, POISON_JAB
	learnset 42, SLUDGE_BOMB ; TM move
	learnset 44, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Overdrive
	learnset 48, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Boomburst
	learnset 52, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Magnetic Flux → similar move (Acid Armor)
	learnset 54, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Shift Gear; new move
	learnset 56, GIGA_DRAIN_PARABOLIC_CHARGE ; Parabolic Charge
	learnset 60, GUNK_SHOT ; TM move

	evos_attacks PikachuFly
	evo_data EVOLVE_ITEM, THUNDERSTONE, RAICHU, PLAIN_FORM
	evo_data EVOLVE_ITEM, ODD_SOUVENIR, RAICHU, ALOLAN_FORM
	learnset 1, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 12, GUST
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, AERIAL_ACE
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, WING_ATTACK
	learnset 25, INFERNAL_PARADE_BITTER_MALICE ; Buzzy Buzz
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, ACROBATICS
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, TAILWIND
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, AIR_SLASH ; Baddy Bad
	learnset 42, THUNDERBOLT
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, ROOST
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 55, HURRICANE
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuSurf
	evo_data EVOLVE_ITEM, THUNDERSTONE, RAICHU, PLAIN_FORM
	evo_data EVOLVE_ITEM, ODD_SOUVENIR, RAICHU, ALOLAN_FORM
	learnset 1, FLASH_CANNON ; Splishy Splash (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 12, WATER_GUN
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, AQUA_JET
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, BUBBLE_BEAM
	learnset 25, MEGA_DRAIN ; Bouncy Bubble
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, WATER_PULSE
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, RAIN_DANCE
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, AQUA_TAIL
	learnset 42, THUNDERBOLT
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, SURF
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 55, HYDRO_PUMP_ARMOR_CANNON ; Hydro Pump
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuRockStar
	learnset 1, AIR_SLASH ; Baddy Bad (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 12, BITE
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, TAUNT
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, SNARL
	learnset 25, TELEPORT ; Parting Shot
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, KNOCK_OFF
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, SUCKER_PUNCH
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, SWAGGER
	learnset 42, THUNDERBOLT
	learnset 44, OCTAZOOKA_MIRROR_SHOT ; Throat Chop (non-canon)
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, DARK_PULSE
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 52, NASTY_PLOT
	learnset 53, LIGHT_SCREEN
	learnset 55, FOUL_PLAY
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuBelle
	learnset 1, POWER_GEM ; Freezy Frost (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 12, EMBER ; Powder Snow
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, ICE_SHARD_BULLET_PUNCH ; Ice Shard
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, ICY_WIND
	learnset 25, AURORA_BEAM
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, ICE_PUNCH_ICE_FANG ; Ice Punch
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, HAIL
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, ICICLE_CRASH
	learnset 42, THUNDERBOLT
	learnset 44, FLAMETHROWER ; Freeze-Dry
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, ICE_BEAM
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 55, BLIZZARD
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuPhd
	learnset 1, EXTRASENSORY ; Glitzy Glow (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 12, CONFUSION
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, REFLECT
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, PSYBEAM
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, CALM_MIND
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, ZEN_HEADBUTT
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, PSYSHOCK
	learnset 42, THUNDERBOLT
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, PSYCHIC_M
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 55, FUTURE_SIGHT_METEOR_SHOWER_BOOMBURST ; Future Sight
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuLibre
	learnset 1, CLOSE_COMBAT ; signature move
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 10, QUICK_ATTACK
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, SHADOW_SNEAK_MACH_PUNCH ; Mach Punch
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, KARATE_CHOP
	learnset 25, BULK_UP
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, DRAIN_PUNCH
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, REVERSAL
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 41, CROSS_CHOP
	learnset 42, THUNDERBOLT
	learnset 44, DYNAMICPUNCH ; TM move
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, RAGE ; Darkest Lariat (non-canon)
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle

	evos_attacks PikachuPopStar
	learnset 1, STRANGE_STEAM ; Sparkly Swirl (signature move)
	learnset 1, THUNDERSHOCK
	learnset 1, LEER ; Tail Whip → similar move
	learnset 5, GROWL
	learnset 7, CHARM ; Play Nice → Pichu move
	learnset 8, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Sweet Kiss
	learnset 10, QUICK_ATTACK
	learnset 12, DISARM_VOICE
	learnset 13, DOUBLE_KICK ; Electro Ball → LGPE move
	learnset 16, DOUBLE_SLAP_PIN_MISSILE
	learnset 18, THUNDER_WAVE_GLARE_STUN_SPORE
	learnset 20, MYSTIC_FIRE ; Electroweb
	learnset 21, MUD_SLAP_TWIN_BEAM ; Feint → GSC TM move
	learnset 22, FLAME_CHARGE_ESPER_WING ; Trailblaze (TM move)
	learnset 23, DOUBLE_TEAM
	learnset 24, DRAINING_KISS
	learnset 25, ROAR_SPELLBIND ; Spellbind
	learnset 26, SPARK
	learnset 28, LICK ; Zippy Zap (LGPE move)
	learnset 29, IRON_TAIL ; Nuzzle → TM move
	learnset 30, ENCORE
	learnset 30, SHOCKWAVE
	learnset 31, SIGNAL_BEAM
	learnset 32, CAPTIVATE ; Eerie Impulse (TM move)
	learnset 34, EXTREMESPEED ; Discharge → event move
	learnset 35, DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL ; Floaty Fall (LGPE move)
	learnset 37, BODY_SLAM ; Slam → TM move
	learnset 38, DAZZLINGLEAM
	learnset 39, FLASH_CANNON ; Splishy Splash (LGPE move)
	learnset 40, PLAY_ROUGH ; TM move
	learnset 42, THUNDERBOLT
	learnset 45, AGILITY_ROCK_POLISH
	learnset 47, MOONBLAST
	learnset 48, CEASELESS_EDGE_STONE_AXE ; Focus Punch
	learnset 50, WILD_CHARGE
	learnset 53, LIGHT_SCREEN
	learnset 55, WISH
	learnset 58, THUNDER
	learnset 62, FLARE_BLITZ_WAVE_CRASH ; Volt Tackle
	learnset 70, ROOST ; Arcane Bloom; new move

	evos_attacks Carvanha
	evo_data EVOLVE_LEVEL, 30, SHARPEDO
	learnset 1, LEER
	learnset 1, BITE
	learnset 4, RAGE
	learnset 8, FOCUS_ENERGY
	learnset 11, AQUA_JET
	learnset 15, FEINT_ATTACK ; Assurance → similar move
	learnset 18, SCREECH
	learnset 22, SWAGGER
	learnset 25, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 29, SCARY_FACE_STRING_SHOT
	learnset 32, POISON_FANG
	learnset 34, BUG_BITE ; Flip Turn (TM move)
	learnset 36, CRUNCH
	learnset 37, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 38, DIG_PHANTOM_FORCE_DIVE ; Dive (HM move)
	learnset 39, AGILITY_ROCK_POLISH
	learnset 41, PSYCHO_CUT ; Psychic Fangs
	learnset 43, DOUBLE_EDGE ; Take Down → egg move

	evos_attacks Sharpedo
	learnset 1, SLASH ; evolution move
	learnset 1, NIGHT_SLASH
	learnset 1, LEER
	learnset 1, BITE
	learnset 1, RAGE
	learnset 8, FOCUS_ENERGY
	learnset 11, AQUA_JET
	learnset 15, FEINT_ATTACK ; Assurance → similar move
	learnset 18, SCREECH
	learnset 22, SWAGGER
	learnset 25, ICE_PUNCH_ICE_FANG ; Ice Fang
	learnset 29, SCARY_FACE_STRING_SHOT
	learnset 32, FIERY_DANCE_LUMINA_CRASH_OVERDRIVE ; Chilling Water
	learnset 34, POISON_FANG
	learnset 37, BUG_BITE ; Flip Turn (TM move)
	learnset 40, CRUNCH
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 43, DIG_PHANTOM_FORCE_DIVE ; Dive (HM move)
	learnset 45, AGILITY_ROCK_POLISH
	learnset 48, PSYCHO_CUT ; Psychic Fangs
	learnset 51, AQUA_TAIL ; Skull Bash → similar to Liquidation
	learnset 56, TAUNT

	evos_attacks Pawniard
	evo_data EVOLVE_LEVEL, 52, BISHARP
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 5, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Cutter → similar move
	learnset 10, METAL_CLAW
	learnset 15, TAUNT ; Torment → similar move
	learnset 20, SCARY_FACE_STRING_SHOT
	learnset 25, FEINT_ATTACK ; Assurance → similar move
	learnset 30, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 35, SLASH
	learnset 40, NIGHT_SLASH
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense
	learnset 50, REVERSAL ; Retaliate → similar move
	learnset 55, IRON_HEAD_HYPER_FANG
	learnset 60, SWORDS_DANCE
	learnset 65, X_SCISSOR ; Guillotine → TM move

	evos_attacks Bisharp
	evo_data EVOLVE_HOLDING, KINGS_ROCK, TR_ANYTIME, KINGAMBIT ; Leader's Crest → King's Rock
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Cutter → similar move
	learnset 1, METAL_CLAW
	learnset 15, TAUNT ; Torment → similar move
	learnset 20, SCARY_FACE_STRING_SHOT
	learnset 25, FEINT_ATTACK ; Assurance → similar move
	learnset 30, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 35, SLASH
	learnset 40, NIGHT_SLASH
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense
	learnset 50, REVERSAL ; Retaliate → similar move
	learnset 53, OCTAZOOKA_MIRROR_SHOT ; Throat Chop (TR move)
	learnset 57, IRON_HEAD_HYPER_FANG
	learnset 64, SWORDS_DANCE
	learnset 71, X_SCISSOR ; Guillotine → TM move

	evos_attacks Kingambit
	learnset 1, RAGE ; Kowtow Cleave (shares its slot); evolution move
	learnset 1, COUNTER ; Metal Burst → similar move
	learnset 1, TACKLE_SCRATCH
	learnset 1, LEER
	learnset 1, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Cutter → similar move
	learnset 1, METAL_CLAW
	learnset 15, TAUNT ; Torment → similar move
	learnset 20, SCARY_FACE_STRING_SHOT
	learnset 25, FEINT_ATTACK ; Assurance → similar move
	learnset 30, FAKE_TEARS_METAL_SOUND ; Metal Sound
	learnset 35, SLASH
	learnset 40, NIGHT_SLASH
	learnset 45, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense
	learnset 50, REVERSAL ; Retaliate → similar move
	learnset 53, OCTAZOOKA_MIRROR_SHOT ; Throat Chop (TR move)
	learnset 57, IRON_HEAD_HYPER_FANG
	learnset 64, SWORDS_DANCE
	learnset 71, X_SCISSOR ; Guillotine → TM move

	evos_attacks Oricorio ; all four styles share this learnset
	learnset 1, TACKLE_SCRATCH ; Pound
	learnset 1, GROWL
	learnset 4, PECK
	learnset 9, CHARM ; Feather Dance
	learnset 13, ACID ; Air Cutter
	learnset 16, BATON_PASS
	learnset 20, POWER_GEM ; Revelation Dance
	learnset 23, DOUBLE_SLAP_PIN_MISSILE ; Double Slap
	learnset 26, SUPERSONIC_CONFUSE_RAY_SWEET_KISS ; Teeter Dance → Supersonic
	learnset 30, ROOST
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 33, CAPTIVATE
	learnset 36, AIR_SLASH
	learnset 40, DAZZLE ; new move
	learnset 46, AGILITY_ROCK_POLISH ; Agility
	learnset 50, HURRICANE
	learnset 53, QUIVER_DANCE_VICTORY_DANCE_NO_RETREAT_WYVERN_CRY_DRAGON_CHEER_SHIFT_GEAR ; Quiver Dance (new move)
	learnset 56, TAILWIND ; new move

	evos_attacks Turtonator
	learnset 1, HAZE ; Smog → new move
	learnset 1, TACKLE_SCRATCH
	learnset 4, EMBER
	learnset 8, PROTECT
	learnset 12, ENDURE
	learnset 16, REVERSAL ; Flail → similar move
	learnset 20, FIRE_SPIN_INFESTATION ; Incinerate → egg move
	learnset 24, BARRIER_IRON_DEFENSE_ACID_ARMOR ; Iron Defense
	learnset 28, DRAGON_PULSE_POLLEN_PUFF
	learnset 30, HI_JUMP_KICK ; Dragon Tail
	learnset 32, BODY_SLAM
	learnset 36, FLAMETHROWER
	learnset 40, COUNTER ; Shell Trap → similar move
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 44, SHELL_SMASH
	learnset 48, OVERHEAT_LEAF_DRACO ; Overheat
	learnset 52, EXPLOSION
	learnset 56, FOUL_PLAY ; Body Press (TR move)

	evos_attacks Drampa
	learnset 1, DISARM_VOICE ; Echoed Voice → similar move
	learnset 1, GROWL ; Play Nice → similar move
	learnset 5, GUST ; Twister → new move
	learnset 10, PROTECT
	learnset 15, THUNDER_WAVE_GLARE_STUN_SPORE ; Glare
	learnset 20, SAFEGUARD
	learnset 25, DRAGONBREATH
	learnset 30, EXTRASENSORY
	learnset 32, MINIMIZE ; Defog (new move)
	learnset 35, DRAGON_PULSE_POLLEN_PUFF
	learnset 38, FLAMETHROWER
	learnset 40, LIGHT_SCREEN
	learnset 41, RAZOR_LEAF ; Scale Shot (TM move)
	learnset 43, THUNDERBOLT
	learnset 45, FLY
	learnset 47, ROOST
	learnset 50, HYPER_VOICE
	learnset 55, OUTRAGE
	learnset 60, OVERHEAT_LEAF_DRACO ; Draco Meteor (tutor move)

	evos_attacks Zigzagoon ; the Galarian form
	evo_data EVOLVE_LEVEL, 20, LINOONE
	learnset 1, LEER
	learnset 1, TACKLE_SCRATCH
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 6, LICK
	learnset 9, SNARL
	learnset 12, HEADBUTT
	learnset 15, CHARM ; Baby-Doll Eyes → similar move
	learnset 18, DOUBLE_SLAP_PIN_MISSILE ; Pin Missile
	learnset 21, REST
	learnset 24, BODY_SLAM ; Take Down → similar move
	learnset 27, SCARY_FACE_STRING_SHOT ; Scary Face
	learnset 30, COUNTER
	learnset 33, TAUNT
	learnset 36, DOUBLE_EDGE

	evos_attacks Linoone ; the Galarian form
	evo_data EVOLVE_LEVEL, 35, OBSTAGOON ; at any time of day
	learnset 1, NIGHT_SLASH ; evolution move
	learnset 1, TRICK ; Switcheroo → similar move
	learnset 1, DOUBLE_SLAP_PIN_MISSILE ; Pin Missile
	learnset 1, CHARM ; Baby-Doll Eyes → similar move
	learnset 1, LEER
	learnset 1, TACKLE_SCRATCH
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 6, LICK
	learnset 9, SNARL
	learnset 12, HEADBUTT
	learnset 15, HONE_CLAWS
	learnset 18, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes
	learnset 23, REST
	learnset 28, BODY_SLAM ; Take Down → similar move
	learnset 33, SCARY_FACE_STRING_SHOT ; Scary Face
	learnset 38, COUNTER
	learnset 43, TAUNT
	learnset 48, DOUBLE_EDGE

	evos_attacks Obstagoon
	learnset 1, BARRIER_IRON_DEFENSE_ACID_ARMOR ; evolution move; Obstruct → Iron Defense (TR move)
	learnset 1, CROSS_CHOP
	learnset 1, NIGHT_SLASH
	learnset 1, TRICK ; Switcheroo → similar move
	learnset 1, DOUBLE_SLAP_PIN_MISSILE ; Pin Missile
	learnset 1, CHARM ; Baby-Doll Eyes → similar move
	learnset 1, LEER
	learnset 1, TACKLE_SCRATCH
	learnset 3, MUD_SLAP_TWIN_BEAM ; Sand Attack → similar move
	learnset 6, LICK
	learnset 9, SNARL
	learnset 12, HEADBUTT
	learnset 15, HONE_CLAWS
	learnset 18, FURY_STRIKES_COMET_PUNCH_FURY_ATTACK ; Fury Swipes
	learnset 23, REST
	learnset 28, BODY_SLAM ; Take Down → similar move
	learnset 35, SCARY_FACE_STRING_SHOT ; Scary Face
	learnset 38, SPARK ; Cross Poison
	learnset 42, COUNTER
	learnset 49, TAUNT
	learnset 56, DOUBLE_EDGE
	learnset 63, CLOSE_COMBAT ; Submission → TR move

	; Also terminates previous mon's learnset
	EggEvosAttacks:
	db -1 ; no more evolutions
	db -1 ; no more level-up moves
