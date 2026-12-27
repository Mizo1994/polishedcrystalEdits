; Move animations for the third animation bank. Use fardw3 for their pointers, and
; only anim_call animations in this file.

BattleAnim3_PoisonTail:
	; Karate Chop's slot for Poison Tail users: the user sways and cracks its tail
	; across the target, wraps it in purple coils, and squeezes poison into it
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_BIG_WHIP, ANIM_GFX_WHIP, ANIM_GFX_HIT
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_wait 16
	; the tail strikes
	anim_sound 0, 0, SFX_CUT
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 2
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 12
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_VINE_WHIP2, 116, 48, $80
	anim_wait 6
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_VINE_WHIP1, 128, 54, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_wait 12
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_clearobjs
	anim_wait 1
	; the tail wraps around the target
	anim_2gfx ANIM_GFX_ROPE, ANIM_GFX_POISON
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_BIND1, 132, 64, $0
	anim_wait 8
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_BIND1, 132, 56, $0
	anim_wait 8
	anim_sound 0, 1, SFX_BIND
	anim_obj ANIM_OBJ_BIND1, 132, 48, $0
	anim_wait 8
	; it squeezes poison into the target
	anim_incobj 7 ; objects 1-6 are gone, so the coils are 7-9
	anim_incobj 8
	anim_incobj 9
	anim_obp0 $a4 ; the poison is purple instead of black
.loop
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 132, 72, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 116, 72, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 148, 72, $0
	anim_wait 8
	anim_loop 2, .loop
	anim_wait 32
	anim_ret

BattleAnim3_ShadowSneak:
	anim_2gfx ANIM_GFX_ANGELS, ANIM_GFX_HIT
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GRAY
	anim_battlergfx_2row
	anim_bgp $f8
	anim_obp0 $ef
	anim_sound 6, 2, SFX_WHIRLWIND
.loop
	anim_obj ANIM_OBJ_SHADOW_SNEAK, 44, 120, $2
	anim_wait 2
	anim_loop 4, .loop
	anim_wait 32
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $1, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 140, 44, $0
	anim_wait 4
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 60, $0
	anim_wait 4
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 140, 60, $0
	anim_wait 4
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_wait 4
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 132, 52, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 1
	anim_clearobjs
	anim_ret

BattleAnim3_TripleKick:
	; Double Kick's slot for Triple Kick users: every kick lands somewhere else, and
	; harder than the one before.
	anim_1gfx ANIM_GFX_HIT
	anim_jumpif $1, .second
	anim_jumpif $2, .third
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_KICK, -14, 0,   6, 0, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_YFIX, -14, 0,   6, 0, $0
	anim_wait 8
	anim_ret

.second
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_KICK,  15, 0,   8, 0, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_YFIX,  15, 0,   8, 0, $0
	anim_wait 8
	anim_ret

.third
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_KICK, -16, 4,   4, 0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -16, 4,   4, 0, $0
	anim_wait 20
	anim_ret

BattleAnim3_Chloroblast:
	; Head Smash's slot for Chloroblast users: the user draws in leaves and green light,
	; lets it all out in a ray that erupts on the target, and is hurt by the backlash
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GASTRO_ACID
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_GASTRO_ACID
	anim_4gfx ANIM_GFX_CHARGE, ANIM_GFX_BEAM, ANIM_GFX_EXPLOSION, ANIM_GFX_PLANT
	; gather energy
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_obj ANIM_OBJ_ABSORB_CENTER, 48, 84, $0
.gather
	anim_sound 0, 0, SFX_WARP_TO
	anim_obj ANIM_OBJ_CHARGE, 44, 88, $30
	anim_obj ANIM_OBJ_CHARGE, 44, 88, $32
	anim_obj ANIM_OBJ_CHARGE, 44, 88, $34
	anim_obj ANIM_OBJ_CHARGE, 44, 88, $36
	anim_wait 20
	anim_loop 3, .gather
	anim_sound 0, 1, SFX_PRESENT
	anim_wait 28
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_wait 12
	; the blast
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $10
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 92, $0
	anim_wait 3
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 80, 84, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 76, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 112, 68, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 126, 62, $0
	anim_wait 28
	anim_clearobjs
	anim_bgp $e4
	; it erupts, throwing leaves everywhere
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $6, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $e8
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $5c
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 136, 56, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 120, 40, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 64, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 144, 36, $0
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 124, 64, $0
	anim_wait 28
	; backlash
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 44, 88, $0
	anim_wait 48
	anim_ret

BattleAnim3_SolarBlade:
	; Super Fang's slot for Solar Blade users: it charges like Solar Beam, then cuts the
	; target with a slash of sunlight that bursts open
	anim_jumpif $0, .swing
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_1gfx ANIM_GFX_CHARGE
	anim_sound 0, 0, SFX_CHARGE
	anim_obj ANIM_OBJ_ABSORB_CENTER, 48, 84, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $8
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $10
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $18
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $20
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $28
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $30
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $38
	anim_wait 104
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_wait 64
	anim_ret

.swing
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SOLAR_BLADE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SOLAR_BLADE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_SOLAR_BLADE
	anim_4gfx ANIM_GFX_CUT, ANIM_GFX_EXPLOSION, ANIM_GFX_SPEED, ANIM_GFX_PLANT
	; a quick slash of sunlight cuts through the target
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 154, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 36, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $dc
	anim_wait 20
	; a beat later, sunlight bursts out all along the cut
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_EXPLOSION2, 152, 32, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 136, 48, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 120, 64, $0
	anim_wait 16
	; and scatters
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $b
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $15
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $2b
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 48, $35
	anim_wait 40
	anim_ret

BattleAnim3_BarbBarrage:
	; Infernal Parade's slot for Barb Barrage users: Poison Sting's pins burst out
	; of the user, then 20 of them are shot at the target and poison bubbles up from it
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_4gfx ANIM_GFX_BARBS, ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_POISON
.burst
	anim_sound 0, 0, SFX_POISON_STING
	anim_obj ANIM_OBJ_BARB, 48, 78, $40
	anim_obj ANIM_OBJ_BARB, 48, 78, $48
	anim_obj ANIM_OBJ_BARB, 48, 78, $50
	anim_obj ANIM_OBJ_BARB, 48, 78, $58
	anim_obj ANIM_OBJ_BARB, 48, 78, $60
	anim_obj ANIM_OBJ_BARB, 48, 78, $68
	anim_obj ANIM_OBJ_BARB, 48, 78, $70
	anim_obj ANIM_OBJ_BARB, 48, 78, $78
	anim_wait 16
	anim_loop 2, .burst
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $58, $2, $0
.barrage
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_NEEDLE, 60, 84, $16
	anim_wait 4
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_NEEDLE, 52, 76, $16
	anim_wait 2
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 122, 44, $0
	anim_wait 2
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_NEEDLE, 66, 92, $16
	anim_wait 4
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_NEEDLE, 56, 96, $16
	anim_wait 2
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 64, $0
	anim_wait 2
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_NEEDLE, 48, 86, $16
	anim_wait 4
	anim_loop 4, .barrage
	anim_wait 8
	anim_sound 0, 1, SFX_DEEP_POISON_STING
	anim_obj ANIM_OBJ_HIT_YFIX, 132, 52, $0
	anim_wait 18
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 132, 72, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SLUDGE, 116, 72, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 148, 72, $0
	anim_wait 40
	anim_ret

BattleAnim3_CrossPoison:
	; Spark's slot for Cross Poison users: two poisoned slashes cross over the
	; target, then the cross flashes and poison sprays out of it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_2gfx ANIM_GFX_CUT, ANIM_GFX_POISON_DROPS
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_wait 12
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_wait 24
	anim_clearobjs ; there is only room for the second cross and the eight drops
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 1, SFX_DEEP_POISON_STING
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_wait 6
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $00
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $08
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $10
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $18
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $20
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $28
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $30
	anim_obj ANIM_OBJ_CROSS_POISON_DROPLET, 134, 56, $38
	anim_wait 40
	anim_ret

BattleAnim3_Superpower:
	; Extreme Speed's slot for Superpower users: the ground trembles as power surges up
	; around the user, which then throws its whole weight into one crushing blow
	anim_1gfx ANIM_GFX_SPEED
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ATTACK
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $38, $1, $0
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, BG_EFFECT_USER, $40
.surge
	anim_sound 0, 0, SFX_SWORDS_DANCE
	anim_obj ANIM_OBJ_FOCUS, 44, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 36, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 52, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 28, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 60, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 20, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS, 68, 108, $8
	anim_wait 2
	anim_loop 4, .surge
	anim_wait 8
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_battlergfx_2row
	; the lunge; the target shares a row with the user, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_TARGET, $0
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_clearobjs
	anim_wait 1
	; the blow
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 136, 56, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $d0
	anim_wait 10
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 128, 48, $0
	anim_wait 40
	anim_ret

BattleAnim3_GlaiveRush:
	; Close Combat's slot for Glaive Rush users: wreathed in icy dragon fire, the user
	; vanishes in a blur of speed, its great blade flies at the target, and it reappears
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE_BLOCK
	anim_1gfx ANIM_GFX_FIRE
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, BG_EFFECT_USER, $20
	anim_sound 0, 0, SFX_OUTRAGE
.fire_loop
	anim_obj ANIM_OBJ_FLARE_BLITZ, 44, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 32, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 60, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 24, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 52, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 38, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 66, 108, $6
	anim_wait 2
	anim_loop 3, .fire_loop
	anim_wait 8
	anim_incbgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING
	anim_wait 1
	anim_clearobjs

	; the user vanishes, like in Quick Attack
	anim_1gfx ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, BG_EFFECT_USER, $0
	; same as BattleAnimSub_QuickAttack
	anim_obj ANIM_OBJ_SPEED_LINE, 24, 88, $2
	anim_obj ANIM_OBJ_SPEED_LINE, 32, 88, $1
	anim_obj ANIM_OBJ_SPEED_LINE, 40, 88, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 48, 88, $80
	anim_obj ANIM_OBJ_SPEED_LINE, 56, 88, $81
	anim_obj ANIM_OBJ_SPEED_LINE, 64, 88, $82
	anim_wait 12
	anim_clearobjs
	anim_wait 1

	; the blade is launched
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_GLAIVE, ANIM_GFX_FIRE
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GLAIVE, 72, 92, $0
	anim_wait 10
	anim_sound 0, 1, SFX_OUTRAGE
	anim_obj ANIM_OBJ_FLARE_BLITZ, 60, 104, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 78, 95, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 96, 86, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 114, 77, $6
	anim_wait 3

	; and strikes
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_wait 6
	anim_sound 0, 1, SFX_OUTRAGE
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $34
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $2c
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $4
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $1c
	anim_wait 28
	anim_clearobjs
	anim_wait 4
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 16
	anim_ret

BattleAnim3_HyperDrill:
	; the user spins faster and faster in a whirl of wind, then a big drill bores
	; through the target; swapping its two middle colors makes its thread turn
	anim_3gfx ANIM_GFX_HYPER_DRILL, ANIM_GFX_HIT, ANIM_GFX_WIND
	anim_bgeffect ANIM_BG_CYCLE_MID_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_OUTRAGE
.spin
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_wait 6
	anim_loop 3, .spin
.spin_faster
	anim_sound 0, 0, SFX_MENU
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_wait 3
	anim_loop 5, .spin_faster
	anim_wait 16
	anim_clearobjs
	anim_sound 6, 2, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HYPER_DRILL, 72, 84, $4
	anim_wait 10
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $2, $0
.drill
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 128, 44, $0
	anim_wait 2
	anim_sound 0, 1, SFX_RAGE
	anim_obj ANIM_OBJ_HIT_SMALL, 144, 36, $0
	anim_wait 2
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 146, 56, $0
	anim_wait 2
	anim_sound 0, 1, SFX_RAGE
	anim_obj ANIM_OBJ_HIT_SMALL, 134, 34, $0
	anim_wait 2
	anim_loop 6, .drill
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_sound 0, 1, SFX_MEGA_PUNCH
.impact
	anim_obj ANIM_OBJ_HIT_BIG, 136, 48, $0
	anim_wait 8
	anim_loop 3, .impact
	anim_wait 16
	anim_ret

BattleAnim3_ShellSideArm:
	; Strange Steam's slot for Shell Side Arm users: poison bubbles up in the shell on
	; the user's arm, which blasts a spiky shell at the target like a missile, trailing
	; poison bubbles
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PAYBACK
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SEANCE
	anim_3gfx ANIM_GFX_SHELL_SHOT, ANIM_GFX_POISON, ANIM_GFX_HIT
.charge
	anim_sound 0, 0, SFX_TOXIC
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 36, 84, $5c
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 36, 84, $e8
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 36, 84, $d0
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 36, 84, $50
	anim_wait 3
	anim_loop 3, .charge
	anim_wait 16
	; fire
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_HIT_BIG, 40, 88, $0
	anim_obj ANIM_OBJ_SHELL_SHOT, 48, 92, $4
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 52, 92, $e8
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 52, 92, $50
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 68, 84, $d0
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 84, 76, $e8
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 84, 76, $50
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 100, 68, $d0
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 116, 60, $e8
	anim_wait 3
	; and hit (the trail is kept short to leave object slots for the whole splash)
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, BG_EFFECT_TARGET, $40
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $e8
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $50
	anim_wait 16
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 132, 72, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SLUDGE, 116, 72, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SLUDGE, 148, 72, $0
	anim_wait 48
	anim_ret

BattleAnim3_DarkestLariat:
	; Rage's slot for Darkest Lariat users: the lights go down and the user spins,
	; faster and faster, until a whirl of dark flames rises around it. Then it slams
	; into the target three times, still spinning.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DARK_PULSE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_DARK_PULSE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DARK_PULSE
	anim_3gfx ANIM_GFX_WIND, ANIM_GFX_HIT, ANIM_GFX_FIRE
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_DUSK_OVERLAY, $0, $0, $0
	anim_sound 0, 0, SFX_CURSE
	anim_wait 12
	anim_bgeffect ANIM_BG_SPIN_MON, $0, BG_EFFECT_USER, $90
	anim_wait 24
.whirl
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 44, 108, $0
	anim_wait 5
	anim_obj ANIM_OBJ_SACRED_FIRE, 44, 108, $20
	anim_wait 5
	anim_loop 6, .whirl
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY ; darkens the user
	anim_wait 2
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY ; fades out
.whirl2
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 44, 108, $0
	anim_wait 5
	anim_obj ANIM_OBJ_SACRED_FIRE, 44, 108, $20
	anim_wait 5
	anim_loop 2, .whirl2
	anim_wait 6
	anim_clearobjs ; make room for the sprites of the impact
	; the target shares lines with the user, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_TARGET, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $2, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 128, 44, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 144, 52, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 60, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 16
	anim_incbgeffect ANIM_BG_SPIN_MON
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 5
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim3_GravApple:
	; Bonemerang's slot for Grav Apple users: apples rain down on the target and bounce
	; off it, and the last ones burst into juice and leaves
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED_APPLE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ABSORB
	anim_4gfx ANIM_GFX_SMALL_APPLE, ANIM_GFX_HIT, ANIM_GFX_PLANT, ANIM_GFX_POISON
	anim_sound 0, 1, SFX_JUMP_OVER_LEDGE
	anim_obj ANIM_OBJ_GRAV_APPLE, 128, -40, 92
	anim_wait 7
	anim_obj ANIM_OBJ_GRAV_APPLE, 146, -40, 99
	anim_wait 7
	anim_obj ANIM_OBJ_GRAV_APPLE, 136, -40, 89
	anim_wait 7
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $38, $2, $20
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 52, $0
	anim_obj ANIM_OBJ_GRAV_APPLE, 122, -40, 100
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 146, 59, $0
	anim_obj ANIM_OBJ_GRAV_APPLE, 150, -40, 93
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 136, 49, $0
	anim_obj ANIM_OBJ_GRAV_APPLE, 132, -40, 98
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 122, 60, $0
	anim_obj ANIM_OBJ_GRAV_APPLE, 142, -40, 91
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 150, 53, $0
	anim_obj ANIM_OBJ_GRAV_APPLE, 136, -40, 96
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 132, 58, $0
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 142, 51, $0
	anim_wait 7
	; the last ones burst
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GASTRO_ACID
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $e8
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $50
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $1c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $50
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 48, $dc
	anim_wait 48
	anim_ret

BattleAnim3_AppleAcid:
	; Earth Power's slot for Apple Acid users: a big tart apple is squished again and
	; again, and each time its acid sprays at the target, which it then runs down
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_TART_APPLE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GASTRO_ACID
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GASTRO_ACID
	anim_3gfx ANIM_GFX_APPLE, ANIM_GFX_POISON, ANIM_GFX_ACID_DRIP
	anim_sound 0, 0, SFX_BALL_POOF
	anim_obj ANIM_OBJ_SQUISHED_APPLE, 78, 88, $0
	anim_wait 32
	anim_call .Squish
	anim_call .Squish
	anim_call .Squish
	anim_wait 8
	anim_clearobjs
	anim_call .Splash
	anim_wait 6
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_GASTRO_ACID
	anim_sound 0, 1, SFX_CORRODE
	anim_call .Drip
	anim_call .Drip
	anim_call .Drip
	anim_wait 32
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 4
	anim_ret

.Squish:
	anim_incobj 1
	anim_sound 0, 0, SFX_SQUEAK
	anim_wait 4
	anim_incobj 1
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_APPLE_ACID_SPRAY, 86, 84, $6
	anim_wait 2
	anim_obj ANIM_OBJ_APPLE_ACID_SPRAY, 86, 92, $6
	anim_wait 2
	anim_obj ANIM_OBJ_ACID_GREEN, 86, 88, $10
	anim_wait 2
	anim_obj ANIM_OBJ_APPLE_ACID_SPRAY, 86, 88, $6
	anim_wait 2
	anim_obj ANIM_OBJ_APPLE_ACID_SPRAY, 86, 80, $6
	anim_wait 2
	anim_obj ANIM_OBJ_APPLE_ACID_SPRAY, 86, 92, $6
	anim_wait 10
	anim_ret

.Splash:
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $e8
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $50
	anim_wait 6
	anim_ret

.Drip:
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 122, 52, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 142, 56, $0
	anim_obj ANIM_OBJ_SLUDGE_GREEN, 128, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 132, 48, $0
	anim_wait 5
	anim_obj ANIM_OBJ_SLUDGE_GREEN, 142, 72, $0
	anim_wait 5
	anim_ret

BattleAnim3_VoltTackle:
	; Flare Blitz's slot for Volt Tackle users: electricity builds up around the user in
	; the dark, then the user vanishes like in Quick Attack, zigzags up the screen, faster
	; and faster, leaving a trail of lightning, and slams into the target with a thunderclap
	anim_4gfx ANIM_GFX_SPEED, ANIM_GFX_VOLT_TRAIL, ANIM_GFX_LIGHTNING, ANIM_GFX_HIT
	anim_bgp $27 ; only swaps white and black, so the user keeps its colors
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	; charge up
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 48, 88, $0
	anim_wait 8
.charge
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 48, 88, $5c
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 40, 80, $e8
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 56, 80, $d0
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 48, 92, $50
	anim_wait 4
	anim_loop 2, .charge
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 48, 88, $0
	anim_wait 20
	anim_clearobjs

	; vanish
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, BG_EFFECT_USER, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 24, 88, $2
	anim_obj ANIM_OBJ_SPEED_LINE, 32, 88, $1
	anim_obj ANIM_OBJ_SPEED_LINE, 40, 88, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 48, 88, $80
	anim_obj ANIM_OBJ_SPEED_LINE, 56, 88, $81
	anim_obj ANIM_OBJ_SPEED_LINE, 64, 88, $82
	anim_wait 8
	anim_clearobjs
	anim_1gfx ANIM_GFX_USER_MINI ; replaces ANIM_GFX_SPEED, which is no smaller

	; zigzag from one side of the screen to the other (anim_incobj turns the
	; user around; it is the 17th object)
	anim_obj ANIM_OBJ_VOLT_TACKLE, 48, 90, $0
	anim_sound 0, 0, SFX_SPARK
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 64, 88, $0
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 96, 84, $0
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 128, 80, $0
	anim_incobj 17
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 128, 76, $0
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 96, 72, $0
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 64, 68, $0
	anim_wait 3
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 32, 64, $0
	anim_incobj 17
	anim_sound 0, 1, SFX_SPARK
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 32, 60, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 64, 56, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 96, 52, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_RIGHT, 128, 48, $0
	anim_incobj 17
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 128, 44, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 96, 40, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 64, 36, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 32, 32, $0
	anim_incobj 17
	anim_sound 0, 1, SFX_SPARK
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 32, 32, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 64, 36, $0
	anim_wait 1
	anim_obj ANIM_OBJ_VOLT_TRAIL_LEFT, 96, 40, $0
	anim_wait 1

	; and slam into the target
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER3, 120, 68, $0
	anim_wait 6
	anim_obj ANIM_OBJ_THUNDER2, 152, 68, $0
	anim_wait 6
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 40
	anim_clearobjs
	anim_bgp $e4
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 16
	anim_ret

BattleAnim3_ChillingWater:
	; Fiery Dance's slot for Chilling Water users: a stronger Water Gun, with a longer
	; and thicker spray and freezing mist blowing along with it. The drenched target
	; pales and shivers with cold as bits of ice fly off
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_3gfx ANIM_GFX_WATER, ANIM_GFX_HAZE, ANIM_GFX_ICE
	anim_call .Spray
	anim_call .Spray
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_ICE
	anim_call .Spray
	anim_wait 24
	; the water chills the target
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_FROZEN
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_wait 24
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 60, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 44, $5c
	anim_wait 12
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 56, $e8
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 48, $9c
	anim_wait 32
	anim_clearobjs
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 4
	anim_ret

.Spray:
	anim_sound 16, 2, SFX_WATER_GUN
	anim_obj ANIM_OBJ_WATER_GUN, 64, 84, $0
	anim_wait 4
	anim_obj ANIM_OBJ_WATER_GUN, 64, 74, $0
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 80, $4
	anim_obj ANIM_OBJ_WATER_GUN, 64, 80, $0
	anim_wait 4
	anim_obj ANIM_OBJ_WATER_GUN, 64, 70, $0
	anim_wait 4
	anim_ret

BattleAnim3_KowtowCleave:
	; Rage's slot for Kowtow Cleave users: night falls and a pair of evil eyes opens
	; over the user, then it cleaves the target with VikingCleave's slash
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_EVIL_EYES
	anim_1gfx ANIM_GFX_EVIL_EYES
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 28
	anim_sound 0, 0, SFX_MEAN_LOOK
	anim_obj ANIM_OBJ_EVIL_EYES, 53, 72, $0
	anim_wait 72
	anim_clearobjs
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_jump BattleAnim3Sub_CleaveImpact

BattleAnim3_VikingCleave:
	; Rage's slot for VikingCleave users: the user raises a gleaming longsword
	; and lunges. In the dark, one huge slash crosses the target, leaving a thin cut that
	; bursts open a beat later and sprays blood.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_LONGSWORD
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_METALLIC
	anim_2gfx ANIM_GFX_LONGSWORD, ANIM_GFX_SHINE
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_LONGSWORD, 72, 82, LONGSWORD_FRAME
	anim_wait 12
	anim_obj ANIM_OBJ_LONGSWORD_GLINT, 72, 63, $0
	anim_wait 32
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_DEFAULT
	anim_clearobjs
	anim_wait 1 ; let the sword disappear before its graphics are replaced
	; fallthrough
BattleAnim3Sub_CleaveImpact:
	; the user lunges, and one huge slash opens a bleeding cut
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_LONGSWORD
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_THROAT_CHOP
	anim_2gfx ANIM_GFX_VIKING_CLEAVE, ANIM_GFX_MISC_2
	anim_battlergfx_2row
	; the lunge; the target shares a row with the user, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_TARGET, $0
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_clearobjs
	anim_wait 1
	; the slash
	anim_bgp $1b
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_VIKING_CLEAVE, 132, 46, VIKING_CLEAVE_FRAME
	anim_wait 2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $4, $0
	anim_wait 31
	; the cut opens
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_CLEAVE_GASH, 132, 46, CLEAVE_GASH_FRAME
	anim_wait 2
	anim_bgp $e4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_obj ANIM_OBJ_BLOOD_DROP, 132, 46, $e4
	anim_obj ANIM_OBJ_BLOOD_DROP, 132, 46, $1c
	anim_obj ANIM_OBJ_BLOOD_DROP, 144, 34, $12
	anim_obj ANIM_OBJ_BLOOD_DROP, 120, 58, $ee
	anim_wait 5
	anim_obj ANIM_OBJ_BLOOD_DROP, 142, 36, $e8
	anim_obj ANIM_OBJ_BLOOD_DROP, 122, 56, $18
	anim_obj ANIM_OBJ_BLOOD_DROP, 136, 44, $26
	anim_obj ANIM_OBJ_BLOOD_DROP, 126, 50, $da
	anim_wait 6
	anim_obj ANIM_OBJ_BLOOD_DROP, 130, 46, $f4
	anim_obj ANIM_OBJ_BLOOD_DROP, 138, 40, $e
	anim_obj ANIM_OBJ_BLOOD_DROP, 118, 60, $6
	anim_obj ANIM_OBJ_BLOOD_DROP, 146, 34, $f8
	anim_wait 36
	anim_ret

BattleAnim3_FairyDust:
	; Teleport's slot for Fairy Dust users: magic lights gather at the user's horn and
	; fly to the target in a puff of pink dust, which settles over it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PINK_HAZE
	anim_3gfx ANIM_GFX_POWDER, ANIM_GFX_SHINE, ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $0
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $8
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $10
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $18
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $20
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $28
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $30
	anim_obj ANIM_OBJ_DAZZLE, 52, 80, $38
	anim_wait 32
	anim_sound 0, 1, SFX_SWEET_SCENT_2
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $35
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $2b
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $39
.fly
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 60, 84, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 60, 72, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 60, 96, $4
	anim_wait 4
	anim_loop 2, .fly
	anim_wait 4
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $0, $40
.settle
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 120, 16, $0
	anim_obj ANIM_OBJ_GLIMMER, 116, 40, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 144, 16, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 108, 16, $0
	anim_obj ANIM_OBJ_GLIMMER, 148, 64, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 132, 16, $0
	anim_wait 6
	anim_loop 3, .settle
	anim_wait 48
	anim_sound 0, 1, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER, 116, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 148, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 132, 56, $0
	anim_wait 24
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 8
	anim_ret

BattleAnim3_PowderDust:
	; Taunt's slot for Powder Dust users: the user beats its wings and blows scales
	; at the target, which gets covered in fiery orange powder that glints like embers
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_2gfx ANIM_GFX_POWDER, ANIM_GFX_SHINE
	; the target shares lines with the wobbling user, so it is kept in place as objects
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
.flap
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $35
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $2b
	anim_wait 8
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $39
	anim_obj ANIM_OBJ_POWDER_SHOOT, 56, 80, $30
	anim_wait 8
	anim_loop 3, .flap
	anim_wait 16
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_clearobjs
	anim_wait 1
.cover
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 116, 16, $0
	anim_wait 4
	anim_obj ANIM_OBJ_POWDER, 148, 16, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 132, 16, $0
	anim_wait 4
	anim_obj ANIM_OBJ_POWDER, 108, 16, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 140, 16, $0
	anim_wait 4
	anim_loop 3, .cover
	anim_wait 40
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 116, 64, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GLIMMER, 148, 36, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GLIMMER, 128, 48, $0
	anim_wait 32
	anim_ret

BattleAnim3_PowderExplosion:
	; Powder Dust going off on the Pokemon that used a Fire move. The blasts are
	; spaced out so that they don't run out of sprites, which would cut them off
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_EXPLOSION, ANIM_GFX_FIRE
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_BURNED, 56, 88, $10
	anim_obj ANIM_OBJ_BURNED, 56, 88, $90
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $4, $10
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 44, 84, $0
	anim_wait 12
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 28, 72, $0
	anim_wait 12
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 60, 92, $0
	anim_wait 12
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 44, 80, $0
	anim_wait 24
	anim_ret

BattleAnim3_ClangorousSoul:
	; Quiver Dance's slot for Clangorous Soul users: golden scales circle the user and
	; clang together, faster and faster, as it darkens from giving up its own HP.
	; They fly off with a last loud clang, then its fighting soul blazes up
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_DRAGON_SCALE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGONBREATH
	anim_2gfx ANIM_GFX_DRAGON_SCALE, ANIM_GFX_CHARGE
	anim_call BattleAnim3_ScalesAppear
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, $1, $40
	anim_call BattleAnim3_ScaleClang
	anim_wait 12
	anim_call BattleAnim3_ScaleClang
	anim_wait 6
	anim_call BattleAnim3_ScaleClang
	anim_call BattleAnim3_ScaleClang
	anim_incbgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING
	anim_wait 1
	anim_call BattleAnim3_ScalesBurst
	anim_wait 16
	anim_clearobjs
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.soul
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_DRAGON_DANCE, 48, 104, $0
	anim_wait 6
	anim_obj ANIM_OBJ_SCALE_RISE, 48, 104, $20
	anim_wait 6
	anim_loop 5, .soul
	anim_wait 16
	anim_cry $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_wait 48
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 8
	anim_ret

BattleAnim3_ClangingScales:
	; Hydro Pump's slot for Clanging Scales users: golden scales circle the user, clang
	; together and fly off as a huge noise, whose waves batter the target
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_DRAGON_SCALE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGONBREATH
	anim_3gfx ANIM_GFX_DRAGON_SCALE, ANIM_GFX_PSYCHIC, ANIM_GFX_HIT
	anim_call BattleAnim3_ScalesAppear
	anim_call BattleAnim3_ScaleClang
	anim_wait 6
	anim_call BattleAnim3_ScaleClang
	anim_wait 6
	anim_call BattleAnim3_ScalesBurst
	anim_sound 63, 0, SFX_BOOMBURST_BLAST
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $3, $0
.waves
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_obj ANIM_OBJ_HYPER_VOICE, 64, 88, $2
	anim_wait 6
	anim_loop 5, .waves
.hit
	; the waves keep coming as they batter the target
	anim_sound 0, 1, SFX_SHARPEN
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 124, 44, $0
	anim_wait 6
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 148, 60, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 6
	anim_loop 2, .hit
	anim_wait 24
	anim_ret

BattleAnim3_ScalesAppear:
	; objects 1-6
	anim_sound 0, 0, SFX_SWORDS_DANCE
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $0
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $b
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $15
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $20
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $2b
	anim_obj ANIM_OBJ_SCALE_ORBIT, 44, 92, $35
	anim_wait 20
	anim_ret

BattleAnim3_ScaleClang:
	anim_sound 0, 0, SFX_SHARPEN
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $6, $2, $0
	anim_wait 10
	anim_ret

BattleAnim3_ScalesBurst:
	anim_sound 0, 0, SFX_SHARPEN
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_incobj 1
	anim_incobj 2
	anim_incobj 3
	anim_incobj 4
	anim_incobj 5
	anim_incobj 6
	anim_ret

BattleAnim3_HydraBlast:
	; Gigaton Hammer's slot for Hydra Blast users: energy gathers at each of the user's
	; three heads, which then fire a beam each in quick succession, and the target burns
	; with Dragon Rage's blue embers. The heads are in different places on Hydreigon's
	; front and back sprites, so each side has its own coordinates.
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_HYDRA_BLAST
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_DRAGON_RAGE
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_BEAM, ANIM_GFX_FIRE
	anim_jumpifenemy .enemy
	anim_call BattleAnim3_HydraBlastGatherPlayer
	anim_call BattleAnim3_HydraBlastFlash
	anim_call BattleAnim3_HydraBlastBeamsPlayer
	; embers flare up all over the target
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 136, 56, $30
	anim_obj ANIM_OBJ_EMBER, 120, 64, $30
	anim_wait 6
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 152, 64, $30
	anim_obj ANIM_OBJ_EMBER, 128, 42, $30
	anim_wait 6
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 146, 44, $30
	anim_obj ANIM_OBJ_EMBER, 136, 68, $30
	anim_wait 6
	anim_jump .done
.enemy
	anim_call BattleAnim3_HydraBlastGatherEnemy
	anim_call BattleAnim3_HydraBlastFlash
	anim_call BattleAnim3_HydraBlastBeamsEnemy
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 136, 78, $30
	anim_obj ANIM_OBJ_EMBER, 120, 88, $30
	anim_wait 6
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 152, 88, $30
	anim_obj ANIM_OBJ_EMBER, 130, 68, $30
	anim_wait 6
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 144, 72, $30
	anim_obj ANIM_OBJ_EMBER, 136, 92, $30
	anim_wait 6
.done
	anim_sound 0, 1, SFX_EMBER
	anim_wait 32
	anim_ret

BattleAnim3_HydraBlastFlash:
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $10
	anim_ret

BattleAnim3_HydraBlastGatherPlayer:
	anim_sound 0, 0, SFX_CHARGE
	anim_obj ANIM_OBJ_ABSORB_CENTER, 70, 90, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 90, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 90, $68
	anim_obj ANIM_OBJ_ABSORB_CENTER, 67, 106, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 67, 106, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 67, 106, $68
	anim_obj ANIM_OBJ_ABSORB_CENTER, 37, 86, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 37, 86, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 37, 86, $68
	anim_wait 37
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 90, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 90, $78
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 67, 106, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 67, 106, $78
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 37, 86, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 37, 86, $78
	anim_wait 37
	anim_ret

BattleAnim3_HydraBlastGatherEnemy:
	anim_sound 0, 0, SFX_CHARGE
	anim_obj ANIM_OBJ_ABSORB_CENTER, 70, 93, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 93, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 93, $68
	anim_obj ANIM_OBJ_ABSORB_CENTER, 32, 89, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 32, 89, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 32, 89, $68
	anim_obj ANIM_OBJ_ABSORB_CENTER, 71, 78, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 71, 78, $48
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 71, 78, $68
	anim_wait 37
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 93, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 70, 93, $78
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 32, 89, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 32, 89, $78
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 71, 78, $58
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 71, 78, $78
	anim_wait 37
	anim_ret

BattleAnim3_HydraBlastBeamsPlayer:
	; the middle head
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 78, 86, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 94, 78, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 110, 70, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 124, 64, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 122, 70, $30
	anim_obj ANIM_OBJ_EMBER, 134, 62, $30
	anim_wait 10
	anim_clearobjs
	; the head in front
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 75, 102, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 91, 94, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 107, 86, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 123, 78, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 137, 72, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 135, 78, $30
	anim_obj ANIM_OBJ_EMBER, 147, 70, $30
	anim_wait 10
	anim_clearobjs
	; the head behind it
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 45, 82, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 61, 74, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 77, 66, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 93, 58, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 109, 50, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 123, 44, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 121, 50, $30
	anim_obj ANIM_OBJ_EMBER, 133, 42, $30
	anim_wait 10
	anim_clearobjs
	anim_ret

BattleAnim3_HydraBlastBeamsEnemy:
	; the middle head
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 76, 99, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 92, 91, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 108, 83, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 124, 75, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 138, 69, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 136, 93, $30
	anim_obj ANIM_OBJ_EMBER, 148, 85, $30
	anim_wait 10
	anim_clearobjs
	; the head on the right
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 40, 99, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 56, 91, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 72, 83, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 88, 75, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 104, 67, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 120, 59, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 134, 53, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 132, 77, $30
	anim_obj ANIM_OBJ_EMBER, 144, 69, $30
	anim_wait 10
	anim_clearobjs
	; the head on the left
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 79, 88, $0
	anim_wait 1
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 95, 80, $0
	anim_wait 1
	anim_obj ANIM_OBJ_BEAM, 111, 72, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 125, 66, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_EMBER, 123, 90, $30
	anim_obj ANIM_OBJ_EMBER, 135, 82, $30
	anim_wait 10
	anim_clearobjs
	anim_ret

BattleAnim3_BulletSeed:
	; Magnitude's slot for Bullet Seed users: each hit fires a quick burst of three
	; seeds in a line, alternating between two heights
	anim_2gfx ANIM_GFX_PLANT, ANIM_GFX_HIT
	anim_jumpif $1, .alternate
	anim_sound 0, 0, SFX_VICEGRIP
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 76, $8
	anim_wait 4
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 70, $8
	anim_wait 4
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 82, $8
	anim_wait 1
	anim_sound 0, 1, SFX_POUND
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 132, 45, $0
	anim_wait 4
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 138, 37, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POUND
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 126, 51, $0
	anim_wait 14
	anim_ret

.alternate
	anim_sound 0, 0, SFX_VICEGRIP
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 82, $8
	anim_wait 4
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 76, $8
	anim_wait 4
	anim_obj ANIM_OBJ_BULLET_SEED, 64, 70, $8
	anim_wait 1
	anim_sound 0, 1, SFX_POUND
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 128, 51, $0
	anim_wait 4
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 134, 43, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POUND
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 140, 37, $0
	anim_wait 14
	anim_ret

BattleAnim3_ScaleShot:
	; Razor Leaf's slot for Scale Shot users: each hit shoots one long, sharp dragon
	; scale, which points at the target, alternating between two spots
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_DRAGON_PULSE
	anim_2gfx ANIM_GFX_SCALE, ANIM_GFX_HIT
	anim_jumpif $1, .alternate
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SCALE_SHOT, 64, 88, $8
	anim_wait 9
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 52, $0
	anim_wait 5
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 142, 44, $0
	anim_wait 14
	anim_ret

.alternate
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SCALE_SHOT, 56, 98, $8
	anim_wait 10
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 62, $0
	anim_wait 5
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 136, 52, $0
	anim_wait 14
	anim_ret

BattleAnim3_MountainGale:
	; Aqua Tail's slot for Mountain Gale users: a mountain of ice rises from the ground,
	; tears loose and flies at the target in a trail of snow, slams into it and breaks
	; into pieces that rain down
	anim_4gfx ANIM_GFX_ICE_PEAK, ANIM_GFX_ROCKS, ANIM_GFX_SMOKE_PUFF, ANIM_GFX_ICE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ICE_PEAK
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SNOW
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SNOW

	; the mountain rises
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $38, $2, $0
	anim_obj ANIM_OBJ_ICE_PEAK, 44, 88, $0
.rise
	anim_sound 0, 0, SFX_STRENGTH
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 26, 110, $0
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 62, 110, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 36, 110, $0
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 52, 110, $0
	anim_wait 5
	anim_loop 5, .rise

	; it tears loose
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_incobj 1
	anim_obj ANIM_OBJ_SHELL_SMASH_DEBRIS, 44, 104, $28
	anim_obj ANIM_OBJ_SHELL_SMASH_DEBRIS, 44, 104, $5c
	anim_obj ANIM_OBJ_SHELL_SMASH_DEBRIS, 44, 104, $10
	anim_obj ANIM_OBJ_SHELL_SMASH_DEBRIS, 44, 104, $9c
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 28, 110, $0
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 60, 110, $0
	anim_wait 6
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 44, 110, $0
	anim_obj ANIM_OBJ_ICE_PEAK_SNOW, 36, 110, $0
	anim_wait 6

	; it flies, followed by snow and ice
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLIZZARD, 56, 96, $63
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 36, 68, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 38, 86, $0
	anim_wait 3
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 44, 67, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 46, 85, $0
	anim_wait 3
	anim_obj ANIM_OBJ_BLIZZARD, 40, 76, $65
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 54, 65, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 56, 83, $0
	anim_wait 3
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLIZZARD, 56, 100, $65
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 66, 62, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 68, 80, $0
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 80, 55, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 82, 73, $0
	anim_wait 2
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 96, 47, $0
	anim_wait 1
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 112, 39, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 114, 57, $0
	anim_wait 1

	; it slams into the target
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $4, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 110, 62, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 146, 62, $0
	anim_wait 4
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 118, 68, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 138, 68, $0
	anim_wait 4
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 106, 56, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 150, 56, $0
	anim_wait 6
	anim_clearobjs

	; it breaks apart
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_ICE_PEAK_PIECE, 128, 46, $0
	anim_obj ANIM_OBJ_ICE_PEAK_PIECE, 128, 46, $1
	anim_obj ANIM_OBJ_ICE_PEAK_PIECE, 128, 46, $2
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 56, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 56, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 56, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 56, $9c
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 128, 56, $0
	anim_wait 6
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 114, 48, $0
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 142, 48, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 64, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 64, $9c
	anim_wait 8

	; ice and snow rain down
.shards
	anim_sound 0, 1, SFX_STRENGTH
	anim_obj ANIM_OBJ_BIG_ICE_CHUNK,  15, 0,   8, 4, $30
	anim_wait 4
	anim_obj ANIM_OBJ_SNOW_FALL, 114, 20, $10
	anim_obj ANIM_OBJ_SMALL_ICE_CHUNK, -13, 0,   8, 4, $30
	anim_wait 4
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_SMALL_ICE_CHUNK,  16, 0,   8, 0, $40
	anim_wait 4
	anim_obj ANIM_OBJ_SNOW_FALL, 146, 20, $10
	anim_wait 4
	anim_loop 2, .shards
	anim_wait 48
	anim_ret

BattleAnim3_GravelStorm:
	; Venoshock's slot for Gravel Storm users: a sandstorm sweeps gravel into the
	; target and whirls it around, then the stones burst apart. If this sets Stealth
	; Rock, BattleAnim2_StealthRock plays after the damage.
	anim_3gfx ANIM_GFX_ROCKS, ANIM_GFX_WIND, ANIM_GFX_POWDER
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $80, $2, $0
	anim_sound 0, 1, SFX_RAZOR_WIND
	; just one, since more would leave too few sprites for the stones
	anim_obj ANIM_OBJ_SANDSTORM, 88, 0, $0
	anim_wait 12
.gravel
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GRAVEL, 48, 84, $6
	anim_wait 3
	anim_obj ANIM_OBJ_GRAVEL_STONE, 40, 104, $6
	anim_wait 3
	anim_sound 6, 2, SFX_STRENGTH
	anim_obj ANIM_OBJ_GRAVEL, 56, 96, $6
	anim_wait 3
	anim_obj ANIM_OBJ_GRAVEL_STONE, 40, 72, $6
	anim_wait 3
	anim_loop 5, .gravel
	anim_wait 8
.storm
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GUST, -15, 0,   9, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_STRENGTH
	anim_obj ANIM_OBJ_GRAVEL_SWIRL, -15, 0,   9, 0, $0
	anim_wait 5
	anim_loop 3, .storm
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_wait 16
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_wait 16
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $28
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $10
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $50
	anim_wait 32
	anim_ret

BattleAnim3_HeadlongRush:
	; Head Smash's slot for Headlong Rush users: the user paws at the ground, kicking up
	; dirt, then charges faster and faster in a trail of dust and rams the target with
	; its whole body, breaking up the ground
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_BROWN
	anim_1gfx ANIM_GFX_SAND
	anim_bgeffect ANIM_BG_SHAKE_MON_X, $0, BG_EFFECT_USER, $2
.paw
	anim_sound 0, 0, SFX_STOMP
	anim_obj ANIM_OBJ_DIG_SAND, 56, 104, $0
	anim_wait 8
	anim_sound 0, 0, SFX_MENU
	anim_obj ANIM_OBJ_DIG_SAND, 40, 104, $0
	anim_wait 8
	anim_loop 3, .paw
	anim_incbgeffect ANIM_BG_SHAKE_MON_X
	anim_wait 8
	anim_clearobjs

	; the charge, with U-turn's blur
	anim_2gfx ANIM_GFX_U_TURN, ANIM_GFX_SMOKE_PUFF
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BROWN_BLUR
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BROWN
	anim_bgeffect ANIM_BG_HIDE_MON, $0, BG_EFFECT_USER, $0
	anim_sound 6, 2, SFX_THROW_BALL
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 40, 96, $0
	anim_obj ANIM_OBJ_BLUR_DIAGONAL, 56, 96, $15
	anim_wait 4
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 56, 92, $0
	anim_wait 4
	anim_sound 0, 1, SFX_STOMP
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 74, 84, $0
	anim_wait 4
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 92, 76, $0
	anim_wait 4
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_ROCKS

	; the crash
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GRAY
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $3, $0
	; a deep boom; don't play another sound too soon, since that would cut it off
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 60, $d0
	anim_wait 8
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 128, 44, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $20, $3, $0
.quake
	anim_sound 63, 1, SFX_SPARK
	anim_wait 12
	anim_loop 3, .quake
	anim_wait 8
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 16
	anim_ret

BattleAnim3_MyceliumTrap:
	; Sticky Web's slot for Mycelium Trap users: mushrooms are thrown at the target's
	; feet, where they pulse and give off spores, and then they absorb its HP
	anim_3gfx ANIM_GFX_TRAP_MUSHROOM, ANIM_GFX_CHARGE, ANIM_GFX_POWDER
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_TRAP_MUSHROOM_THROWN, 48, 88, $20
	anim_wait 8
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_TRAP_MUSHROOM_THROWN, 48, 88, $30
	anim_wait 8
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_TRAP_MUSHROOM_THROWN, 48, 88, $28
	anim_wait 40
	anim_sound 0, 1, SFX_SWEET_SCENT_2
	anim_obj ANIM_OBJ_TRAP_SPORES, 132, 64, $35
	anim_obj ANIM_OBJ_TRAP_SPORES, 132, 64, $2b
	anim_obj ANIM_OBJ_TRAP_SPORES, 132, 64, $39
	anim_obj ANIM_OBJ_TRAP_SPORES, 132, 64, $27
	anim_wait 40
	anim_call BattleAnimSub3_MushroomAbsorb
	anim_wait 32
	anim_ret

BattleAnim3_MyceliumTrapAbsorb:
	; Mycelium Trap absorbing HP: the mushrooms at the feet of the target of this
	; animation send its HP over to the other side
	anim_2gfx ANIM_GFX_TRAP_MUSHROOM, ANIM_GFX_CHARGE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_sound 0, 1, SFX_SWEET_SCENT_2
	anim_obj ANIM_OBJ_TRAP_MUSHROOM, 112, 68, $0
	anim_wait 5
	anim_obj ANIM_OBJ_TRAP_MUSHROOM, 152, 68, $0
	anim_wait 5
	anim_obj ANIM_OBJ_TRAP_MUSHROOM, 132, 72, $0
	anim_wait 16
	anim_call BattleAnimSub3_MushroomAbsorb
	anim_wait 32
	anim_ret

BattleAnimSub3_MushroomAbsorb:
.loop
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 8
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 8
	anim_loop 3, .loop
	anim_ret

BattleAnim3_Pluck:
	; Bug Bite's slot for Pluck users: the same flurry as Bug Bite, then feathers and
	; debris burst loose from the target
	anim_2gfx ANIM_GFX_ROCKS, ANIM_GFX_HIT
	; keep the user in place as objects, since it shares lines with the target
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $1, $0
	anim_wait 6
.loop
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 140, 44, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $5c
	anim_wait 4
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 124, 60, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $d0
	anim_wait 4
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 140, 60, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $e8
	anim_wait 4
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_SMALL_YFIX, 124, 44, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $50
	anim_wait 4
	anim_loop 3, .loop
	anim_wait 6
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 4
	anim_clearobjs
	anim_wait 1
	; loading all three graphics at once would overwrite the font
	anim_2gfx ANIM_GFX_ROCKS, ANIM_GFX_MISC
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $50
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $26
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $3a
	anim_wait 4
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $20
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $0
	anim_wait 48
	anim_ret

BattleAnim3_BanefulBunker:
	; Minimize's slot for Baneful Bunker users: a poison purple shield closes around the
	; user, venomous spines spring out of it towards the target and poison bubbles up
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_SPELL_WARD, ANIM_GFX_HORN, ANIM_GFX_POISON
	anim_sound 0, 0, SFX_PROTECT
	anim_obj ANIM_OBJ_SPELL_WARD_HEX, 48, 88, $0
	anim_wait 24
	anim_sound 0, 0, SFX_POISON_STING
	anim_obj ANIM_OBJ_LARGE_STUCK_NEEDLE, 76, 66, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POISON_STING
	anim_obj ANIM_OBJ_LARGE_STUCK_NEEDLE, 58, 52, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POISON_STING
	anim_obj ANIM_OBJ_LARGE_STUCK_NEEDLE, 84, 86, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, $1, $40
.bubbles
	anim_sound 0, 0, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 32, 104, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SLUDGE, 64, 104, $0
	anim_wait 8
	anim_sound 0, 0, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 48, 104, $0
	anim_wait 8
	anim_loop 2, .bubbles
	anim_wait 24
	anim_incbgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING
	anim_wait 8
	anim_ret

BattleAnim3_ShellTrapSet:
	; at the start of the turn: the user's shell heats up
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_1gfx ANIM_GFX_FIRE
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 0, 0, SFX_SHARPEN
	anim_wait 12
.embers
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 32, 104, $0
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 64, 104, $0
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 48, 104, $0
	anim_wait 6
	anim_loop 3, .embers
	anim_wait 16
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 8
	anim_ret

BattleAnim3_ShellTrap:
	; Counter's slot for Shell Trap users: the user's shell blows up in a ring of fire,
	; and the blast reaches the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 0, SFX_OUTRAGE
	anim_wait 32
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 48, 88, $0
	anim_wait 12
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $4, $10
.ring
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $10
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 48, 88, $38
	anim_wait 14
	anim_clearobjs
	anim_loop 2, .ring
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 124, 60, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 148, 40, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, 136, 52, $0
	anim_wait 24
	anim_ret

BattleAnim3_Defog:
	; Minimize's slot for Defog users: fog gathers around the target, then a wind from
	; the user sweeps it away and a gust slams into the target
	anim_4gfx ANIM_GFX_HAZE, ANIM_GFX_SPEED, ANIM_GFX_WIND, ANIM_GFX_HIT
	anim_sound 0, 1, SFX_SURF
.fog
	anim_obj ANIM_OBJ_ICE_SHARD_MIST, 132, 40, $0
	anim_wait 8
	anim_loop 4, .fog
	anim_wait 24
	anim_clearobjs
	anim_wait 1
.wind
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 76, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_wait 4
	anim_loop 4, .wind
.gust
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GUST, -15, 0,   9, 0, $0
	anim_wait 6
	anim_loop 5, .gust
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TACKLE
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_wait 6
	anim_sound 0, 1, SFX_TACKLE
	anim_obj ANIM_OBJ_HIT_YFIX, 146, 64, $0
	anim_wait 32
	anim_ret

BattleAnim3_DragonHammer:
	; Drill Peck's slot for Dragon Hammer users: dragon energy swirls up around the
	; user, then its body swings down like a hammer: a streak of hits falls from
	; above, the target is flattened, and shards of dragon energy fly off
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGONBREATH
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_DRAGONBREATH
	anim_1gfx ANIM_GFX_CHARGE
.gather
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_DRAGON_DANCE, 48, 104, $0
	anim_wait 8
	anim_loop 4, .gather
	anim_wait 32
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_battlergfx_2row

	; the swing
	anim_sound 3, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 00, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 12, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 24, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 36, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 48, $0
	anim_wait 2
	anim_clearobjs

	; the impact
	; the user shares a row with the squashed lines, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_USER, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $3
	anim_clearopponenthud ; the HUD shares the squashed lines; it comes back after the animation
	anim_bgeffect ANIM_BG_SQUASH_MON, $0, BG_EFFECT_TARGET, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $d0
	anim_wait 40
	anim_incbgeffect ANIM_BG_SQUASH_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_ret

BattleAnim3_DragonTail:
	; High Jump Kick's slot for Dragon Tail users: dragon energy gathers around the
	; user, then it sways and slams its glowing tail into the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGONBREATH
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DRAGONBREATH
	anim_1gfx ANIM_GFX_CHARGE
.gather
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_DRAGON_DANCE, 48, 104, $0
	anim_wait 8
	anim_loop 3, .gather
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_BIG_WHIP, ANIM_GFX_HIT
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_wait 16
	; the tail swings
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 2
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 12
	; it knocks the target back
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 24
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_ret

BattleAnim3_MortalSpin:
	; Wrap's slot for Mortal Spin users: a purple whirl spins around the user, flinging
	; poison, then strikes the target, and poison bubbles up from it. The user's sprite
	; stays still.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_3gfx ANIM_GFX_WIND, ANIM_GFX_HIT, ANIM_GFX_POISON
.whirl
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 44, 96, $e8
	anim_wait 4
	anim_obj ANIM_OBJ_RAPID_SPIN, 44, 112, $0
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 44, 96, $50
	anim_wait 4
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 44, 96, $5c
	anim_wait 4
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 44, 96, $d0
	anim_wait 4
	anim_loop 4, .whirl
	anim_wait 16
	anim_clearobjs ; make room for the sprites of the impact
	; the whirl moves on to the target
.strike
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_RAPID_SPIN, 136, 72, $0
	anim_wait 3
	anim_loop 4, .strike
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_HIT_YFIX, 126, 44, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_HIT_YFIX, 144, 60, $0
	anim_wait 12
	; the poison sets in
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 132, 72, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SLUDGE, 116, 72, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, 148, 72, $0
	anim_wait 40
	anim_ret

BattleAnim3_SacredSword:
	; Rage's slot for Sacred Sword users: light gathers into a golden sword over the
	; glowing user, which lunges and crosses the target with one huge golden slash
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_DRAGON_SCALE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_2gfx ANIM_GFX_LONGSWORD, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, BG_EFFECT_USER, $40
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_GLIMMER, 56, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 88, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 60, 96, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 86, 98, $0
	anim_wait 12
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_LONGSWORD, 72, 82, LONGSWORD_FRAME
	anim_wait 10
	anim_obj ANIM_OBJ_LONGSWORD_GLINT, 72, 63, $0
	anim_wait 22
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_clearobjs
	anim_wait 1 ; let the sword disappear before its graphics are replaced
	anim_1gfx ANIM_GFX_VIKING_CLEAVE
	anim_battlergfx_2row
	; the lunge; the target shares a row with the user, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_TARGET, $0
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_clearobjs
	anim_wait 1
	; the slash leaves a thin line of light, and lands a beat later
	anim_bgp $1b
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_VIKING_CLEAVE, 132, 46, VIKING_CLEAVE_FRAME
	anim_wait 28
	anim_bgp $e4
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_wait 40
	anim_ret

BattleAnim3_DragonRush:
	; Dizzy Punch's slot for Dragon Rush users: Dragon Rage's blue fire flares up around
	; the user, then it flies at the target like in U-turn, leaving a trail of flames,
	; and the target is engulfed in a burst of the same fire
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DRAGON_RAGE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGON_RAGE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_DRAGON_BLUR
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, BG_EFFECT_USER, $20
	anim_sound 0, 0, SFX_OUTRAGE
.flare
	anim_obj ANIM_OBJ_FLARE_BLITZ, 44, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 36, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 52, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 28, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 60, 108, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 20, 108, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 68, 108, $8
	anim_wait 2
	anim_loop 3, .flare
	anim_wait 16
	anim_incbgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING
	anim_wait 1
	; the rush
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_bgeffect ANIM_BG_HIDE_MON, $0, BG_EFFECT_USER, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 24, 88, $2
	anim_obj ANIM_OBJ_SPEED_LINE, 32, 88, $1
	anim_obj ANIM_OBJ_SPEED_LINE, 40, 88, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 48, 88, $80
	anim_obj ANIM_OBJ_SPEED_LINE, 56, 88, $81
	anim_obj ANIM_OBJ_SPEED_LINE, 64, 88, $82
	anim_wait 12
	anim_2gfx ANIM_GFX_U_TURN, ANIM_GFX_FIRE
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLUR_DIAGONAL, 64, 92, $14
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 64, 92, $4
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 76, 86, $4
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 88, 80, $4
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 100, 74, $4
	anim_wait 2
	anim_obj ANIM_OBJ_FLARE_BLITZ, 112, 68, $4
	anim_wait 2
	anim_clearobjs
	anim_wait 1
	; the impact
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_HIT
	anim_wait 1
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 6
	anim_sound 0, 1, SFX_OUTRAGE
	; it only fans out upward, to stay clear of the text box
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_wait 1
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_wait 1
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $24
	anim_wait 1
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $3c
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $2c
	anim_wait 1
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $34
	anim_wait 28
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 16
	anim_ret

BattleAnim3_SupercellSlam:
	; High Jump Kick's slot for Supercell Slam users: the user charges itself with
	; electricity, then flies at the target like in U-turn, as a bolt trailing sparks,
	; and slams into it with a thunderclap
	anim_jumpif $0, .slam
	; it missed, and the user hurts itself
	anim_1gfx ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $2, $0
	anim_wait 16
	anim_sound 0, 0, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_HIT, 44, 88, $0
	anim_wait 16
	anim_ret

.slam
	anim_2gfx ANIM_GFX_LIGHTNING, ANIM_GFX_SPEED
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ELECTRIC_BLUR
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 48, 88, $0
	anim_wait 8
.charge
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 48, 88, $5c
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 40, 80, $e8
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 56, 80, $d0
	anim_wait 4
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 48, 92, $50
	anim_wait 4
	anim_loop 2, .charge
	anim_wait 16
	anim_clearobjs
	anim_wait 1
	; the flight
	anim_sound 6, 2, SFX_THROW_BALL
	anim_bgeffect ANIM_BG_HIDE_MON, $0, BG_EFFECT_USER, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 24, 88, $2
	anim_obj ANIM_OBJ_SPEED_LINE, 32, 88, $1
	anim_obj ANIM_OBJ_SPEED_LINE, 40, 88, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 48, 88, $80
	anim_obj ANIM_OBJ_SPEED_LINE, 56, 88, $81
	anim_obj ANIM_OBJ_SPEED_LINE, 64, 88, $82
	anim_wait 12
	anim_2gfx ANIM_GFX_U_TURN, ANIM_GFX_LIGHTNING
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_BLUR_DIAGONAL, 64, 92, $14
	anim_wait 2
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 68, 88, $5c
	anim_wait 2
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 84, 80, $d0
	anim_wait 2
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 100, 72, $e8
	anim_wait 2
	anim_obj ANIM_OBJ_VOLT_SWITCH_SPARKS, 116, 64, $50
	anim_wait 2
	anim_clearobjs
	anim_wait 1
	; the slam
	anim_2gfx ANIM_GFX_LIGHTNING, ANIM_GFX_HIT
	anim_wait 1
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER3, 120, 68, $0
	anim_wait 6
	anim_obj ANIM_OBJ_THUNDER2, 152, 68, $0
	anim_wait 6
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 16
	anim_ret

BattleAnim3_IronTail:
	; The user turns to steel, then cracks its tail across the target like Poison Tail
	anim_1gfx ANIM_GFX_REFLECT
	anim_obp0 $0
	anim_sound 0, 0, SFX_RAGE
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_METALLIC
	anim_sound 0, 0, SFX_SHINE
	anim_wait 8
	anim_obj ANIM_OBJ_HARDEN, 48, 84, $0
	anim_wait 32
	anim_obj ANIM_OBJ_HARDEN, 48, 84, $0
	anim_wait 64
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_DEFAULT
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_METALLIC
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_METALLIC
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_METALLIC
	anim_2gfx ANIM_GFX_BIG_WHIP, ANIM_GFX_WHIP
	anim_obp0 $e4 ; silver instead of white
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_wait 16
	; the tail strikes
	anim_sound 0, 0, SFX_CUT
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 2
	anim_obj ANIM_OBJ_PUNISHMENT, 96, 245, $0c
	anim_wait 12
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_VINE_WHIP2, 116, 48, $80
	anim_wait 6
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_VINE_WHIP1, 128, 54, $0
	anim_wait 6
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_wait 1
	; the sway needs the target's feet as sprites, whose tiles the impact takes over
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_clearobjs
	anim_wait 1
	anim_resetobp0
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_ROCKS
	; and hits as hard as Head Smash, with shards of steel for rocks
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $5, $10
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $9c
	anim_wait 8
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 56, $50
	anim_wait 36
	anim_ret

BattleAnim3_TerrainPulse:
	; Water Pulse's slot for Terrain Pulse users: the user draws in the force of nature
	; and sends a pulse through the earth. Vines, leaves and flowers burst out of the
	; ground along its way until the terrain itself erupts under the target.
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ABSORB
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_PLANT, ANIM_GFX_PETALS
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $30, $1, $0
.gather
	anim_sound 0, 0, SFX_STRENGTH
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $0
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $10
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $20
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $30
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 44, 92, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 44, 92, $e8
	anim_wait 8
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $8
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $18
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $28
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 96, $38
	anim_wait 8
	anim_loop 2, .gather
	anim_wait 16
	anim_clearobjs
	anim_wait 1
	anim_4gfx ANIM_GFX_DRUM_ROOT, ANIM_GFX_ROCKS, ANIM_GFX_PLANT, ANIM_GFX_FLOWER
	; the pulse runs through the ground
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 0, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EARTH_VINE, 72, 106, $2
	anim_obj ANIM_OBJ_EARTH_FLOWER, 72, 98, $5c
	anim_obj ANIM_OBJ_EARTH_LEAF, 72, 98, $e8
	anim_obj ANIM_OBJ_EARTH_LEAF, 72, 98, $10
	anim_wait 10
	anim_sound 6, 2, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EARTH_VINE, 90, 96, $82
	anim_obj ANIM_OBJ_EARTH_LEAF, 90, 88, $5c
	anim_obj ANIM_OBJ_EARTH_LEAF, 90, 88, $d0
	anim_obj ANIM_OBJ_EARTH_FLOWER, 90, 88, $e8
	anim_wait 10
	anim_sound 6, 2, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EARTH_VINE, 108, 84, $3
	anim_obj ANIM_OBJ_EARTH_FLOWER, 108, 76, $5c
	anim_obj ANIM_OBJ_EARTH_LEAF, 108, 76, $e8
	anim_obj ANIM_OBJ_EARTH_LEAF, 108, 76, $10
	anim_wait 12
	; and the terrain erupts
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $4, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_EARTH_VINE, 122, 72, $4
	anim_obj ANIM_OBJ_EARTH_VINE, 152, 72, $84
	anim_obj ANIM_OBJ_EARTH_VINE, 137, 74, $5
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 72, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 72, $e8
	anim_wait 10
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $28
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $5c
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $9c
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $e8
	anim_wait 16
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EARTH_FLOWER, 136, 72, $28
	anim_obj ANIM_OBJ_EARTH_FLOWER, 136, 72, $e8
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $10
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $5c
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $90
	anim_obj ANIM_OBJ_EARTH_LEAF, 136, 72, $d0
	anim_wait 10
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_EARTH_FLOWER, 136, 72, $50
	anim_obj ANIM_OBJ_EARTH_FLOWER, 136, 72, $9c
	anim_wait 8
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $e8
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $9c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $d0
	anim_wait 56
	anim_ret

BattleAnim3_RageFist:
	; Wild Charge's slot for Rage Fist users: ghostly fire gathers around the user as its rage
	; builds up in the dark, then blazing fists rain down on the target, and a last huge
	; punch blows up in ghost fire
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_bgeffect ANIM_BG_SHAKE_MON_X, $0, BG_EFFECT_USER, $2
	anim_sound 0, 0, SFX_RAGE
.rage
	anim_obj ANIM_OBJ_BURNED, 28, 96, $10
	anim_obj ANIM_OBJ_BURNED, 60, 96, $90
	anim_wait 8
	anim_loop 6, .rage
	anim_incbgeffect ANIM_BG_SHAKE_MON_X
	anim_wait 12
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 28

	; the flurry
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $24, $1, $0
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 120, 44, $0
	anim_obj ANIM_OBJ_BURNED, 120, 48, $10
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 148, 60, $0
	anim_obj ANIM_OBJ_BURNED, 148, 64, $90
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 144, 38, $0
	anim_obj ANIM_OBJ_BURNED, 144, 42, $10
	anim_wait 7
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 122, 62, $0
	anim_obj ANIM_OBJ_BURNED, 122, 66, $90
	anim_wait 16

	; the last punch
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_obj ANIM_OBJ_LONG_PUNCH, 136, 52, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
.blaze
	anim_obj ANIM_OBJ_BURNED, 116, 56, $10
	anim_obj ANIM_OBJ_BURNED, 152, 56, $90
	anim_wait 7
	anim_loop 5, .blaze
	anim_wait 24
	anim_bgp $e4
	anim_wait 8
	anim_ret
