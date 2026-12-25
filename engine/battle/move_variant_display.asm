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
	ld b, KOWTOW_CLEAVE_POWER ; and DARKEST_LARIAT_POWER
	jp z, .variant
	cp GIGA_IMPACT
	ld b, HYPER_DRILL_POWER
	jp z, .variant
	cp ICICLE_SPEAR
	ld b, WATER_SHURIKEN_POWER
	jp z, .variant
	cp DOUBLE_SLAP_PIN_MISSILE
	jp z, .double_slap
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
	cp SOLAR_BEAM
	ld b, SOLAR_BLADE_POWER
	jp z, .variant
	cp DRAGON_RAGE
	jr z, .dragon_rage
	cp MEGA_DRAIN
	jr z, .mega_drain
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
.mega_drain
	ld a, d
	cp GHOST ; Bouncy Bubble is as strong as Mega Drain
	ld b, ASTONISH_POWER
	jr z, .variant
	jr .base
.dragon_rage
	ld a, d
	cp PSYCHIC
	ld b, PSYWAVE_POWER
	jr z, .variant
	ld b, SONIC_BOOM_POWER
	jr .variant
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
