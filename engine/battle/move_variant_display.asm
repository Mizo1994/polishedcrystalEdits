; What the summary screen and move menus show for a Pokemon's variant of a shared move
; slot (see move_variants.asm).

GetTempMonMoveType::
; Type of [wCurMove] as shown for the Pokemon in wTempMon.
; Preserves everything except a.
	push hl
	push de
	push bc
	farcall GetTempMonMoveVariant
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
	farcall GetTempMonMoveVariant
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
	farcall GetTempMonMoveVariant
	jp nc, .base
	; most slots have a single variant with another power
	ld a, [wCurMove]
	ld e, a
	ld hl, .VariantPowers
	ld c, (.VariantPowersEnd - .VariantPowers) / 2
.next
	ld a, [hli]
	cp e
	ld a, [hli]
	ld b, a
	ld a, e
	jp z, .variant
	dec c
	jr nz, .next
	cp DOUBLE_SLAP_PIN_MISSILE
	jp z, .double_slap
	cp HEAD_SMASH
	jp z, .head_smash
	cp DRAGON_RAGE
	jr z, .dragon_rage
	cp MEGA_DRAIN
	jr z, .mega_drain
	cp BONEMERANG_DRAGON_DARTS
	jr z, .bonemerang
	cp EXTRASENSORY
	jr z, .extrasensory
	cp HYDRO_PUMP_ARMOR_CANNON
	jp z, .hydro_pump
	cp PETAL_DANCE_AEROBLAST
	jp z, .petal_dance
	cp CRABHAMMER_SHADOW_BONE_AQUA_CUTTER
	jp z, .crabhammer
	cp DRILL_PECK_LEAF_BLADE_METEOR_MASH_RAGING_BULL
	jp z, .drill_peck
	cp OCTAZOOKA_MIRROR_SHOT
	jp z, .octazooka
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jp z, .gigaton_power
	cp RAGE
	jp z, .rage
	cp BUG_BITE
	jp z, .bug_bite
	cp DIZZY_PUNCH
	jp z, .dizzy_punch
	cp HI_JUMP_KICK
	jp z, .hi_jump_kick
	cp MINIMIZE
	jp z, .minimize
	cp MYSTIC_FIRE
	jp z, .mystic_fire
	cp FIERY_DANCE_LUMINA_CRASH_OVERDRIVE
	jp z, .fiery_dance
	cp CEASELESS_EDGE_STONE_AXE
	jp nz, .base
	ld a, d
	cp FIGHTING ; Stone Axe is as strong as Ceaseless Edge
	ld b, FOCUS_PUNCH_POWER
	jp z, .variant
	jp .base
.bonemerang
	ld a, d
	cp GRASS ; Dragon Darts is as strong as Bonemerang
	ld b, GRAV_APPLE_POWER
	jp z, .variant
	jp .base
.mega_drain
	ld a, d
	cp GHOST ; Bouncy Bubble is as strong as Mega Drain
	ld b, ASTONISH_POWER
	jp z, .variant
	jp .base
.dragon_rage
	ld a, d
	cp PSYCHIC
	ld b, PSYWAVE_POWER
	jp z, .variant
	ld b, SONIC_BOOM_POWER
	jp .variant
.double_slap
	ld a, d
	and a ; cp NORMAL ; Pin Missile is as strong as Double Slap
	ld b, TAIL_SLAP_POWER
	jp z, .variant
	jp .base
.extrasensory
	ld a, d
	cp POISON ; Glitzy Glow is as strong as Extrasensory
	ld b, STEEL_EATER_POWER
	jp z, .variant
	jp .base
.hydro_pump
	ld a, d
	cp PSYCHIC ; Armor Cannon is as strong as Hydro Pump
	ld b, EERIE_SPELL_POWER
	jp z, .variant
	cp DRAGON
	ld b, CLANGING_SCALES_POWER
	jp z, .variant
	jr .base
.octazooka
	ld a, d
	cp DARK ; Mirror Shot is as strong as Octazooka
	ld b, THROAT_CHOP_POWER
	jr z, .variant
	jr .base
.gigaton_power
	ld a, d
	assert BLOOD_MOON_POWER == HYDRA_BLAST_POWER
	ld b, BLOOD_MOON_POWER
	and a ; cp NORMAL
	jr z, .variant
	cp DRAGON
	jr z, .variant
	ld b, ROCK_WRECKER_POWER ; Meteor Assault is as strong
	jr .variant
.dizzy_punch
	ld a, d
	cp DRAGON ; Trop Kick is as strong as Dizzy Punch
	ld b, DRAGON_RUSH_POWER
	jr z, .variant
	jr .base
.hi_jump_kick
	ld a, d
	cp ELECTRIC
	ld b, SUPERCELL_SLAM_POWER
	jr z, .variant
	ld b, DRAGON_TAIL_POWER
	jr .variant
.bug_bite
	ld a, d
	cp WATER ; Pluck is as strong as Bug Bite
	ld b, FLIP_TURN_POWER
	jr z, .variant
	jr .base
.rage
	ld a, d
	cp STEEL
	ld b, VIKING_CLEAVE_POWER
	jr z, .variant
	cp FIGHTING
	ld b, SACRED_SWORD_POWER
	jr z, .variant
	assert KOWTOW_CLEAVE_POWER == DARKEST_LARIAT_POWER
	ld b, KOWTOW_CLEAVE_POWER
	jr .variant
.mystic_fire
	ld a, d
	cp ELECTRIC ; Spirit Break is as strong as Mystic Fire
	ld b, ELECTROWEB_POWER
	jr z, .variant
	jr .base
.fiery_dance
	ld a, d
	cp WATER ; the other variants are as strong as Fiery Dance
	ld b, CHILLING_WATER_POWER
	jr z, .variant
	jr .base
.drill_peck
	ld a, d
	cp ELECTRIC ; the other variants are as strong as Drill Peck
	ld b, PLASMA_FISTS_POWER
	jr z, .variant
	jr .base
.head_smash
	ld a, d
	cp GROUND ; Chloroblast is as strong as Head Smash
	ld b, HEADLONG_RUSH_POWER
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
	farcall CheckTempMonIsShackleShotUser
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

.minimize
	ld a, d
	cp FLYING ; Baneful Bunker does no damage, like Minimize
	ld b, DEFOG_POWER
	jr z, .variant
	jr .base

.VariantPowers:
; move, power of its variant
	db FAKE_OUT, FIRST_IMPRESSION_POWER
	db FOUL_PLAY, BODY_PRESS_POWER
	db FEINT_ATTACK, FLOWER_TRICK_POWER
	db GIGA_IMPACT, HYPER_DRILL_POWER
	db DOUBLE_KICK, TRIPLE_KICK_POWER
	db ICICLE_SPEAR, WATER_SHURIKEN_POWER
	db ACID, AIR_CUTTER_POWER
	db PSYSHOCK, NIGHT_DAZE_POWER
	db DRAINING_KISS, STORM_FRONT_POWER
	db SPARK, CROSS_POISON_POWER
	db EXTREMESPEED, SUPERPOWER_POWER
	db BUBBLE_BEAM, LAUGHING_GAS_POWER
	db WATER_PULSE, TERRAIN_PULSE_POWER
	db WILD_CHARGE, RAGE_FIST_POWER
	db MOONBLAST, BOIL_POWER
	db FLAMETHROWER, FREEZE_DRY_POWER
	db DREAM_EATER, CRYSTAL_BOLT_POWER
	db EARTH_POWER, APPLE_ACID_POWER
	db AQUA_TAIL, MOUNTAIN_GALE_POWER
	db SUPER_FANG, SOLAR_BLADE_POWER
	db KARATE_CHOP, POISON_TAIL_POWER
	db MAGNITUDE, BULLET_SEED_POWER
	db RAZOR_LEAF, SCALE_SHOT_POWER
	db VENOSHOCK, GRAVEL_STORM_POWER
	db WRAP, MORTAL_SPIN_POWER
	db COUNTER, SHELL_TRAP_POWER
.VariantPowersEnd:
