; Move animations for the third animation bank. Use fardw3 for their pointers, and
; only anim_call animations in this file.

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
	; Solar Beam's slot for Solar Blade users: it charges the same way, then raises a
	; huge blade of sunlight and cuts through the target with it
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
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SOLAR_BLADE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SOLAR_BLADE
	anim_4gfx ANIM_GFX_SOLAR_BLADE, ANIM_GFX_SOLAR_BLADE_TIP, ANIM_GFX_CUT, ANIM_GFX_PLANT
	; the blade grows out of the user's hand
	anim_bgp $1b
	anim_sound 0, 0, SFX_WARP_TO
	anim_obj ANIM_OBJ_SOLAR_BLADE, 60, 80, $0
	anim_wait 8
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SOLAR_BLADE_TIP, 92, 48, $0
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_wait 36
	anim_clearobjs
	; and sweeps through the target
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SOLAR_BLADE_SWING, 60, 80, $0
	anim_obj ANIM_OBJ_SOLAR_BLADE_TIP_SWING, 92, 48, $0
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 154, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 36, $0
	anim_wait 6
	anim_bgp $e4
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 44, $dc
	anim_wait 56
	anim_ret
