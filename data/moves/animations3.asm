; Battle animations that don't fit in "Battle Animations" or "Battle Animations 2".
; Subroutines called from here must be here too.

BattleAnim3_GlaiveRush:
	; Close Combat's slot for Glaive Rush users: wreathed in icy dragon fire, the user
	; leaps out of sight, then the great blade on its back comes down on the target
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

	; the leap
	anim_1gfx ANIM_GFX_U_TURN ; too big to load along with the blade
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_wait 4
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLUR_VERTICAL_UP, 48, 84, $30
	anim_wait 24
	anim_clearobjs
	anim_wait 1

	; the blade comes down
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_GLAIVE, ANIM_GFX_FIRE
	anim_sound 0, 1, SFX_WHIRLWIND
	anim_obj ANIM_OBJ_GLAIVE, 136, 48, $0
	anim_wait 16
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $30, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $38
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $28
	anim_wait 6
	anim_sound 0, 1, SFX_OUTRAGE
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $34
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $2c
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $4
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 64, $1c
	anim_wait 32
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 16
	anim_ret
