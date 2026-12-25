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

BattleAnim3_GravApple:
	; Bonemerang's slot for Grav Apple users: a huge apple plummets onto the target,
	; shaking the ground, and bursts into juice and leaves
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED_APPLE
	anim_1gfx ANIM_GFX_APPLE
	anim_sound 0, 1, SFX_JUMP_OVER_LEDGE
	anim_obj ANIM_OBJ_GRAV_APPLE, 136, -16, 72
	anim_wait 25
	; it lands
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $20, $3, $20
	anim_wait 10
	anim_clearobjs
	anim_wait 1
	; it bursts
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GASTRO_ACID
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ABSORB
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_PLANT, ANIM_GFX_POISON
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
	anim_wait 6
	anim_sound 0, 1, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $58
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $ec
	anim_obj ANIM_OBJ_INK_SPLASH, 136, 56, $cc
	anim_wait 48
	anim_ret

BattleAnim3_AppleAcid:
	; Earth Power's slot for Apple Acid users: tart apples fly at the target and burst
	; into acid, which runs down it
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_TART_APPLE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GASTRO_ACID
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GASTRO_ACID
	anim_3gfx ANIM_GFX_TART_APPLE, ANIM_GFX_POISON, ANIM_GFX_ACID_DRIP
.throw
	anim_sound 6, 2, SFX_THROW_BALL
	anim_obj ANIM_OBJ_TART_APPLE, 64, 92, $10
	anim_wait 12
	anim_loop 3, .throw
	anim_call .Splash
	anim_wait 6
	anim_call .Splash
	anim_wait 6
	anim_call .Splash
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_GASTRO_ACID
	anim_sound 0, 1, SFX_CORRODE
	anim_call .Drip
	anim_call .Drip
	anim_call .Drip
	anim_wait 32
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 4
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
