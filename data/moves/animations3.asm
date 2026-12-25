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
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 68, 84, $5c
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 84, 76, $e8
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 84, 76, $50
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 100, 68, $d0
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 100, 68, $5c
	anim_wait 3
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 116, 60, $e8
	anim_obj ANIM_OBJ_GUNK_SHOT_BUBBLES, 116, 60, $50
	anim_wait 3
	; and hit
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
