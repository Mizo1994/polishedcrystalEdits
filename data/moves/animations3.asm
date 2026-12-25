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
