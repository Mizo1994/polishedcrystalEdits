; tm/hm/tutor ids
; indexes for:
; - TMHMMoves (see data/moves/tmhm_moves.asm)
	const_def

DEF __tmhm_value__ = 1

MACRO add_tmnum
	DEF \1_TMNUM EQU __tmhm_value__
	DEF __tmhm_value__ += 1
ENDM

; For a TM of a shared move slot, only list it in the base stats of Pokemon that
; use the slot's original move, never of variant users (see MoveNameVariants).
; TM70 is the exception: it is Flash, so only FlashUsers get it. Tutors may teach
; variants.
MACRO add_tm
	if !DEF(TM01)
		DEF TM01 = const_value
	endc
	const TM_\1
	add_tmnum \1
ENDM

	add_tm DYNAMICPUNCH ; $00
	add_tm DRAGON_CLAW  ; $01
	add_tm CURSE        ; $02
	add_tm CALM_MIND    ; $03
	add_tm ROAR_SPELLBIND ; $04
	add_tm TOXIC        ; $05
	add_tm HAIL         ; $06
	add_tm BULK_UP      ; $07
	add_tm VENOSHOCK    ; $08
	add_tm HIDDEN_POWER ; $09
	add_tm SUNNY_DAY    ; $0a
	add_tm HONE_CLAWS   ; $0b
	add_tm ICE_BEAM     ; $0c
	add_tm BLIZZARD     ; $0d
	add_tm HYPER_BEAM   ; $0e
	add_tm LIGHT_SCREEN ; $0f
	add_tm PROTECT      ; $10
	add_tm RAIN_DANCE   ; $11
	add_tm GIGA_DRAIN_PARABOLIC_CHARGE   ; $12
	add_tm SAFEGUARD    ; $13
	add_tm BULLDOZE     ; $14
	add_tm SOLAR_BEAM   ; $15
	add_tm IRON_TAIL    ; $16
	add_tm THUNDERBOLT  ; $17
	add_tm THUNDER      ; $18
	add_tm EARTHQUAKE   ; $19
	add_tm RETURN       ; $1a
	add_tm DIG_PHANTOM_FORCE_DIVE          ; $1b
	add_tm PSYCHIC      ; $1c
	add_tm SHADOW_BALL  ; $1d
	add_tm ROCK_SMASH   ; $1e
if !DEF(FAITHFUL)
DEF TM_BRICK_BREAK    EQU TM_ROCK_SMASH
DEF BRICK_BREAK_TMNUM EQU ROCK_SMASH_TMNUM
endc
	add_tm DOUBLE_TEAM  ; $1f
	add_tm REFLECT      ; $20
	add_tm FLASH_CANNON ; $21
	add_tm FLAMETHROWER ; $22
	add_tm SLUDGE_BOMB  ; $23
	add_tm SANDSTORM    ; $24
	add_tm FIRE_BLAST   ; $25
	add_tm SWIFT        ; $26
	add_tm AERIAL_ACE   ; $27
	add_tm SUBSTITUTE   ; $28
	add_tm FACADE       ; $29
	add_tm FLAME_CHARGE_ESPER_WING ; $2a
	add_tm REST         ; $2b
	add_tm ATTRACT      ; $2c
	add_tm THIEF        ; $2d
	add_tm STEEL_WING_PSYSHIELD_BASH   ; $2e
	add_tm ROCK_SLIDE   ; $2f
	add_tm DAZZLINGLEAM ; $30
	add_tm LEECH_LIFE_HORN_LEECH_BITTER_BLADE   ; $31
	add_tm ROOST        ; $32
	add_tm FOCUS_BLAST  ; $33
	add_tm ENERGY_BALL  ; $34
	add_tm SNARL        ; $35
	add_tm SCALD        ; $36
	add_tm X_SCISSOR    ; $37
	add_tm WILD_CHARGE  ; $38
	add_tm DARK_PULSE   ; $39
	add_tm DRAGON_PULSE_POLLEN_PUFF ; $3a
	add_tm DRAIN_PUNCH  ; $3b
	add_tm WILL_O_WISP  ; $3c
	add_tm ACROBATICS   ; $3d
	add_tm WATER_PULSE  ; $3e
	add_tm EXPLOSION    ; $3f
	add_tm SHADOW_CLAW  ; $40
	add_tm POISON_JAB   ; $41
	add_tm AVALANCHE    ; $42
	add_tm GIGA_IMPACT  ; $43
	add_tm U_TURN       ; $44
	add_tm SMOKESCREEN_FLASH ; $45
	add_tm STONE_EDGE   ; $46
	add_tm VOLT_SWITCH  ; $47
	add_tm THUNDER_WAVE_GLARE_STUN_SPORE ; $48
	add_tm GYRO_BALL    ; $49
	add_tm SWORDS_DANCE ; $4a
DEF NUM_TMS = __tmhm_value__ - 1

MACRO add_hm
	if !DEF(HM01)
		DEF HM01 = const_value
	endc
	const HM_\1
	add_tmnum \1
ENDM

	add_hm CUT          ; $4b
	add_hm FLY          ; $4c
	add_hm SURF         ; $4d
	add_hm STRENGTH     ; $4e
	add_hm WHIRLPOOL    ; $4f
	add_hm WATERFALL    ; $50
DEF NUM_HMS = __tmhm_value__ - NUM_TMS - 1

MACRO add_mt
	if !DEF(MT01)
		DEF MT01 = const_value
	endc
	add_tmnum \1
ENDM

	add_mt AGILITY_ROCK_POLISH      ; $51
	add_mt AQUA_TAIL    ; $52
	add_mt BATON_PASS   ; $53
	add_mt BODY_SLAM    ; $54
	add_mt CHARM        ; $55
	add_mt COUNTER      ; $56
	add_mt DEFENSE_CURL_WITHDRAW_HARDEN ; $57
	add_mt DOUBLE_EDGE  ; $58
	add_mt DREAM_EATER  ; $59
	add_mt EARTH_POWER  ; $5a
	add_mt ENDURE       ; $5b
	add_mt FIRE_PUNCH_FIRE_FANG   ; $5c
	add_mt HEADBUTT     ; $5d
	add_mt HYPER_VOICE  ; $5e
	add_mt ICE_PUNCH_ICE_FANG    ; $5f
	add_mt ICY_WIND     ; $60
	add_mt IRON_HEAD_HYPER_FANG    ; $61
	add_mt KNOCK_OFF    ; $62
	add_mt PAY_DAY      ; $63
	add_mt ROLLOUT      ; $64
	add_mt SEED_BOMB    ; $65
	add_mt SEISMIC_TOSS_NIGHT_SHADE ; $66
	add_mt SKILL_SWAP   ; $67
	add_mt SLEEP_TALK   ; $68
	add_mt SUCKER_PUNCH ; $69
	add_mt SWAGGER      ; $6a
	add_mt THUNDERPUNCH_THUNDER_FANG ; $6b
	add_mt TRICK        ; $6c
	add_mt TRICK_ROOM   ; $6d
	add_mt ZAP_CANNON_LIGHT_OF_RUIN   ; $6e
	add_mt ZEN_HEADBUTT ; $6f
DEF NUM_TUTORS = __tmhm_value__ - NUM_TMS - NUM_HMS - 1

DEF NUM_TM_HM_TUTOR EQU NUM_TMS + NUM_HMS + NUM_TUTORS
