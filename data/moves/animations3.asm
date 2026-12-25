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

BattleAnim3_ShellSideArm:
	; Strange Steam's slot for Shell Side Arm users: poison bubbles out of the shell on
	; the user's arm, which then fires it at the target like a cannon
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PAYBACK
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_POISON, ANIM_GFX_WATER_BALL, ANIM_GFX_SMOKE_PUFF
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
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 40, 88, $0
	anim_obj ANIM_OBJ_HYDRO_PUMP_SHOT, 44, 96, $4
	anim_wait 4
	anim_obj ANIM_OBJ_OCTAZOOKA_SMOKE, 48, 80, $0
.shoot
	anim_obj ANIM_OBJ_MUD_SHOT, 44, 96, $4
	anim_wait 4
	anim_loop 4, .shoot
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $4, $0
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, BG_EFFECT_TARGET, $40
	anim_sound 0, 1, SFX_BUBBLE_BEAM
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
