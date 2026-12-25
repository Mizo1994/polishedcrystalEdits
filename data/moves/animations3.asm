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

BattleAnim3_GlaiveRush:
	; Close Combat's slot for Glaive Rush users: wreathed in icy dragon fire, the user
	; rushes straight at the target, leading with the great blade on its back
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

	; the rush
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_GLAIVE, ANIM_GFX_FIRE
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_bgeffect ANIM_BG_RUSH, $0, BG_EFFECT_USER, $0
	anim_obj ANIM_OBJ_GLAIVE, 72, 92, $0
	anim_wait RUSH_WINDUP + 2
	anim_sound 0, 1, SFX_OUTRAGE
	anim_obj ANIM_OBJ_FLARE_BLITZ, 60, 104, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 78, 95, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 96, 86, $6
	anim_wait 3
	anim_obj ANIM_OBJ_FLARE_BLITZ, 114, 77, $6
	anim_wait 3

	; the blade strikes
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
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
	; the user has to be back before the target's feet are, since they share lines
	anim_incobj 23 ; the blade, after 21 flames and the target's feet
	anim_incbgeffect ANIM_BG_RUSH
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 4
	anim_clearobjs
	anim_wait 8
	anim_ret
