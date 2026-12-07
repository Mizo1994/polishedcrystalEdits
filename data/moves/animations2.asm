; Second battle animation bank. Scripts here cannot call helpers in
; "Battle Animations" (calls store a bank-less address), so the few helpers
; they need are duplicated below. Pointer-table entries use fardw2.

BattleAnim2_IronDefense: ; from Pokemon Coral
	anim_1gfx ANIM_GFX_REFLECT
	anim_call BattleAnim2_TargetObj_1Row
.loop
	anim_bgp $90
	anim_sound 0, 0, SFX_FORESIGHT
	anim_obj ANIM_OBJ_HARDEN,   6, 0,  10, 4, $0
	anim_wait 6
	anim_bgp $f8
	anim_wait 6
	anim_loop 5, .loop
	anim_wait 6
	anim_call BattleAnim2_ShowMon_0
	anim_ret

BattleAnim2_AcidArmor:
	anim_1gfx ANIM_GFX_HIT
	anim_call BattleAnim2_TargetObj_2Row
	anim_bgeffect ANIM_BG_ACID_ARMOR, $0, $1, $8
	anim_sound 0, 0, SFX_MEGA_PUNCH
	anim_wait 64
	anim_incbgeffect ANIM_BG_ACID_ARMOR
	anim_call BattleAnim2_ShowMon_0
	anim_ret

BattleAnim2_HeadSmash: ; ported from Polished Crystal 10bit-moves (uses only existing graphics)
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_GRAY
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_sound 0, 1, SFX_HEADBUTT
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_clearobjs
	anim_wait 1
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $4, $10
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 128, 56, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 138, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $9c
	anim_wait 6
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 128, 56, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $50
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $dc
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $90
	anim_wait 32
	anim_ret

BattleAnim2_FellStinger:
	; Wind-up jab, slow white needle, a hit-stop, a short white flash and
	; spark on impact, then the target is tinted purple and wobbles while the
	; needle stays stuck in it. No screen-wide palette swap.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GLOW_LUSTER
	anim_2gfx ANIM_GFX_HORN, ANIM_GFX_HIT
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 6
	anim_sound 0, 1, SFX_POISON_STING
	anim_obj ANIM_OBJ_MEDIUM_HORN, 64, 92, $12
	anim_wait 35
	; hit-stop: needle frozen in the target for a moment
	anim_obj ANIM_OBJ_STUCK_NEEDLE, 132, 58, $0
	anim_wait 4
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $8
	anim_obj ANIM_OBJ_HIT_SMALL, -15, 0, 7, 0, $0
	anim_wait 8
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_SHADOW_BALL
	anim_bgeffect ANIM_BG_NIGHT_SHADE, $0, $0, $8
	anim_wait 30
	anim_incbgeffect ANIM_BG_NIGHT_SHADE
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 8
	anim_call BattleAnim2_ShowMon_0
	anim_ret

; Helper copies (see BattleAnim_ShowMon_0/1, BattleAnim_UserObj_2Row, BattleAnim_TargetObj_*Row)
BattleAnim2_UserObj_2Row:
	anim_battlergfx_1row
	anim_bgeffect ANIM_BG_BATTLEROBJ_2ROW, $0, $1, $0
	anim_wait 4
	anim_ret

BattleAnim2_ShowMon_1:
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 4
	anim_incobj 1
	anim_wait 1
	anim_ret

BattleAnim2_ShowMon_0:
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_incobj 1
	anim_wait 1
	anim_ret

BattleAnim2_TargetObj_1Row:
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_ret

BattleAnim2_TargetObj_2Row:
	anim_battlergfx_1row
	anim_bgeffect ANIM_BG_BATTLEROBJ_2ROW, $0, $0, $0
	anim_wait 6
	anim_ret
