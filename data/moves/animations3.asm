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
