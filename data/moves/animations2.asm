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

BattleAnim2_GigatonHammer:
	; The user glints like polished steel, then a giant hammer swings down onto
	; the target: a streak of hits falls from above, the screen flashes and
	; shakes, the target is flattened, and steel shards fly off
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_GRAY
	anim_3gfx ANIM_GFX_REFLECT, ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_battlergfx_2row
	anim_obp0 $0
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_METALLIC
	anim_sound 0, 0, SFX_SHINE
	anim_wait 8
	anim_obj ANIM_OBJ_HARDEN,   6, 0,  10, 4, $0
	anim_wait 32
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_DEFAULT
	anim_resetobp0
	anim_sound 3, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 00, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 08, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 16, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 24, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 32, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 40, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 48, $0
	anim_wait 2
	anim_clearobjs
	; the user shares a row with the squashed lines, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_USER, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $3
	anim_clearopponenthud ; the HUD shares the squashed lines; it comes back after the animation
	anim_bgeffect ANIM_BG_SQUASH_MON, $0, BG_EFFECT_TARGET, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $d0
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $50
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $dc
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $90
	anim_wait 40
	anim_incbgeffect ANIM_BG_SQUASH_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_ret

BattleAnim2_MeteorAssault:
	; Wish's starry sky, then Close Combat's flurry of blows, with shooting
	; stars streaking past instead of Agility's wind
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_COSMIC
	anim_3gfx ANIM_GFX_STARS, ANIM_GFX_COSMIC_POWER, ANIM_GFX_HIT
	anim_clearopponenthud
	anim_bgp $1b
	anim_obj ANIM_OBJ_COSMIC_POWER_BG, 61, 79, $30
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 24, $10
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 48, $2
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 88, $8
	anim_wait 4
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 32, $6
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 56, $c
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 80, $4
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $2, $0
.loop
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_PUNCH, 148, 56, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 56, $0
	anim_wait 2
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_PUNCH, 122, 34, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 122, 34, $0
	anim_wait 2
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 40, $a
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_PUNCH, 132, 64, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 132, 64, $0
	anim_wait 2
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_PUNCH, 140, 42, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 140, 42, $0
	anim_wait 2
	anim_obj ANIM_OBJ_METEOR_STAR, 8, 72, $e
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_PUNCH, 114, 52, $0
	anim_wait 1
	anim_obj ANIM_OBJ_HIT_YFIX, 114, 52, $0
	anim_wait 2
	anim_loop 4, .loop
	anim_wait 16
	anim_incbgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW
	anim_wait 1
	anim_ret

BattleAnim2_GrassWhistle:
	; Sing's drifting notes, tinted green, carried over by leaves on the wind
	; while the screen turns light green
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GRASSWHISTLE
	anim_2gfx ANIM_GFX_NOISE, ANIM_GFX_PLANT
	anim_bgeffect ANIM_BG_GREEN_OVERLAY, $0, $0, $0
	anim_wait 16
	anim_sound 16, 2, SFX_GRASSWHISTLE
.loop
	anim_obj ANIM_OBJ_SING,   8, 0,  11, 4, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GRASSWHISTLE_LEAF, 44, 92, $23
	anim_wait 6
	anim_obj ANIM_OBJ_SING,   8, 0,  11, 4, $1
	anim_wait 6
	anim_obj ANIM_OBJ_GRASSWHISTLE_LEAF, 44, 108, $23
	anim_wait 6
	anim_obj ANIM_OBJ_SING,   8, 0,  11, 4, $2
	anim_wait 6
	anim_obj ANIM_OBJ_GRASSWHISTLE_LEAF, 44, 76, $23
	anim_wait 6
	anim_loop 4, .loop
	anim_wait 48
	anim_incbgeffect ANIM_BG_GREEN_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_PoisonGas:
	; Gen 2's Poison Gas animation, tinted purple: puffs of gas drift from the
	; user over to the target and settle around it.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_1gfx ANIM_GFX_HAZE
	anim_sound 16, 2, SFX_BUBBLE_BEAM
.loop
	anim_obj ANIM_OBJ_POISON_GAS, 44, 80, $2
	anim_wait 8
	anim_loop 10, .loop
	anim_wait 128
	anim_ret

BattleAnim2_Spellbind:
	; Night falls. The user waves a wand and casts two entwined trails of light,
	; which open a magic circle around the target. Five lights join it, one for
	; each status problem the spell may bring, and close in on the target.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SPELLBIND
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ACCURACY
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_ATTACK
	anim_2gfx ANIM_GFX_SPELLBIND, ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_obj ANIM_OBJ_SPELLBIND_WAND, 64, 88, $0
	anim_wait 4
	anim_sound 0, 0, SFX_SPELLBIND_CAST
.wave
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $3c
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $28
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $34
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $4
	anim_wait 6
	anim_loop 3, .wave
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 72, 88, $2
.cast
	anim_obj ANIM_OBJ_SPELLBIND_TRAIL_GOLD, 72, 88, $0
	anim_obj ANIM_OBJ_SPELLBIND_TRAIL_PURPLE, 72, 88, $20
	anim_wait 6
	anim_loop 4, .cast
	anim_wait 28
	anim_clearobjs
	anim_obj ANIM_OBJ_SPELLBIND_CIRCLE, 132, 48, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SPELLBIND_SEAL
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_POISON, 132, 48, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_PARALYSIS, 132, 48, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_SLEEP, 132, 48, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_FREEZE, 132, 48, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_BURN, 132, 48, $1c
	anim_wait 24
	anim_incobj 24
	anim_incobj 25
	anim_incobj 26
	anim_incobj 27
	anim_incobj 28
	anim_wait 28
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $8
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $18
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $28
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $38
	anim_wait 20
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 40
	anim_ret

BattleAnim2_SpellbindHurt:
	; the spell bursts out of its target as it takes hold
	anim_1gfx ANIM_GFX_SPEED
	anim_sound 0, 1, SFX_SPELLBIND_HURT
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $8
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $18
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $28
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 132, 48, $38
	anim_wait 40
	anim_ret

BattleAnim2_SilverWind:
	; AncientPower's slot for Silver Wind users: a silvery wind full of
	; glittering scales streams from the user, then whirls around the target
	; as the scales glint.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_METALLIC
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DRAGON_PULSE
	anim_3gfx ANIM_GFX_SPEED, ANIM_GFX_HAZE, ANIM_GFX_WIND
	anim_sound 0, 0, SFX_RAZOR_WIND
.loop
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 76, $4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 56, 92, $5
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 64, 84, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 56, 76, $5
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 64, 100, $4
	anim_wait 4
	anim_loop 3, .loop
	anim_wait 8
.gust
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GUST, -15, 0,   9, 0, $0
	anim_wait 6
	anim_loop 5, .gust
	; the scales scatter from the target
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $28
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $38
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $8
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $18
	anim_obj ANIM_OBJ_WIND_SPARKLE, 136, 56, $10
	anim_wait 32
	anim_ret

BattleAnim2_OminousWind:
	; AncientPower's slot for Ominous Wind users: the scene darkens and a
	; purple wind carrying ghostly wisps sweeps over the target, where the
	; spirits circle it.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PAYBACK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PAYBACK
	anim_4gfx ANIM_GFX_SPEED, ANIM_GFX_HAZE, ANIM_GFX_WIND, ANIM_GFX_FIRE
	anim_bgp $1b
	anim_sound 0, 0, SFX_SPITE
.loop
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 80, $3
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 64, 92, $3
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 100, $3
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 64, 76, $3
	anim_wait 4
	anim_loop 3, .loop
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_BURNED, 116, 52, $10
	anim_obj ANIM_OBJ_BURNED, 148, 52, $90
.gust
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_GUST, -15, 0,   9, 0, $0
	anim_wait 6
	anim_loop 6, .gust
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_wait 24
	anim_ret

BattleAnim2_ToxicThread:
	; String Shot's threads tinted poison purple, ending in a burst of
	; toxic bubbles on the target.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_WEB, ANIM_GFX_POISON
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 0, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   6, 0, $1
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  11, 0, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   8, 0, $1
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 4, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   7, 0, $2
	anim_wait 32
.loop
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, -16, 4,   9, 0, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE,  14, 4,   9, 0, $0
	anim_wait 8
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_SLUDGE, -14, 4,   9, 0, $0
	anim_wait 8
	anim_loop 2, .loop
	anim_wait 32
	anim_ret

BattleAnim2_TwinBeam:
	; ported from Pokemon Coral: a psychic beam streaks from the user to the
	; target and shakes the screen. Coral fires both beams in one animation;
	; here each hit fires one, the second from a slightly lower angle.
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_1gfx ANIM_GFX_BEAM
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW_FULL_SHIFT, $0, $2, $0
	anim_sound 6, 2, SFX_LEER
	anim_jumpif $1, .second_beam
	anim_obj ANIM_OBJ_LEER, 72, 84, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 88, 76, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 104, 68, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 120, 60, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER_TIP, 130, 54, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_wait 24
	anim_ret

.second_beam
	anim_obj ANIM_OBJ_LEER, 64, 80, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 80, 72, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 96, 64, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER, 112, 56, $0
	anim_wait 1
	anim_obj ANIM_OBJ_LEER_TIP, 122, 50, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_wait 24
	anim_ret

BattleAnim2_RockWrecker:
	; Ported from Polished Coral: rocks circle in as the user gathers a rock
	; that grows into a huge boulder, which rises, hovers and is launched at
	; the target. Here the target is also flattened on impact, as with
	; Gigaton Hammer.
	anim_3gfx ANIM_GFX_ROCKS, ANIM_GFX_HUGE_ROCK, ANIM_GFX_WIND_BG
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_YELLOW
	; Agility's minor wind streaks (BattleAnimSub_AgilityMinor is in another bank)
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 48, $2
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 56, $c
	anim_obj ANIM_OBJ_AGILITY, 8, 80, $4
	anim_obj ANIM_OBJ_AGILITY, 8, 104, $e
	anim_obj ANIM_OBJ_ROCK_WRECKER_GROW, 48, 96, $0
.loop
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $38
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $20
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $8
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $10
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $28
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $0
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $18
	anim_wait 4
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER_CHARGE, 48, 96, $30
	anim_wait 4
	anim_loop 4, .loop
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_ROCK_WRECKER, 48, 90, $1
	anim_wait 80
	anim_sound 0, 0, SFX_OUTRAGE
	anim_incobj 39 ; the boulder: the 39th object this animation spawned
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_wait 10
	anim_clearobjs
	anim_battlergfx_2row
	; the user shares a row with the squashed lines, so it is kept in place as objects
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_USER, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $3
	anim_clearopponenthud ; the HUD shares the squashed lines; it comes back after the animation
	anim_bgeffect ANIM_BG_SQUASH_MON, $0, BG_EFFECT_TARGET, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $4, $10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $d0
	anim_wait 6
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $50
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $dc
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 64, $90
	anim_wait 32
	anim_incbgeffect ANIM_BG_SQUASH_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_ret


BattleAnim2_MeteorMash:
	; Bullet Punch's flurry of fast steel punches, each one bursting into
	; stars, then a final comet blow that scatters a ring of stars
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_STARS
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $1, $0
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 140, 44, $0
	anim_obj ANIM_OBJ_STAR_BURST, 140, 44, $28
	anim_wait 3
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 112, 46, $0
	anim_obj ANIM_OBJ_STAR_BURST, 112, 46, $9c
	anim_wait 3
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 150, 60, $0
	anim_obj ANIM_OBJ_STAR_BURST, 150, 60, $10
	anim_wait 3
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 120, 30, $0
	anim_obj ANIM_OBJ_STAR_BURST, 120, 30, $d0
	anim_wait 3
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 116, 64, $0
	anim_obj ANIM_OBJ_STAR_BURST, 116, 64, $e8
	anim_wait 3
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 132, 68, $0
	anim_obj ANIM_OBJ_STAR_BURST, 132, 68, $50
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
.loop
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $5c
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $e8
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $d0
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $1c
	anim_wait 2
	anim_loop 2, .loop
	anim_wait 24
	anim_ret

BattleAnim2_RagingBull:
	; Kantonian Tauros (Normal): the charge ends in one heavy blow that flashes
	; and shakes the screen.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GRAY
	anim_2gfx ANIM_GFX_HORN, ANIM_GFX_HIT
	anim_call BattleAnim2_RagingBullCharge
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $4, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_wait 16
	anim_call BattleAnim2_RagingBullEnd
	anim_ret

BattleAnim2_RagingBullFighting:
	; Paldean Combat Tauros (Fighting): the horn skewers the target, then a
	; burst of smaller Rock Smash-style hits rattles around the impact.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GRAY
	anim_3gfx ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_call BattleAnim2_RagingBullCharge
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 124, 44, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 124, 44, $9c
	anim_wait 4
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 66, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 148, 66, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 148, 66, $d0
	anim_wait 4
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_HIT_YFIX, 146, 42, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 146, 42, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 146, 42, $e8
	anim_wait 4
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_HIT_YFIX, 126, 66, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 126, 66, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH, 126, 66, $90
	anim_wait 8
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $3, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 20
	anim_call BattleAnim2_RagingBullEnd
	anim_ret

BattleAnim2_RagingBullFire:
	; Paldean Blaze Tauros (Fire): the impact bursts into flames that swirl
	; around the target.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GRAY
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_3gfx ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_FIRE
	anim_call BattleAnim2_RagingBullCharge
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $3, $0
	anim_wait 4
	anim_sound 0, 1, SFX_EMBER
.fire_loop
	anim_obj ANIM_OBJ_BURNED, 136, 56, $10
	anim_obj ANIM_OBJ_BURNED, 136, 56, $90
	anim_wait 4
	anim_loop 4, .fire_loop
	anim_sound 0, 1, SFX_EMBER
	anim_wait 20
	anim_call BattleAnim2_RagingBullEnd
	anim_ret

BattleAnim2_RagingBullWater:
	; Paldean Aqua Tauros (Water): the impact bursts into a ring of water
	; splashes while the target shakes.
	; the horn and the splashes share a palette: keep the horn gray, and only
	; turn the palette blue once the horn is gone
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GRAY
	anim_3gfx ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_BUBBLE
	anim_call BattleAnim2_RagingBullCharge
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $20, $2, $0
	anim_wait 4
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_sound 0, 1, SFX_BUBBLE_BEAM
.water_loop
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $e8
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $1c
	anim_wait 6
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $50
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 6
	anim_loop 2, .water_loop
	anim_sound 0, 1, SFX_BUBBLE_BEAM
	anim_wait 20
	anim_call BattleAnim2_RagingBullEnd
	anim_ret

BattleAnim2_RagingBullCharge:
	; shared start: the user stamps twice, then lunges horn-first
	anim_sound 0, 0, SFX_STOMP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $c, $3, $0
	anim_wait 12
	anim_sound 0, 0, SFX_STOMP
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $c, $3, $0
	anim_wait 16
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_obj ANIM_OBJ_HORN,   9, 0,  10, 0, $1
	anim_wait 10
	; Put the target's feet back into the background and drop the horn
	; before the impact. The feet are a row of 7 sprites on the same lines as
	; the impact; with the horn too, the 10-sprites-per-line limit cut off
	; the bottom of the impact.
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 5
	anim_incobj 1
	anim_incobj 2
	anim_wait 1
	anim_ret

BattleAnim2_RagingBullEnd:
	; shared end: clear the effects
	anim_clearobjs
	anim_wait 12
	anim_ret

BattleAnim2_FellStinger:
	; Poison Sting with a large stinger. Once it lands in the target, a band of
	; paralysis lightning wraps around the target and crackles while it shakes.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_HORN, ANIM_GFX_LIGHTNING
	anim_call BattleAnim2_UserObj_2Row
	anim_sound 63, 1, SFX_DEEP_POISON_STING
	anim_obj ANIM_OBJ_LARGE_NEEDLE,   8, 0,  11, 4, $13
	anim_wait 23
	anim_obj ANIM_OBJ_LARGE_STUCK_NEEDLE, 132, 58, $0
	anim_sound 63, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_THUNDER_WAVE, 136, 52, $0
	anim_bgp $1b
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_wait 8
	anim_incobj 4
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 52, $0
	anim_wait 16
	anim_sound 63, 1, SFX_ZAP_CANNON
	anim_wait 26
	anim_call BattleAnim2_ShowMon_1
	anim_bgp $e4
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

BattleAnim2_WorkUp:
	; Growth's shared-slot variant (see WorkUpUsers)
	anim_1gfx ANIM_GFX_WIND
	; the target shares lines with the shaking user, so it is kept in place as objects
	anim_call BattleAnim2_TargetObj_2Row
	anim_bgeffect ANIM_BG_SHAKE_MON_Y, $0, $11, $4
.loop
	anim_sound 63, 1, SFX_AEROBLAST
	anim_wait 8
	anim_loop 6, .loop
	anim_wait 16
	anim_incbgeffect ANIM_BG_SHAKE_MON_Y
	anim_call BattleAnim2_ShowMon_0
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, $1, $20
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_SWAGGER, 9, 0, 11, 0, $44
	anim_wait 64
	anim_ret

BattleAnim2_CeaselessEdge:
	; Night Slash colours; three separate hits 0.75s apart (Leaf Blade-style
	; slash, short Crabhammer hit, Leaf Blade-style cross slash), then Spikes
	; scatter. The slashes are bright red and the hit is white.
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_CUT
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_THROAT_CHOP
	anim_bgp $1b
	anim_obp0 $d4 ; solid red
	anim_sound 63, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_wait 45
	anim_obp0 $c0 ; solid white
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 63, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -15, 0,   7, 0, $0
	anim_wait 45
	anim_obp0 $d4
	anim_sound 63, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_wait 12
	anim_sound 63, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_UP_RIGHT, 120, 68, $0
	anim_wait 24
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GRAY
	anim_bgp $e4
	anim_obp0 $e4
	anim_call BattleAnim2_SpikesScatter
	anim_ret

BattleAnim2_StoneAxe:
	; Crabhammer-style hits overlapped with Rock Smash. If this sets Stealth
	; Rock, BattleAnim2_StealthRock plays after the damage.
	anim_2gfx ANIM_GFX_ROCKS, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $2, $0
	anim_wait 28
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $3
	anim_sound 63, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -15, 0,   7, 0, $0
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $28
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $10
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $e8
	anim_wait 12
	anim_sound 63, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -15, 0,   7, 0, $0
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $50
	anim_wait 12
	anim_sound 63, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -15, 0,   7, 0, $0
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $dc
	anim_obj ANIM_OBJ_ROCK_SMASH,  16, 0,   8, 0, $90
	anim_wait 24
	anim_ret

BattleAnim2_StealthRock:
	; Small rocks are scattered around the target, like Spikes.
	anim_1gfx ANIM_GFX_ROCKS
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_STEALTH_ROCK,   6, 0,  11, 0, $20
	anim_wait 8
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_STEALTH_ROCK,   6, 0,  11, 0, $30
	anim_wait 8
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_STEALTH_ROCK,   6, 0,  11, 0, $28
	anim_wait 64
	anim_ret

BattleAnim2_SpikesScatter:
	anim_clearobjs
	anim_1gfx ANIM_GFX_MISC
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_SPIKES,   6, 0,  11, 0, $20
	anim_wait 8
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_SPIKES,   6, 0,  11, 0, $30
	anim_wait 8
	anim_sound 63, 1, SFX_MENU
	anim_obj ANIM_OBJ_SPIKES,   6, 0,  11, 0, $28
	anim_wait 64
	anim_ret

BattleAnim2_InfernalParade:
	; Fire Charge flames around the user in purple, then Will-O-Wisp.
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_1gfx ANIM_GFX_FIRE
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.charge
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_FLAME_CHARGE, 40, 86, $10
	anim_wait 6
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_FLAME_CHARGE, 56, 86, $90
	anim_wait 6
	anim_loop 5, .charge
	anim_wait 40
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 1
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_WILL_O_WISP
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_1gfx ANIM_GFX_FIRE
	anim_bgp $1b
	anim_sound 63, 1, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_DRAGON_RAGE, 64, 92, $0
	anim_wait 40
	anim_sound 63, 1, SFX_CURSE
.wisp
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_wait 8
	anim_loop 4, .wisp
	anim_wait 48
	anim_bgp $e4
	anim_ret

BattleAnim2_UserObj_1Row:
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $1, $0
	anim_wait 6
	anim_ret

BattleAnim2_QuiverDance:
	; Ported from the Polished Crystal 10bit-moves branch.
	anim_1gfx ANIM_GFX_CHARGE
	anim_call BattleAnim2_UserObj_1Row
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_AURORA
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW_FULL_SHIFT, $0, $4, $0
	anim_sound 63, 1, SFX_GAME_FREAK_LOGO_GS
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
.loop
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 56, 90, $30
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 40, 90, $20
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 60, 106, $10
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 36, 106, $0
	anim_wait 4
	anim_loop 4, .loop
	anim_wait 18
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_1
	anim_wait 16
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim2_SpiderWeb:
	; Restored from the old Spider Web animation (Mean Look slot variant)
	anim_1gfx ANIM_GFX_WEB
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_obj ANIM_OBJ_SPIDER_WEB, -16, 4,   6, 0, $0
	anim_sound 63, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 0, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  11, 0, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 4, $0
	anim_wait 64
	anim_ret

BattleAnim2_StickyWeb:
	; String Shot first, then six web hits land on the target (Close Combat style)
	anim_1gfx ANIM_GFX_WEB
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 0, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   6, 0, $1
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  11, 0, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   8, 0, $1
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 4, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT, -16, 4,   7, 0, $2
	anim_wait 40
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 148, 56, $0
	anim_wait 5
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 122, 34, $0
	anim_wait 5
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 132, 64, $0
	anim_wait 5
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 140, 42, $0
	anim_wait 5
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 114, 52, $0
	anim_wait 5
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 136, 48, $0
	anim_wait 40
	anim_ret

BattleAnim2_PsychoCut:
	; Ported from the Polished Crystal 10bit-moves branch.
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_2gfx ANIM_GFX_BIG_WHIP, ANIM_GFX_GLOW
	anim_battlergfx_1row
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 63, 1, SFX_PSYBEAM
	anim_obj ANIM_OBJ_SMALL_GLOW, 44, 96, $0
	anim_wait 16
	anim_obj ANIM_OBJ_SPINNING_CRESCENT, 44, 96, $0
	anim_wait 32
	anim_clearobjs
	anim_obj ANIM_OBJ_SPINNING_CRESCENT, 44, 96, $0
	anim_wait 36
	anim_clearobjs
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_sound 63, 1, SFX_CUT
	anim_obj ANIM_OBJ_PSYCHO_CUT, 44, 96, $18
	anim_wait 20
	anim_sound 63, 1, SFX_PSYCHIC
	anim_bgeffect ANIM_BG_BATTLEROBJ_2ROW, $0, $1, $0
	anim_bgeffect ANIM_BG_TELEPORT, $0, $0, $8
	anim_wait 64
	anim_incbgeffect ANIM_BG_TELEPORT
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 1
	anim_clearobjs
	anim_ret

BattleAnim2_FieryDance:
	; Sacred Fire flames around the user, then (1.2 s later) a Will-O-Wisp
	; style ring of flames around the target. No projectile.
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_CHARGE
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
.user
	; Sacred Fire flames overlapped with Quiver Dance's rising orbs
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE,   6, 0,  13, 0, $0
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 56, 90, $30
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 40, 90, $20
	anim_wait 4
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE,   6, 0,  13, 0, $0
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 60, 106, $10
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 36, 106, $0
	anim_wait 4
	anim_loop 4, .user
	anim_wait 72
.target
	; ring of flames around the target, with the same rising orbs
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $10
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $20
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $30
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 140, 60, $30
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 124, 60, $20
	anim_wait 4
	anim_sound 63, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $10
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $20
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $30
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 144, 76, $10
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 120, 76, $0
	anim_wait 4
	anim_loop 2, .target
	anim_wait 48
	anim_ret

BattleAnim2_DrillRun:
	anim_2gfx ANIM_GFX_DRILL, ANIM_GFX_HIT
	anim_sound 63, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_DRILL_RUN, 72, 80, $4
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $50, $1, $0
.loop
	anim_sound 63, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 128, 48, $0
	anim_wait 2
	anim_sound 63, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 132, 44, $0
	anim_wait 2
	anim_sound 63, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 136, 48, $0
	anim_wait 2
	anim_sound 63, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_SMALL, 132, 52, $0
	anim_wait 2
	anim_loop 6, .loop
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_wait 16
	anim_ret

BattleAnim2_DracoMeteor:
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DRAGON_PULSE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_DRAGON_PULSE
	anim_3gfx ANIM_GFX_METEOR, ANIM_GFX_WATER, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_CYCLE_MID_OBPALS_GRAY_AND_YELLOW, $0, $8, $0
	anim_bgp $1b
	anim_sound 63, 1, SFX_MORNING_SUN
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 32
	anim_clearobjs
	anim_obj ANIM_OBJ_METEOR_SMALL, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 238, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 138, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 188, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 38, 0, $2
	anim_obj ANIM_OBJ_METEOR_BIG, 80, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $3, $0
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 142, 64, $0
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_BIG, 64, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $3, $0
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 136, 64, $0
	anim_wait 4
	anim_obj ANIM_OBJ_METEOR_BIG, 88, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $3, $0
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 150, 64, $0
	anim_wait 4
	anim_obj ANIM_OBJ_METEOR_BIG, 68, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 130, 64, $0
	anim_obj ANIM_OBJ_METEOR_BIG, 76, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 138, 64, $0
	anim_obj ANIM_OBJ_METEOR_BIG, 88, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 142, 64, $0
	anim_obj ANIM_OBJ_METEOR_BIG, 68, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 130, 64, $0
	anim_obj ANIM_OBJ_METEOR_BIG, 76, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 138, 64, $0
	anim_wait 32
	anim_bgp $e4
	anim_ret

BattleAnim2_Boomburst:
	; The user glows as it draws breath, then lets out a roar so loud that the
	; whole screen quakes: sound waves and shock rings pour out, and the target
	; is battered by blast after blast.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_NOISE, ANIM_GFX_PSYCHIC, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_cry $0
	anim_wait 40
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 4
	anim_sound 63, 0, SFX_BOOMBURST_ROAR
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $4, $0
.roar
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_obj ANIM_OBJ_HYPER_VOICE, 64, 88, $2
	anim_wait 8
	anim_obj ANIM_OBJ_HYPER_VOICE, 64, 88, $2
	anim_wait 16
	anim_loop 4, .roar
	anim_wait 8
	anim_clearobjs
	anim_sound 63, 0, SFX_BOOMBURST_BLAST
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $4, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $30, $4, $0
.blast
	anim_obj ANIM_OBJ_EXPLOSION2, 124, 44, $0
	anim_wait 6
	anim_obj ANIM_OBJ_EXPLOSION2, 148, 60, $0
	anim_wait 6
	anim_obj ANIM_OBJ_EXPLOSION2, 136, 52, $0
	anim_wait 6
	anim_loop 2, .blast
	anim_wait 36
	anim_ret

BattleAnim2_MeteorShower:
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_METEOR_ROCK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_METEOR_ROCK
	anim_3gfx ANIM_GFX_METEOR, ANIM_GFX_WATER, ANIM_GFX_ROCKS
	anim_sound 63, 1, SFX_MORNING_SUN
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_RAIN, 88, 0, $2
	anim_wait 32
	anim_clearobjs
	anim_obj ANIM_OBJ_METEOR_SMALL, 88, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 238, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 138, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 188, 0, $2
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_SMALL, 38, 0, $2
	anim_obj ANIM_OBJ_METEOR_BIG, 80, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $3, $0
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 142, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 142, 64, $5c
	anim_wait 8
	anim_obj ANIM_OBJ_METEOR_BIG, 64, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $3, $0
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 64, $e8
	anim_wait 4
	anim_obj ANIM_OBJ_METEOR_BIG, 88, 0, $2
	anim_wait 12
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $3, $0
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 150, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 150, 64, $d0
	anim_wait 4
	anim_obj ANIM_OBJ_METEOR_BIG, 68, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 130, 64, $1c
	anim_obj ANIM_OBJ_ROCK_SMASH, 130, 64, $50
	anim_obj ANIM_OBJ_METEOR_BIG, 76, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 138, 64, $dc
	anim_obj ANIM_OBJ_ROCK_SMASH, 138, 64, $90
	anim_obj ANIM_OBJ_METEOR_BIG, 88, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 142, 64, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 142, 64, $5c
	anim_obj ANIM_OBJ_METEOR_BIG, 68, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 130, 64, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 130, 64, $e8
	anim_obj ANIM_OBJ_METEOR_BIG, 76, 0, $2
	anim_wait 12
	anim_sound 63, 1, SFX_SPARK
	anim_obj ANIM_OBJ_ROCK_SMASH, 138, 64, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 138, 64, $d0
	anim_wait 32
	anim_ret

BattleAnim2_ShockWave:
	anim_2gfx ANIM_GFX_LIGHTNING, ANIM_GFX_CHARGE
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $3, $0
	anim_sound 63, 1, SFX_WARP_TO
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $38
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $20
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $8
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $10
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $28
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $0
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $18
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 48, 88, $30
	anim_wait 4
.loop1
	anim_sound 63, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SHOCK_WAVE_UP, 48, 92, $30
	anim_wait 2
	anim_loop 5, .loop1
	anim_wait 2
.loop2
	anim_obj ANIM_OBJ_SHOCK_WAVE_DOWN, 64, 4, $10
	anim_wait 2
	anim_loop 5, .loop2
	anim_wait 2
.loop3
	anim_sound 63, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SHOCK_WAVE_UP, 80, 76, $30
	anim_wait 2
	anim_loop 5, .loop3
	anim_wait 2
.loop4
	anim_obj ANIM_OBJ_SHOCK_WAVE_DOWN, 96, 0, $10
	anim_wait 2
	anim_loop 5, .loop4
	anim_wait 2
.loop5
	anim_sound 63, 1, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SHOCK_WAVE_UP, 112, 72, $30
	anim_wait 2
	anim_loop 5, .loop5
	anim_wait 8
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_sound 63, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_SHOCK_WAVE_STRIKE, 136, 0, $0
	anim_wait 6
	anim_obj ANIM_OBJ_THUNDER1, 136, 68, $0
	anim_wait 48
	anim_ret

BattleAnim2_Overheat:
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_SMOKE_PUFF
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 63, 1, SFX_OUTRAGE
	anim_wait 72
	anim_setobjpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_FIRE
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $44, $2, $0
	anim_sound 63, 1, SFX_EMBER
.loop
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $38
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $4
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $2b
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $14
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $3b
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $24
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $b
	anim_wait 12
	anim_clearobjs
	anim_loop 5, .loop
	anim_sound 63, 1, SFX_BURN
	anim_obj ANIM_OBJ_RADIAL_FLAME_SLOW, 136, 56, $6
	anim_obj ANIM_OBJ_RADIAL_FLAME_SLOW, 136, 56, $2c
	anim_obj ANIM_OBJ_RADIAL_FLAME_SLOW, 136, 56, $10
	anim_obj ANIM_OBJ_RADIAL_FLAME_SLOW, 136, 56, $1d
	anim_obj ANIM_OBJ_RADIAL_FLAME_SLOW, 136, 56, $39
	anim_wait 16
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_obp0 $fc
	anim_setobjpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_CHARRED
	anim_setobjpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_CHARRED
	anim_sound 63, 1, SFX_BALL_POOF
.loop2
	anim_obj ANIM_OBJ_OVERHEAT_SMOKE, 36, 84, $30
	anim_obj ANIM_OBJ_OVERHEAT_SMOKE, 120, 46, $30
	anim_wait 1
	anim_obj ANIM_OBJ_OVERHEAT_SMOKE, 60, 96, $30
	anim_obj ANIM_OBJ_OVERHEAT_SMOKE, 144, 34, $30
	anim_wait 8
	anim_loop 6, .loop2
	anim_wait 32
	anim_ret

BattleAnim2_LeafStorm:
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GREEN
	anim_4gfx ANIM_GFX_VORTEX, ANIM_GFX_LEAF_STORM, ANIM_GFX_WIND_BG, ANIM_GFX_SWIRL
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $6, $0
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 48, $2
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 56, $c
	anim_obj ANIM_OBJ_AGILITY, 8, 80, $4
	anim_obj ANIM_OBJ_AGILITY, 8, 104, $e
	anim_sound 63, 1, SFX_OUTRAGE
.loop
	anim_obj ANIM_OBJ_SWIRL_SHORT, 44, 96, $0
	anim_wait 8
	anim_loop 4, .loop
	anim_obj ANIM_OBJ_VORTEX, 44, 96, $0
	anim_wait 32
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_GREEN
	anim_obj ANIM_OBJ_VORTEX, 44, 96, $0
	anim_bgeffect ANIM_BG_ALTERNATE_HUES, $0, $2, $0
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 80, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LEAF_STORM_BIG_LEAF, 44, 92, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 112, $18
	anim_wait 2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $2, $0
.loop2
	anim_sound 63, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_LEAF_STORM_BIG_LEAF, 44, 96, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 80, $18
	anim_wait 2
	anim_sound 63, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 112, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 80, $18
	anim_wait 2
	anim_sound 63, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_LEAF_STORM_BIG_LEAF, 44, 92, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LEAF_STORM_SMALL_LEAF, 44, 112, $18
	anim_wait 2
	anim_loop 5, .loop2
	anim_incbgeffect ANIM_BG_SHAKE_SCREEN_X
	anim_sound 63, 1, SFX_RAZOR_WIND
	anim_wait 4
	anim_sound 63, 1, SFX_RAZOR_WIND
	anim_wait 32
	anim_ret

BattleAnim2_MirrorShot:
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_BRIGHT
	anim_4gfx ANIM_GFX_BIG_GLOW_CLEAR, ANIM_GFX_SPEED, ANIM_GFX_GLOW, ANIM_GFX_CHARGE
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 1, SFX_FLASH
	anim_obj ANIM_OBJ_SMALL_GLOW, 48, 96, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $0
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $28
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $30
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $38
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $20
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $8
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $18
	anim_wait 2
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 96, $4
	anim_wait 2
	anim_wait 48
	anim_clearobjs
	anim_bgp $90
	anim_sound 0, 1, SFX_METRONOME
	anim_obj ANIM_OBJ_BIG_GLOW_CLEAR, 48, 96, $0
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $28
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $10
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $38
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $20
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $8
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $18
	anim_wait 5
	anim_obj ANIM_OBJ_ENERGY_ORB_OUT, 48, 96, $30
	anim_wait 16
	anim_clearobjs
	anim_bgeffect ANIM_BG_ALTERNATE_HUES, $0, $2, $0
.loop
	anim_sound 0, 1, SFX_FORESIGHT
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 148, 36, $0
	anim_wait 4
	anim_sound 0, 1, SFX_FORESIGHT
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 116, 48, $0
	anim_wait 4
	anim_sound 0, 1, SFX_FORESIGHT
	anim_obj ANIM_OBJ_SHRINKING_GLOW, 132, 60, $0
	anim_wait 4
	anim_loop 2, .loop
	anim_wait 32
	anim_ret

BattleAnim2_StrangeSteam:
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREY_SMOKE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GREEN_SMOKE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED_SMOKE
	anim_1gfx ANIM_GFX_SMOKE_PUFF
	anim_setobjpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_PINK_HAZE
	anim_setobjpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_PINK_HAZE
	anim_sound 63, 1, SFX_CURSE
.loop1
	anim_obj ANIM_OBJ_STEAM_WAVE, 64, 92, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_WAVE_RED, 64, 92, $15
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_WAVE_GREEN, 64, 92, $2a
	anim_wait 4
	anim_loop 3, .loop1
.loop2
	anim_obj ANIM_OBJ_STEAM_WAVE, 64, 92, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_WAVE_RED, 64, 92, $15
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_WAVE_GREEN, 64, 92, $2a
	anim_wait 4
	anim_loop 2, .loop2
	anim_wait 28
	anim_sound 63, 1, SFX_POISON_STING
	anim_sound 6, 2, SFX_SWEET_SCENT
.engulf
	anim_obj ANIM_OBJ_STEAM_ENGULF, 132, 68, $0
	anim_wait 3
	anim_obj ANIM_OBJ_STEAM_ENGULF_RED, 132, 68, $15
	anim_wait 3
	anim_obj ANIM_OBJ_STEAM_ENGULF_GREEN, 132, 68, $2a
	anim_wait 3
	anim_loop 6, .engulf
	anim_wait 32
	anim_clearobjs
	anim_ret

BattleAnim2_HornLeech:
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ABSORB
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $6, $0
	anim_3gfx ANIM_GFX_HORN_LEECH, ANIM_GFX_HIT, ANIM_GFX_CHARGE
	anim_obj ANIM_OBJ_HORN_LEECH, 72, 80, $4
	anim_wait 16
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_wait 16
	anim_setvar $0
.loop
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 3
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 4
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 136, 32, $4
	anim_wait 3
	anim_loop 6, .loop
	anim_wait 32
	anim_ret

BattleAnim2_RockPolish:
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GRAY
	anim_2gfx ANIM_GFX_ROCK_POLISH, ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK, $0, $1, $40
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_85DEG_R_Y_FLIP, 52, 88, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_5DEG_L_Y_FLIP, 40, 100, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_45DEG_R, 48, 96, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_5DEG_L, 56, 96, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_85DEG_L_Y_FLIP, 36, 84, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_45DEG_R_Y_FLIP, 60, 96, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_5DEG_R, 52, 88, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_85DEG_R, 40, 100, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_45DEG_L, 48, 96, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_85DEG_L, 56, 96, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_5DEG_R_Y_FLIP, 36, 84, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ROCK_POLISH_45DEG_L_Y_FLIP, 60, 96, $0
	anim_wait 8
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_PULSING_SPARKLE_YFIX, 32, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_PULSING_SPARKLE_YFIX, 64, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_PULSING_SPARKLE_YFIX, 32, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_PULSING_SPARKLE_YFIX, 64, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_PULSING_SPARKLE_YFIX, 48, 88, $0
	anim_wait 21
	anim_ret

BattleAnim2_Wish:
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_COSMIC
	anim_2gfx ANIM_GFX_STARS, ANIM_GFX_COSMIC_POWER
	anim_clearopponenthud
	anim_bgp $1b
	anim_obj ANIM_OBJ_COSMIC_POWER_BG, 61, 79, $30
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $0, $0
	anim_wait 16
	anim_sound 0, 1, SFX_GAME_FREAK_LOGO_GS
	anim_obj ANIM_OBJ_WISH_1, 30, 46, $42
	anim_wait 16
	anim_obj ANIM_OBJ_WISH_2, 50, 50, $0
	anim_wait 16
	anim_obj ANIM_OBJ_WISH_2, 70, 52, $0
	anim_wait 16
	anim_obj ANIM_OBJ_WISH_2, 90, 56, $0
	anim_wait 16
	anim_obj ANIM_OBJ_WISH_2, 110, 60, $0
	anim_wait 16
	anim_obj ANIM_OBJ_WISH_2, 130, 64, $0
	anim_wait 80
	anim_setobj 3, 3
	anim_setobj 4, 3
	anim_setobj 5, 3
	anim_setobj 6, 3
	anim_setobj 7, 3
	anim_incbgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW
	anim_bgeffect ANIM_BG_CYCLE_BGPALS_INVERTED, $0, $0, $0
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_wait 42
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_ret

BattleAnim2_WishHeal:
	; Glimmers around the user when a Wish comes true
	anim_1gfx ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_CYCLE_MID_OBPALS_GRAY_AND_YELLOW, $0, $0, $0
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER,   5, 4,   8, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   3, 0,  12, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   7, 0,  13, 0, $0
	anim_wait 8
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER,   3, 0,   8, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   7, 4,  12, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   5, 0,  13, 0, $0
	anim_wait 24
	anim_ret

BattleAnim2_CometPunch:
	anim_1gfx ANIM_GFX_HIT
	anim_jumpif $1, .alternate
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, -14, 0,   6, 0, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_YFIX, -14, 0,   6, 0, $0
	anim_wait 8
	anim_ret

.alternate
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH,  15, 0,   8, 0, $0
	anim_wait 6
	anim_obj ANIM_OBJ_HIT_YFIX,  15, 0,   8, 0, $0
	anim_wait 8
	anim_ret

BattleAnim2_PhantomForce:
	; turn 1: vanish (Fly-style warp, grey). Turn 2: both Pokemon as black
	; silhouettes, Shadow Punch-style impact (from 10bit-moves)
	anim_jumpif $1, .turn1
	anim_jumpif $2, .miss
	anim_1gfx ANIM_GFX_HIT
	anim_battlergfx_2row
	anim_bgp $fc ; mons solid black, background unchanged
	anim_sound 6, 2, SFX_CURSE
	anim_wait 32
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_SIDE_PUNCH, 88, 56, $0
	anim_wait 8
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_wait 32
	anim_bgp $e4
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 4
.miss
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 32
	anim_ret

.turn1
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GRAY
	anim_1gfx ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnim2_WarpAway
	anim_wait 64
	anim_ret

BattleAnim2_WarpAway:
	; copy of BattleAnimSub_WarpAway (anim_call can't cross banks)
	anim_sound 0, 0, SFX_WARP_TO
	anim_obj ANIM_OBJ_WARP,   5, 4,  13, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,  12, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,  11, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,  10, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,   9, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,   8, 4, $0
	anim_obj ANIM_OBJ_WARP,   5, 4,   7, 4, $0
	anim_ret

BattleAnim2_Dive:
	; ported from Pokemon Coral
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_MISC_2
	anim_jumpif $0, .hit
	anim_jumpif $2, .fail
	anim_call BattleAnim2_TargetObj_2Row
	anim_bgeffect ANIM_BG_BOUNCE_DOWN, $0, $1, $0
	anim_sound 0, 0, SFX_WATER_GUN
	anim_wait 16
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_wait 8
	anim_incbgeffect ANIM_BG_BOUNCE_DOWN
	anim_obj ANIM_OBJ_DROPLET_R, 64, 92, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 44, 92, $24
	anim_call BattleAnim2_ShowMon_0
	anim_wait 40
	anim_ret

.fail
	anim_bgeffect ANIM_BG_ENTER_MON, $0, $1, $0
	anim_wait 8
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_obj ANIM_OBJ_DROPLET_R, 64, 92, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 44, 92, $24
	anim_wait 16
	anim_ret

.hit
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_BUBBLE, ANIM_GFX_MISC_2
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_WATER
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_sound 0, 1, SFX_BUBBLE_BEAM
for y, 56, 23, -8
	anim_obj ANIM_OBJ_HIT_YFIX, 136, y, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, y, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, y, $50
	anim_wait 3
endr
	anim_wait 5
	anim_bgeffect ANIM_BG_ENTER_MON, $0, $1, $0
	anim_wait 8
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_obj ANIM_OBJ_DROPLET_R, 64, 92, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 44, 92, $24
	anim_wait 16
	anim_ret

BattleAnim2_Taunt:
	; ported from Polished Crystal 10bit-moves
	anim_2gfx ANIM_GFX_MISC, ANIM_GFX_TAUNT
	anim_obj ANIM_OBJ_TAUNT, 72, 84, $0
	anim_wait 16
.loop
	anim_sound 0, 0, SFX_SQUEAK
	anim_wait 32
	anim_loop 3, .loop
	anim_clearobjs
	anim_sound 0, 1, SFX_KINESIS_2
	anim_obj ANIM_OBJ_ANGER, 112, 50, $0
	anim_wait 16
	anim_sound 0, 1, SFX_KINESIS_2
	anim_obj ANIM_OBJ_ANGER, 148, 32, $0
	anim_wait 32
	anim_ret

BattleAnim2_DragonDarts:
	; ported from Pokemon Coral
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_DREEPY
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_DRAGON_DARTS
	anim_obj ANIM_OBJ_DRAGON_DARTS, 64, 92, $14
	anim_wait 12
	anim_obj ANIM_OBJ_DRAGON_DARTS, 56, 84, $14
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_HIT_BIG, 136, 56, $0
	anim_wait 12
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_HIT_BIG, 128, 48, $0
	anim_wait 16
	anim_ret

BattleAnim2_PsyshieldBash:
	; ported from Pokemon Coral (Protect shield, then Zen Headbutt's strike)
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_AURORA
	; two sets, like the later anim_2gfx, so that it keeps the battler graphics
	anim_2gfx ANIM_GFX_OBJECTS, ANIM_GFX_STARS
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW_FULL_SHIFT, $0, $2, $0
	anim_battlergfx_2row
	anim_bgp $1b
	anim_obj ANIM_OBJ_PROTECT, 80, 80, $0
	anim_obj ANIM_OBJ_PROTECT, 80, 80, $d
	anim_obj ANIM_OBJ_PROTECT, 80, 80, $1a
	anim_obj ANIM_OBJ_PROTECT, 80, 80, $27
	anim_obj ANIM_OBJ_PROTECT, 80, 80, $34
	anim_sound 0, 0, SFX_PROTECT
	anim_wait 64
	anim_clearobjs
	anim_2gfx ANIM_GFX_HIT_2, ANIM_GFX_STARS
	anim_wait 1
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 12
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_clearobjs
	anim_wait 1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_sound 0, 0, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
.loop
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $5c
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $e8
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $d0
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 56, $50
	anim_wait 2
	anim_loop 2, .loop
	anim_wait 32
	anim_ret

BattleAnim2_ShadowBone:
	; ported from Pokemon Coral
	anim_3gfx ANIM_GFX_HIT_2, ANIM_GFX_MISC, ANIM_GFX_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_bgp $1b
	anim_sound 6, 2, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_SHADOW_BONE, 64, 88, $2
	anim_wait 32
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_HIT_YFIX, 120, 48, $0
.loop
	anim_obj ANIM_OBJ_BURNED, 116, 52, $10
	anim_obj ANIM_OBJ_BURNED, 148, 52, $90
	anim_wait 6
	anim_loop 6, .loop
	anim_sound 0, 1, SFX_STOMP
	anim_obj ANIM_OBJ_HIT_YFIX, 144, 64, $0
	anim_wait 32
	anim_ret

BattleAnim2_LeafBlade:
	; ported from Polished Crystal 10bit-moves
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GREEN
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_2gfx ANIM_GFX_CUT, ANIM_GFX_PLANT
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $d0
	anim_wait 32
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $dc
	anim_wait 32
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_UP_RIGHT, 120, 68, $0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $90
	anim_wait 32
	anim_ret

BattleAnim2_WoodHammer:
	; ported from 10bit-moves: a heavy hit, then logs and leaves fly off
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GREEN
	anim_3gfx ANIM_GFX_WOOD_HAMMER, ANIM_GFX_PLANT, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $4, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $1c
	anim_obj ANIM_OBJ_WOOD_HAMMER, 136, 56, $5c
	anim_wait 1
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $50
	anim_obj ANIM_OBJ_WOOD_HAMMER, 136, 56, $e8
	anim_wait 1
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $dc
	anim_obj ANIM_OBJ_WOOD_HAMMER, 136, 56, $d0
	anim_wait 1
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 40, $90
	anim_obj ANIM_OBJ_WOOD_HAMMER, 136, 56, $50
	anim_wait 4
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_wait 60
	anim_ret

BattleAnim2_ArmorCannon:
	; The user glows as it charges its arm cannons, fires Hydro Pump's jet as a
	; stream of blazing shots, and the armor pieces burst into fiery explosions
	; all over the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_3gfx ANIM_GFX_FIRE, ANIM_GFX_WATER_BALL, ANIM_GFX_EXPLOSION
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, BG_EFFECT_USER, $20
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_FLARE_BLITZ, 36, 108, $6
	anim_obj ANIM_OBJ_FLARE_BLITZ, 60, 108, $8
	anim_wait 8
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_FLARE_BLITZ, 28, 108, $8
	anim_obj ANIM_OBJ_FLARE_BLITZ, 52, 108, $6
	anim_wait 16
	anim_incbgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $2, $0
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_HYDRO_PUMP_SHOT, 64, 88, $6
	anim_wait 1
	anim_obj ANIM_OBJ_HYDRO_PUMP_SHOT, 64, 88, $6
	anim_wait 1
	anim_loop 14, .loop
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $24
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, -14, 4,   4, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  14, 4,   9, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, -14, 4,   9, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  14, 4,   4, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1, -16, 4,   6, 4, $0
	anim_wait 24
	anim_ret

BattleAnim2_BitterBlade:
	; Ceruledge's blades of spectral blue flame: three Leaf Blade-style cuts,
	; each leaving ghostly flames on the target (purple cut lines, no water)
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_WILL_O_WISP
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_2gfx ANIM_GFX_CUT, ANIM_GFX_FIRE
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_obj ANIM_OBJ_BURNED, 136, 56, $10
	anim_wait 24
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_obj ANIM_OBJ_BURNED, 136, 56, $90
	anim_wait 24
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_UP_RIGHT, 120, 68, $0
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 136, 68, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SACRED_FIRE, 128, 68, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SACRED_FIRE, 144, 68, $0
	anim_wait 48
	anim_ret

BattleAnim2_TripleArrows:
	; a gust of wind streaks across the screen as three arrows are loosed in
	; a volley; each one strikes with a jolt and a spray of debris, then a
	; heavy kick lands with a flash and a big shake
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_BROWN
	anim_4gfx ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_WIND_BG, ANIM_GFX_ROCKS
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 56, $c
	anim_obj ANIM_OBJ_AGILITY, 8, 88, $8
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 40, $6
	anim_obj ANIM_OBJ_AGILITY, 8, 72, $4
	anim_obj ANIM_OBJ_AGILITY, 8, 104, $e
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_TRIPLE_ARROW, 64, 84, $28
	anim_wait 6
	anim_obj ANIM_OBJ_TRIPLE_ARROW, 56, 92, $28
	anim_obj ANIM_OBJ_AGILITY, 8, 32, $a
	anim_obj ANIM_OBJ_AGILITY, 8, 80, $2
	anim_wait 6
	anim_obj ANIM_OBJ_TRIPLE_ARROW, 52, 76, $28
	anim_wait 9
	; the arrows land: the wind drops so the impacts have room
	; (only 10 animation objects can be on screen at once)
	anim_clearobjs
	; first arrow hits
	anim_sound 0, 1, SFX_POISON_STING
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $06, $2, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $d0
	anim_wait 6
	; second arrow hits
	anim_sound 0, 1, SFX_POISON_STING
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $06, $2, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 60, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 60, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 128, 60, $e8
	anim_wait 6
	; third arrow hits
	anim_sound 0, 1, SFX_POISON_STING
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $06, $2, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 132, 44, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 132, 44, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 132, 44, $9c
	anim_wait 8
	; finishing kick
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $3, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $d0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $e8
	anim_wait 32
	anim_ret

BattleAnim2_HighHorsepower:
	; wind streaks rush across the screen like Extreme Speed's dash, then one
	; massive stomp kick drives down onto the target: a flash, a big hit, Rock
	; Smash's debris and Bulldoze's heavy ground shake
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_BROWN
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_WIND_BG, ANIM_GFX_ROCKS
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 48, $2
	anim_obj ANIM_OBJ_AGILITY, 8, 88, $8
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 32, $6
	anim_obj ANIM_OBJ_AGILITY, 8, 56, $c
	anim_obj ANIM_OBJ_AGILITY, 8, 80, $4
	anim_obj ANIM_OBJ_AGILITY, 8, 104, $e
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_AGILITY, 8, 40, $a
	anim_obj ANIM_OBJ_AGILITY, 8, 72, $2
	anim_wait 24
	; the streaks clear so the kick and debris have room
	; (only 10 animation objects can be on screen at once)
	anim_clearobjs
	anim_wait 1
	; the stomp kick comes down from above onto the target
	anim_sound 0, 1, SFX_STOMP
	anim_obj ANIM_OBJ_KICK, 136, 8, $0
	anim_setobj $1, $1
	anim_wait 10
	; one huge impact
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $28
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $5c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $10
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $e8
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $9c
	anim_obj ANIM_OBJ_ROCK_SMASH, 136, 52, $d0
	anim_wait 4
	; the ground heaves (Bulldoze's shake)
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $40, $3, $0
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_wait 8
	anim_loop 6, .loop
	anim_incbgeffect ANIM_BG_SHAKE_SCREEN_Y
	anim_wait 16
	anim_ret

BattleAnim2_AquaCutter:
	; Leaf Blade's three slashes in water blue, with bubble splashes in place
	; of the leaves and a spray of droplets on the last cut
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_WATER
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_3gfx ANIM_GFX_CUT, ANIM_GFX_BUBBLE, ANIM_GFX_MISC_2
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 150, 40, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $d0
	anim_wait 32
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 118, 40, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $dc
	anim_wait 32
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_obj ANIM_OBJ_CUT_LONG_UP_RIGHT, 120, 68, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 40, $90
	anim_wait 6
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_DROPLET_R, 144, 56, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 128, 56, $24
	anim_wait 26
	anim_ret

BattleAnim2_PollenPuff:
	; no reference repo has Pollen Puff: a yellow pollen ball (Energy Ball's
	; projectile) that bursts into powder on the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_YELLOW
	anim_4gfx ANIM_GFX_GLOW, ANIM_GFX_HIT, ANIM_GFX_BUBBLE, ANIM_GFX_POWDER
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_SIGNAL_BEAM_R, 64, 92, $2
	anim_wait 32
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_wait 4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $6, $1, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, 64, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, 64, $e8
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, 64, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 140, 64, $50
.loop
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 104, 16, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 136, 16, $0
	anim_wait 4
	anim_sound 0, 1, SFX_POWDER
	anim_obj ANIM_OBJ_POWDER, 120, 16, $0
	anim_wait 4
	anim_loop 2, .loop
	anim_wait 48
	anim_ret

BattleAnim2_EsperWing:
	; no reference repo has Esper Wing: a psychic wave from the user, then
	; Wing Attack's strikes
	anim_2gfx ANIM_GFX_PSYCHIC, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_CYCLE_BGPALS_INVERTED, $0, $4, $0
.loop
	anim_sound 6, 2, SFX_PSYBEAM
	anim_obj ANIM_OBJ_WAVE, 64, 88, $4
	anim_wait 4
	anim_loop 5, .loop
	anim_wait 24
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 56, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 116, 56, $0
	anim_wait 6
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 144, 56, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 120, 56, $0
	anim_wait 6
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 140, 56, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 56, $0
	anim_wait 16
	anim_ret

BattleAnim2_BitterMalice:
	; Infernal Parade's ghostly flames turned ice-cold: pale blue spirit
	; flames gather around the user, the screen darkens, a freezing gust
	; howls across to the target, icy ghost wisps swirl on it and frost
	; crystals form.
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ICE
	anim_1gfx ANIM_GFX_FIRE
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.charge
	anim_sound 63, 1, SFX_SHINE
	anim_obj ANIM_OBJ_FLAME_CHARGE, 40, 86, $10
	anim_wait 6
	anim_sound 63, 1, SFX_SHINE
	anim_obj ANIM_OBJ_FLAME_CHARGE, 56, 86, $90
	anim_wait 6
	anim_loop 5, .charge
	anim_wait 40
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 1
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_3gfx ANIM_GFX_FIRE, ANIM_GFX_HAZE, ANIM_GFX_ICE
	anim_bgp $1b
	; the freezing gust
	anim_sound 0, 0, SFX_PSYCHIC
.gust
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 80, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 88, $4
	anim_wait 4
	anim_loop 2, .gust
	anim_wait 16
	; icy ghost wisps on the target; as they hit, the target freezes over:
	; ice shards burst off it and Blizzard's ice builds up around it
	anim_sound 63, 1, SFX_CURSE
.wisp
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_wait 8
	anim_loop 4, .wisp
	anim_wait 8
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE_SPLASH, 132, 56, $5c
	anim_obj ANIM_OBJ_ICE_SPLASH, 132, 56, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 132, 56, $9c
	anim_wait 16
	anim_clearobjs
	anim_wait 1
	; the target is encased in ice
	anim_bgeffect ANIM_BG_WHITE_HUES, $0, $8, $0
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE_BUILDUP, 132, 72, $10
	anim_wait 48
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE, 124, 48, $0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_ICE, 144, 60, $0
	anim_wait 24
	anim_bgp $e4
	anim_ret

BattleAnim2_Infestation:
	; a swarm of bugs: grey scent puffs drift over the target, then buzzing
	; insects appear one by one right on it and crawl all over it in small,
	; fast loops; the swarm swells, the screen shakes and Bug Buzz waves
	; ripple out from the target.
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_GRAY
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PALE_LIME
	anim_3gfx ANIM_GFX_INFESTATION, ANIM_GFX_MISC, ANIM_GFX_BUG_BUZZ
	anim_sound 0, 1, SFX_SWEET_SCENT_2
	anim_obj ANIM_OBJ_COTTON, 136, 40, $15
	anim_obj ANIM_OBJ_COTTON, 136, 40, $35
	anim_wait 8
	anim_sound 0, 1, SFX_INFESTATION
	anim_obj ANIM_OBJ_INFESTATION_BUG, 132, 44, $06
	anim_wait 4
	anim_obj ANIM_OBJ_INFESTATION_BUG, 118, 58, $45
	anim_wait 4
	anim_obj ANIM_OBJ_INFESTATION_BUG, 148, 32, $86
	anim_wait 4
	anim_obj ANIM_OBJ_INFESTATION_BUG, 146, 60, $c5
	anim_wait 4
	anim_obj ANIM_OBJ_INFESTATION_BUG, 120, 36, $26
	anim_wait 4
	anim_obj ANIM_OBJ_INFESTATION_BUG, 154, 48, $65
	anim_wait 8
	anim_sound 0, 1, SFX_INFESTATION
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.buzz
	anim_obj ANIM_OBJ_BUG_BUZZ, 124, 52, $28
	anim_wait 8
	anim_obj ANIM_OBJ_BUG_BUZZ, 140, 60, $38
	anim_wait 8
	anim_loop 3, .buzz
	anim_sound 0, 1, SFX_INFESTATION
.buzz2
	anim_obj ANIM_OBJ_BUG_BUZZ, 124, 52, $28
	anim_wait 8
	anim_obj ANIM_OBJ_BUG_BUZZ, 140, 60, $38
	anim_wait 8
	anim_loop 2, .buzz2
	anim_wait 8
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim2_WaveCrash:
	; water churns up around the user as bubbles rise, the user charges,
	; a fast Surf wave rolls across the screen, and a wave crashes over
	; the target in a burst of spray while the screen shakes.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_1gfx ANIM_GFX_BUBBLE
	anim_battlergfx_2row
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, $1, $20
.surge
	anim_sound 0, 1, SFX_SURF
	anim_obj ANIM_OBJ_RISING_BUBBLE, 40, 104, $0
	anim_wait 4
	anim_obj ANIM_OBJ_RISING_BUBBLE, 56, 104, $0
	anim_wait 4
	anim_obj ANIM_OBJ_RISING_BUBBLE, 28, 104, $0
	anim_wait 4
	anim_obj ANIM_OBJ_RISING_BUBBLE, 64, 104, $0
	anim_wait 4
	anim_loop 3, .surge
	anim_wait 16
	anim_incbgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING
	anim_wait 1
	; the charge
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, $0, $0
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 8
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $0, $0
	anim_wait 1
	anim_clearobjs
	anim_wait 1
	; a sped-up Surf wave (param bit 7 = fast)
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_3gfx ANIM_GFX_BUBBLE, ANIM_GFX_HIT, ANIM_GFX_MISC_2
	anim_bgeffect ANIM_BG_SURF, $0, $0, $0
	anim_obj ANIM_OBJ_SURF,  11, 0,  13, 0, $88
	anim_sound 0, 1, SFX_SURF
	anim_wait 56
	anim_incobj 1
	anim_wait 28
	anim_incbgeffect ANIM_BG_SURF
	anim_wait 1
	anim_clearobjs
	anim_wait 1
	; the wave crashes over the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_bgeffect ANIM_BG_CYCLE_BGPALS_INVERTED, $0, $4, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_wait 4
	anim_setobjpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_WATER
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_wait 2
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $dc
	anim_wait 2
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_DROPLET_R, 144, 56, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 128, 56, $24
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 2
	anim_obj ANIM_OBJ_DROPLET_R, 148, 48, $30
	anim_obj ANIM_OBJ_DROPLET_L, 124, 48, $2b
	anim_wait 2
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 48, $0
	anim_wait 34
	anim_clearobjs
	anim_ret

BattleAnim2_Accelerock:
	; Quick Attack's dash, then the user slams in and rocks burst off the target
	anim_3gfx ANIM_GFX_SPEED, ANIM_GFX_HIT, ANIM_GFX_ROCKS
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 12
	anim_sound 0, 1, SFX_STRENGTH
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_obj ANIM_OBJ_HIT_YFIX, -15, 0,   7, 0, $0
	anim_obj ANIM_OBJ_SMALL_ROCK,  16, 0,   8, 0, $40
	anim_wait 2
	anim_obj ANIM_OBJ_BIG_ROCK,  15, 0,   8, 4, $30
	anim_wait 2
	anim_sound 0, 1, SFX_STRENGTH
	anim_obj ANIM_OBJ_SMALL_ROCK, -13, 0,   8, 4, $30
	anim_wait 8
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 32
	anim_ret

BattleAnim2_FakeTears:
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_1gfx ANIM_GFX_MISC_2
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
.loop
	anim_sound 0, 0, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_DROPLET_R, 60, 80, $3b
	anim_obj ANIM_OBJ_DROPLET_L, 48, 80, $24
	anim_wait 12
	anim_loop 4, .loop
	anim_wait 24
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_0
	anim_ret

BattleAnim2_MetalSound:
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_METALLIC
	anim_1gfx ANIM_GFX_PSYCHIC
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $1, $30
	anim_sound 6, 2, SFX_SCREECH
.loop
	anim_obj ANIM_OBJ_WAVE,   8, 0,  11, 0, $2
	anim_wait 3
	anim_loop 4, .loop
	anim_wait 8
	anim_sound 6, 2, SFX_METRONOME
.loop2
	anim_obj ANIM_OBJ_WAVE,   8, 0,  11, 0, $2
	anim_wait 3
	anim_loop 4, .loop2
	anim_wait 56
	anim_ret

BattleAnim2_Captivate:
	anim_1gfx ANIM_GFX_OBJECTS
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_sound 0, 0, SFX_ATTRACT
	anim_obj ANIM_OBJ_HEART,   8, 0,  10, 0, $0
	anim_wait 32
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_0
.loop
	anim_sound 0, 1, SFX_ATTRACT
	anim_obj ANIM_OBJ_ATTRACT,   5, 4,  10, 0, $2
	anim_wait 8
	anim_loop 4, .loop
	anim_wait 96
	anim_ret

BattleAnim2_FakeOut:
	; Two hands clap right in front of the target, which flinches
	anim_2gfx ANIM_GFX_OBJECTS, ANIM_GFX_HIT
	; the target's battler object must be object 1, for ShowMon's incobj 1
	anim_call BattleAnim2_TargetObj_1Row
	anim_obj ANIM_OBJ_ENCORE_HAND, 128, 48, $90
	anim_obj ANIM_OBJ_ENCORE_HAND, 128, 48, $10
	anim_sound 0, 1, SFX_ENCORE
	anim_wait 16
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 48, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $1, $0
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_sound 0, 1, SFX_DOUBLE_SLAP
	anim_wait 24
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_0
	anim_ret

BattleAnim2_VictoryDance:
	; Quiver Dance's slot as Victory Dance: four yellow stars circle the
	; user as it dances, then burst outwards.
	anim_1gfx ANIM_GFX_STARS
	anim_call BattleAnim2_UserObj_1Row
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_sound 0, 0, SFX_SWORDS_DANCE
	anim_obj ANIM_OBJ_VICTORY_STAR, 44, 84, $1a
	anim_obj ANIM_OBJ_VICTORY_STAR, 44, 84, $9a
	anim_wait 16
	anim_obj ANIM_OBJ_VICTORY_STAR, 44, 84, $1a
	anim_obj ANIM_OBJ_VICTORY_STAR, 44, 84, $9a
.loop
	anim_sound 0, 0, SFX_SHINE
	anim_wait 16
	anim_loop 5, .loop
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_1
	anim_clearobjs
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $0
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $8
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $10
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $18
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $20
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $28
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $30
	anim_obj ANIM_OBJ_VICTORY_STAR_BURST, 44, 84, $38
	anim_wait 24
	anim_clearobjs
	anim_ret

BattleAnim2_NoRetreat:
	; Quiver Dance's slot as No Retreat: the user glows as fighting spirit
	; rises around it, then lets out a war cry that shakes the screen.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BULK_UP
	anim_1gfx ANIM_GFX_SPEED
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT, $0, $1, $40
.loop
	anim_call BattleAnim2_NoRetreatFocus
	anim_loop 3, .loop
	anim_wait 8
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT
	anim_call BattleAnim2_ShowMon_0
	anim_cry $1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 0, SFX_HORN_ATTACK
	anim_wait 24
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 0, SFX_HORN_ATTACK
	anim_wait 32
	anim_ret

BattleAnim2_NoRetreatFocus:
	anim_sound 0, 0, SFX_SWORDS_DANCE
	anim_obj ANIM_OBJ_FOCUS,   5, 4,  13, 4, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   4, 4,  13, 4, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   6, 4,  13, 4, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   3, 4,  13, 4, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   7, 4,  13, 4, $6
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   2, 4,  13, 4, $8
	anim_wait 2
	anim_obj ANIM_OBJ_FOCUS,   8, 4,  13, 4, $8
	anim_wait 2
	anim_ret

BattleAnim2_WyvernCry:
	; Quiver Dance's slot as Wyvern Cry: night falls as wind rushes past and
	; dragon energy swirls up around the user. A pair of spectral wyvern wings
	; opens over it and beats as it lets out a piercing cry that shakes the
	; screen. Then sparkles burst out around it as the night lifts.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SPELLBIND
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SPEED
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ACCURACY
	anim_2gfx ANIM_GFX_CHARGE, ANIM_GFX_WIND_BG
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 0, SFX_WHIRLWIND
	anim_wait 16
	anim_obj ANIM_OBJ_AGILITY, 8, 72, $6
	anim_obj ANIM_OBJ_AGILITY, 8, 104, $a
	anim_wait 8
.gather
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_DRAGON_DANCE, 48, 104, $0
	anim_wait 6
	anim_loop 6, .gather
	anim_obj ANIM_OBJ_AGILITY, 8, 88, $8
	anim_wait 40
	anim_clearobjs
	anim_wait 1
	anim_3gfx ANIM_GFX_WYVERN_WINGS, ANIM_GFX_NOISE, ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_FLY
	anim_obj ANIM_OBJ_WYVERN_WING_RIGHT, 44, 77, $0
	anim_obj ANIM_OBJ_WYVERN_WING_LEFT, 44, 77, $0
	anim_wait 18
	anim_clearobjs
	anim_sound 63, 0, SFX_WYVERN_CRY
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $2, $0
	; The speech lines come first, so that they are drawn over the wings. They
	; show while the wings are raised, to keep within 10 sprites per scanline.
	anim_call BattleAnim2_WyvernCryLines
	anim_obj ANIM_OBJ_WYVERN_WING_RIGHT, 44, 77, $0
	anim_obj ANIM_OBJ_WYVERN_WING_LEFT, 44, 77, $0
.cry
	anim_wait 18
	anim_call BattleAnim2_WyvernCryLines
	anim_loop 5, .cry
	anim_wait 18
	anim_clearobjs
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $8
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $18
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $28
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $38
	anim_wait 48
	anim_ret

BattleAnim2_WyvernCryLines:
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_ret

BattleAnim2_DragonCheer:
	; Quiver Dance's slot as Dragon Cheer: the user darkens as it pays with
	; its own HP, then dragon energy swirls up around it and it lets out a
	; rallying cry among draconic sparkles.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DRAGONBREATH
	anim_2gfx ANIM_GFX_CHARGE, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, $1, $40
	anim_sound 0, 0, SFX_SHARPEN
	anim_wait 40
	anim_incbgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING
	anim_wait 1
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.loop
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_DRAGON_DANCE, 48, 104, $0
	anim_wait 8
	anim_loop 5, .loop
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 24
	anim_cry $0
.sparkle
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER,   3, 0,   8, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   7, 0,  13, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   3, 0,  13, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   7, 0,   8, 0, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER,   5, 0,  10, 4, $0
	anim_wait 5
	anim_loop 2, .sparkle
	anim_wait 16
	anim_ret

BattleAnim2_ShiftGear:
	; Quiver Dance's slot as Shift Gear: two meshed gears turn in front of the
	; user, ticking faster and faster, until the user's body flashes like
	; polished steel and it bursts with speed.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_METALLIC
	anim_2gfx ANIM_GFX_GEAR, ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_STOP_SLOT
	; placed so that the teeth of one gear fit the gaps of the other
	anim_obj ANIM_OBJ_GEAR_CW,  32, 80, $0
	anim_obj ANIM_OBJ_GEAR_CCW, 55, 95, $0
	anim_wait 14
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 14
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 10
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 10
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.tick
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 8
	anim_loop 5, .tick
.fast_tick
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 4
	anim_loop 12, .fast_tick
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 4
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_METALLIC
	anim_sound 0, 0, SFX_SHARPEN
	anim_call BattleAnim2_NoRetreatFocus
	anim_call BattleAnim2_NoRetreatFocus
	anim_wait 16
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_DEFAULT
	anim_incbgeffect ANIM_BG_GREEN_OVERLAY
	anim_wait 28
	anim_ret

BattleAnim2_MysticFire:
; Psychic fire: the user focuses, psychic energy converges on the target,
; and the target bursts into mystic flames where it stands. No projectile.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_FIRE, ANIM_GFX_SHINE, ANIM_GFX_CHARGE
	; the user focuses its mind
	anim_sound 0, 0, SFX_PSYCHIC
	anim_obj ANIM_OBJ_GLIMMER, 44, 96, $0
	anim_wait 24
	; psychic energy converges on the target
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
	anim_sound 0, 1, SFX_PSYCHIC
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $38
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $20
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $8
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $10
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $28
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $0
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $18
	anim_wait 4
	anim_obj ANIM_OBJ_ENERGY_ORB, 136, 48, $30
	anim_wait 16
	anim_clearobjs
	; the target ignites in mystic flames
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DRAGON_FIRE
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $10
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $20
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $30
	anim_wait 8
	anim_loop 3, .loop
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_BURNED, 116, 52, $10
	anim_obj ANIM_OBJ_BURNED, 148, 52, $90
	anim_wait 32
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_wait 16
	anim_clearobjs
	anim_ret

BattleAnim2_LuminaCrash:
	; Ported from Polished Coral: light gathers on the user and bursts out in
	; a pulsing flash that throws off sparks, the user glints, then the same
	; burst of light crashes onto the target as the screen flashes and shakes.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PSYCHO_BOOST_2
	anim_2gfx ANIM_GFX_LUMINA_CRASH, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_PSYBEAM
	anim_obj ANIM_OBJ_LUMINA_CRASH_GATHER, 48, 96, $0
	anim_wait 16
	anim_clearobjs
	anim_obj ANIM_OBJ_LUMINA_CRASH, 48, 96, $0
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $0
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $28
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $30
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $38
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $20
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $8
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 48, 96, $4
	anim_wait 64
	anim_clearobjs
	anim_sound 0, 0, SFX_RAGE
	anim_obj ANIM_OBJ_GLIMMER, 48, 80, $0
	anim_wait 16
	anim_bgeffect ANIM_BG_CYCLE_BGPALS_INVERTED, $0, $4, $0
	anim_sound 0, 1, SFX_BIND
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_obj ANIM_OBJ_LUMINA_CRASH, 136, 56, $0
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $0
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $28
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $30
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $38
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $20
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $8
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $18
	anim_wait 2
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $4
	anim_wait 64
	anim_ret

BattleAnim2_DireClaw:
	; poison claws rake the target in an X, then toxic bubbles rise from it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_PURPLE
	anim_3gfx ANIM_GFX_CUT, ANIM_GFX_TEAR, ANIM_GFX_POISON
	anim_sound 0, 1, SFX_SCRATCH
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 144, 48, $0
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 140, 44, $0
	anim_obj ANIM_OBJ_CUT_DOWN_LEFT, 136, 40, $0
	anim_wait 12
	anim_sound 0, 1, SFX_CUT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 120, 48, $0
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 124, 44, $0
	anim_obj ANIM_OBJ_CUT_DOWN_RIGHT, 128, 40, $0
	anim_wait 8
	anim_obj ANIM_OBJ_CLAW_TEAR, 136, 48, $0
	anim_wait 24
	anim_clearobjs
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

BattleAnim2_ParabolicCharge:
	; the user crackles with sparks, a lightning bolt strikes the target, then
	; glowing orbs of stolen electricity flow back to the user
	anim_3gfx ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION, ANIM_GFX_CHARGE
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 44, 88, $0
	anim_wait 32
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER1, -15, 0,   8, 4, $0
	anim_wait 24
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, -15, 0,   7, 0, $0
	anim_wait 32
	anim_clearobjs
	anim_sound 6, 3, SFX_GIGA_DRAIN
.loop
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 3
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 4
	anim_obj ANIM_OBJ_ABSORB, 136, 32, $4
	anim_wait 3
	anim_loop 6, .loop
	anim_wait 32
	anim_ret

BattleAnim2_LightOfRuin:
	; The Eternal Flower gathers light, then fires a huge ray of ruinous light
	; that engulfs the target and erupts in a chain of explosions
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_BEAM, ANIM_GFX_EXPLOSION
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	; gather light
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 0, 0, SFX_CHARGE
	anim_obj ANIM_OBJ_ABSORB_CENTER,   6, 0,  10, 4, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $8
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $10
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $18
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $20
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $28
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $30
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE,   6, 0,  10, 4, $38
	anim_wait 72
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_wait 12
	; the ray: the screen goes dark and shakes as the beam tears across it
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $4, $10
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM,   8, 0,  11, 4, $0
	anim_wait 3
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM,  10, 0,  10, 4, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM,  12, 0,   9, 4, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM,  14, 0,   8, 4, $0
	anim_obj ANIM_OBJ_BEAM_TIP,  15, 6,   7, 6, $0
	anim_wait 3
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_wait 6
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_wait 24
	; ruin: the light breaks and the target erupts in a chain of blasts
	anim_bgp $e4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $6, $18
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  15, 4,   4, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  17, 0,   7, 4, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  14, 0,   7, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  16, 4,   5, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  15, 0,   8, 4, $0
	anim_wait 5
	anim_clearobjs
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  17, 4,   4, 4, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  14, 4,   5, 4, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  16, 0,   7, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  15, 4,   6, 0, $0
	anim_wait 5
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION1,  16, 4,   6, 4, $0
	anim_wait 5
	anim_wait 16
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $2
	anim_wait 32
	anim_ret

BattleAnim2_Overdrive:
	; a punk rock riff of sound waves and sparks, then the jolt hits on the
	; last chord
	anim_3gfx ANIM_GFX_NOISE, ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_cry $0
	anim_wait 32
	anim_sound 63, 0, SFX_OVERDRIVE_RIFF
.loop
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 48, 92, $0
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_wait 20
	anim_loop 5, .loop
	anim_wait 8
	anim_clearobjs
	anim_sound 63, 0, SFX_OVERDRIVE_SLAM
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $2, $0
	anim_obj ANIM_OBJ_THUNDERBOLT_BALL, 136, 56, $2
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 64
	anim_ret

BattleAnim2_Tailwind:
	; a strong wind rises behind the user and streams past it toward the foe,
	; carrying feathers and mist along, while the user gleams with speed
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_METALLIC
	anim_4gfx ANIM_GFX_WIND_BG, ANIM_GFX_SPEED, ANIM_GFX_HAZE, ANIM_GFX_MISC
	anim_sound 0, 0, SFX_TAILWIND
	anim_obj ANIM_OBJ_AGILITY, 8, 72, $4
	anim_wait 12
	anim_obj ANIM_OBJ_TAILWIND_FEATHER, 8, 88, $3
	anim_obj ANIM_OBJ_AGILITY, 8, 100, $6
	anim_wait 16
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_obj ANIM_OBJ_AGILITY, 8, 48, $a
	anim_obj ANIM_OBJ_TAILWIND_FEATHER, 8, 60, $5
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 84, $e
.loop
	anim_obj ANIM_OBJ_SHOOTING_MIST, 24, 104, $4
	anim_wait 10
	anim_obj ANIM_OBJ_SHOOTING_SPARKLE, 32, 88, $5
	anim_wait 10
	anim_obj ANIM_OBJ_SHOOTING_MIST, 24, 84, $5
	anim_wait 12
	anim_loop 4, .loop
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 24
	anim_ret

BattleAnim2_ScorchingSands:
	; Scald's slot for Scorching Sands users: hot sand is hurled at the target,
	; then keeps smouldering on it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_SAND, ANIM_GFX_FIRE
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_SAND, 64, 92, $4
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_SAND, 64, 84, $4
	anim_wait 4
	anim_loop 6, .loop
	anim_wait 16
	anim_setobjpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_FIRE
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, $0, $40
.burn
	anim_sound 0, 1, SFX_BURN
	anim_obj ANIM_OBJ_EMBER, 120, 68, $30
	anim_wait 6
	anim_obj ANIM_OBJ_EMBER, 144, 68, $30
	anim_wait 6
	anim_obj ANIM_OBJ_EMBER, 132, 68, $30
	anim_wait 6
	anim_loop 3, .burn
	anim_wait 16
	anim_incbgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING
	anim_wait 8
	anim_ret

BattleAnim2_SpiritBreak:
	; Mystic Fire's slot for Spirit Break users: the user gleams, then rams the
	; target, and a burst of pink stars breaks out of it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_1gfx ANIM_GFX_SHINE
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 44, 80, $0
	anim_wait 8
	anim_obj ANIM_OBJ_GLIMMER, 28, 96, $0
	anim_wait 8
	anim_obj ANIM_OBJ_GLIMMER, 56, 100, $0
	anim_wait 24
	anim_clearobjs
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_STARS
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 8
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_call BattleAnim2_ShowMon_0
	anim_sound 0, 1, SFX_SHINE
.loop
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $28
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $5c
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $10
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $e8
	anim_wait 2
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $9c
	anim_obj ANIM_OBJ_STAR_BURST, 136, 52, $d0
	anim_wait 2
	anim_loop 3, .loop
	anim_wait 32
	anim_ret

BattleAnim2_FieryWrath:
	; Power Gem's slot for Fiery Wrath users: the scene darkens and the user's
	; rage, a black and purple blaze, bursts out and engulfs the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DARK_PULSE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DARK_PULSE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_DARK_PULSE
	anim_1gfx ANIM_GFX_FIRE
	anim_bgp $1b
	anim_sound 0, 0, SFX_CURSE
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $1, $0
	anim_wait 48
	anim_sound 0, 0, SFX_OUTRAGE
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 44, 88, $38
	anim_wait 24
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $2, $0
.loop
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $0
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $10
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $20
	anim_obj ANIM_OBJ_SACRED_FIRE, 132, 68, $30
	anim_wait 8
	anim_loop 4, .loop
	anim_wait 48
	anim_ret

BattleAnim2_FoulPlay:
	; the user slips up to the target in the dark and turns its own strength
	; against it: the target is thrown around by three blows
	anim_1gfx ANIM_GFX_HIT
	anim_bgp $1b
	anim_sound 0, 0, SFX_CURSE
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 16
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $14, $2, $0
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_YFIX, 120, 44, $0
	anim_wait 12
	anim_call BattleAnim2_ShowMon_0
	anim_sound 0, 1, SFX_THROW_BALL
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $18, $2, $20
	anim_wait 16
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 60, $0
	anim_wait 16
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 32
	anim_ret

BattleAnim2_Covet:
	; Wing Attack's slot for Covet users: the user endears itself with hearts, then
	; snatches the item
	anim_1gfx ANIM_GFX_OBJECTS
.loop
	anim_sound 0, 0, SFX_ATTRACT
	anim_obj ANIM_OBJ_HEART, 52, 72, $0
	anim_wait 24
	anim_loop 2, .loop
	anim_wait 16
	anim_clearobjs
	anim_1gfx ANIM_GFX_HIT
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_TACKLE, $0, $1, $0
	anim_wait 16
	anim_sound 0, 1, SFX_THIEF
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 48, $0
	anim_wait 16
	anim_call BattleAnim2_ShowMon_0
	anim_wait 1
	anim_1gfx ANIM_GFX_STATUS
	anim_sound 0, 1, SFX_THIEF_2
	anim_obj ANIM_OBJ_THIEF, 120, 76, $1
	anim_wait 64
	anim_ret

BattleAnim2_Twilight:
	; Twilight starting: night falls, and stars come out across the sky around a
	; blood-red moon. They are spaced out to stay under the sprite limit.
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_VERY_BRIGHT
	anim_2gfx ANIM_GFX_MOON, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_wait 16
	anim_obj ANIM_OBJ_STILL_MOON, 90, 40, $0
.stars
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 28, 36, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER, 124, 28, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER, 60, 56, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER, 148, 60, $0
	anim_wait 9
	anim_loop 2, .stars
	anim_wait 24
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim2_NightDaze:
	; Psyshock's slot for Night Daze users: night falls under a blood-red
	; moon, the user glimmers in its light, and then red glimmers surround
	; the target and strike it
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_VERY_BRIGHT
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_BULK_UP ; the red glimmers
	anim_2gfx ANIM_GFX_MOON, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_wait 16
	anim_obj ANIM_OBJ_STILL_MOON, 90, 40, $0
	anim_wait 56
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 36, 80, $0
	anim_wait 10
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 58, 92, $0
	anim_wait 10
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 44, 100, $0
	anim_wait 10
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 62, 76, $0
	anim_wait 10
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 46, 84, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $48, $2, $0
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_sound 0, 1, SFX_FLASH ; as in Dazzling Gleam's impact
	; spaced out: with the moon, a third glimmer would go over the sprite limit
	anim_obj ANIM_OBJ_GLIMMER_RED, 132, 30, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 136, 56, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 158, 58, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 110, 72, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 140, 48, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 150, 36, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 108, 46, $0
	anim_wait 9
	anim_obj ANIM_OBJ_GLIMMER_RED, 128, 62, $0
	anim_wait 9
	anim_wait 16
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim2_BloodMoon:
	; Gigaton Hammer's slot for Blood Moon users: under a blood-red moon, the user
	; gathers its red light and fires it as a beam that sets off red explosions
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_RED
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SIGNAL_BEAM_RED
	anim_4gfx ANIM_GFX_MOON, ANIM_GFX_CHARGE, ANIM_GFX_BEAM, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 1, SFX_MOONLIGHT
	anim_wait 16
	anim_obj ANIM_OBJ_STILL_MOON, 90, 40, $0
	anim_wait 40
	; gather the moonlight
	anim_sound 0, 0, SFX_CHARGE
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $0
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $8
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $10
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $18
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $20
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $28
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $30
	anim_obj ANIM_OBJ_SOLAR_BEAM_CHARGE, 48, 84, $38
	anim_wait 64
	anim_clearobjs
	anim_obj ANIM_OBJ_STILL_MOON, 90, 40, $0
	anim_wait 4
	; the beam
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $4, $10
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 92, $0
	anim_wait 4
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 80, 84, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 76, $0
	anim_wait 4
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 112, 68, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 126, 62, $0
	anim_wait 40
	; red explosions tear over the target, spaced out so that only one is full size at a
	; time (with the moon, two would go over the sprite limit and be cut off)
	anim_clearobjs
	anim_obj ANIM_OBJ_STILL_MOON, 90, 40, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $4, $10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION_RED, 132, 52, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION_RED, 116, 38, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION_RED, 150, 64, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION_RED, 146, 36, $0
	anim_wait 10
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION_RED, 120, 66, $0
	anim_wait 10
	anim_wait 16
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_ret

BattleAnim2_FreezingGlare:
	; Strange Steam's slot for Freezing Glare users: the user's eyes flash, a
	; psychic chill grips the target, and ice builds up on it
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PURPLE
	anim_2gfx ANIM_GFX_SHINE, ANIM_GFX_ICE
	anim_bgp $1b
	anim_sound 0, 0, SFX_LEER
	anim_obj ANIM_OBJ_GLIMMER, 52, 80, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GLIMMER, 60, 84, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
	anim_sound 0, 1, SFX_PSYCHIC
	anim_wait 24
	anim_obj ANIM_OBJ_ICE_BUILDUP, 132, 72, $10
.loop
	anim_sound 0, 1, SFX_SHINE
	anim_wait 12
	anim_loop 5, .loop
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_wait 24
	anim_ret

BattleAnim2_ThunderKick:
	; Play Rough's slot for Thunder Kick users: a kick that lands with two bolts
	; of lightning
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_LIGHTNING
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 1, SFX_JUMP_KICK
	anim_obj ANIM_OBJ_KICK, 112, 44, $0
	anim_setobj $1, $2
	anim_wait 14
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $2, $0
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER3, 152, 68, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $2
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER1, 120, 68, $0
	anim_wait 64
	anim_ret

BattleAnim2_TropKick:
	; Dizzy Punch's slot for Trop Kick users: a kick that sends petals and leaves
	; flying
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_PLANT, ANIM_GFX_PETALS
	anim_sound 0, 1, SFX_JUMP_KICK
	anim_obj ANIM_OBJ_KICK, 112, 44, $0
	anim_setobj $1, $2
	anim_wait 14
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 4
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $28
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $10
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $dc
	anim_wait 4
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $90
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $1c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $e8
	anim_wait 56
	anim_ret

BattleAnim2_BlazeKick:
	; Icicle Crash's slot for Blaze Kick users: the kick lands, the target catches
	; fire, and then the flames burst out of it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_FIRE
	anim_sound 0, 1, SFX_JUMP_KICK
	anim_obj ANIM_OBJ_KICK, 112, 44, $0
	anim_setobj $1, $2
	anim_wait 14
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 24
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_BURNED, 136, 56, $10
	anim_obj ANIM_OBJ_BURNED, 136, 56, $90
	anim_wait 24
	anim_sound 0, 1, SFX_BURN
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 48
	anim_ret

BattleAnim2_PowderSnow:
	; Ember's slot for Powder Snow users: a spray of snow blows at the target and
	; frosts it over
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_1gfx ANIM_GFX_ICE
.loop
	anim_sound 6, 2, SFX_SHINE
	anim_obj ANIM_OBJ_POWDER_SNOW, 64, 88, $23
	anim_wait 2
	anim_sound 6, 2, SFX_SHINE
	anim_obj ANIM_OBJ_POWDER_SNOW, 64, 80, $24
	anim_wait 2
	anim_sound 6, 2, SFX_SHINE
	anim_obj ANIM_OBJ_POWDER_SNOW, 64, 96, $23
	anim_wait 2
	anim_loop 2, .loop
	anim_bgeffect ANIM_BG_WHITE_HUES, $0, $8, $0
	anim_wait 40
	anim_obj ANIM_OBJ_ICE_BUILDUP, 136, 74, $10
	anim_wait 64
	anim_ret

BattleAnimSub2_QuickAttack:
	; Quick Attack's speed lines (BattleAnimSub_QuickAttack is in another bank)
	anim_obj ANIM_OBJ_SPEED_LINE, 24, 88, $2
	anim_obj ANIM_OBJ_SPEED_LINE, 32, 88, $1
	anim_obj ANIM_OBJ_SPEED_LINE, 40, 88, $0
	anim_obj ANIM_OBJ_SPEED_LINE, 48, 88, $80
	anim_obj ANIM_OBJ_SPEED_LINE, 56, 88, $81
	anim_obj ANIM_OBJ_SPEED_LINE, 64, 88, $82
	anim_ret

BattleAnim2_Trailblaze:
	; Flame Charge's slot for Trailblaze users: leaves rustle up around the user,
	; which dashes out of them like Quick Attack and strikes the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_3gfx ANIM_GFX_PLANT, ANIM_GFX_HIT, ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_GRASS_RUSTLE
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $dc
	anim_wait 12
	anim_sound 0, 0, SFX_GRASS_RUSTLE
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $90
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $1c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 48, 100, $e8
	anim_wait 40
	anim_clearobjs
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 12
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 4
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $dc
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $90
	anim_wait 8
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 48
	anim_ret

; Let's Go partner moves (see PartnerMoves in engine/battle/move_variants.asm)

BattleAnim2_ZippyZap:
	; Lick's slot: the user crackles with electricity, blinks across the field, and
	; zaps the target from three sides before it can react
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_LIGHTNING
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_THUNDER_WAVE, 48, 92, $0
	anim_wait 20
	anim_clearobjs
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 12
	anim_clearobjs
	anim_wait 1
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_HIT_YFIX, 120, 44, $0
	anim_wait 6
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 52, $0
	anim_wait 6
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 64, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 16
	anim_ret

BattleAnim2_FloatyFall:
	; Drill Peck's slot: the user floats up out of sight among drifting feathers,
	; then drops onto the target from high above
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_YELLOW
	anim_1gfx ANIM_GFX_U_TURN ; too big to load along with ANIM_GFX_MISC
	anim_sound 0, 0, SFX_WING_ATTACK
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_wait 8
	anim_sound 0, 0, SFX_RETURN
	anim_obj ANIM_OBJ_BLUR_VERTICAL_UP, 48, 84, $30
	anim_wait 20
	anim_clearobjs
	anim_wait 1
	anim_1gfx ANIM_GFX_MISC
	anim_obj ANIM_OBJ_ROOST, 32, 56, $0
	anim_wait 8
	anim_obj ANIM_OBJ_ROOST, 60, 48, $0
	anim_wait 8
	anim_obj ANIM_OBJ_ROOST, 46, 40, $0
	anim_wait 48
	anim_clearobjs
	anim_wait 1
	anim_1gfx ANIM_GFX_U_TURN
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLUR_VERTICAL_DOWN, 136, 0, $10
	anim_wait 10
	anim_clearobjs
	anim_wait 1
	anim_1gfx ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 120, 64, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 152, 64, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 16
	anim_ret

BattleAnim2_SplishySplash:
	; Flash Cannon's slot for Pikachu: a wave charged with electricity rolls over
	; the target and crackles around it
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_1gfx ANIM_GFX_BUBBLE
	anim_bgeffect ANIM_BG_SURF, $0, $0, $0
	anim_obj ANIM_OBJ_SURF,  11, 0,  13, 0, $88
	anim_sound 0, 1, SFX_SURF
	anim_wait 56
	anim_incobj 1
	anim_wait 28
	anim_incbgeffect ANIM_BG_SURF
	anim_wait 1
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_3gfx ANIM_GFX_BUBBLE, ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $dc
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 12
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 56
	anim_ret

BattleAnim2_BouncyBubble:
	; Mega Drain's slot: one huge bubble sways over to the target and bursts, and
	; the energy it soaked up flows back to the user
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_2gfx ANIM_GFX_BIG_BUBBLE, ANIM_GFX_BUBBLE
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_BIG_BUBBLE, 64, 92, $0
	anim_wait 24
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_wait 24
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_wait 24
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $dc
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_BUBBLE
	anim_1gfx ANIM_GFX_CHARGE
	anim_sound 6, 3, SFX_GIGA_DRAIN
.drain
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 3
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 4
	anim_obj ANIM_OBJ_ABSORB, 136, 32, $4
	anim_wait 3
	anim_loop 6, .drain
	anim_wait 32
	anim_ret

BattleAnim2_BuzzyBuzz:
	; Infernal Parade's slot: the user sends out buzzing waves of electricity that
	; shake the target and cling to it
	anim_3gfx ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION, ANIM_GFX_PSYCHIC
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 44, 88, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $1, $0
.buzz
	anim_sound 6, 2, SFX_SUPERSONIC
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_wait 4
	anim_loop 8, .buzz
	anim_wait 24
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_sound 0, 1, SFX_THUNDERBOLT
	anim_obj ANIM_OBJ_THUNDER_WAVE, 136, 52, $0
	anim_wait 20
	anim_bgp $1b
	anim_incobj 3
	anim_wait 64
	anim_bgp $e4
	anim_ret

BattleAnim2_SizzlySlide:
	; Low Kick's slot: the user wreathes itself in flames, slides across the
	; field in a blazing streak, and leaves the target burning
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.flames
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 48, 104, $0
	anim_wait 8
	anim_loop 5, .flames
	anim_wait 32
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 1
	anim_clearobjs
	anim_wait 1
	anim_3gfx ANIM_GFX_SPEED, ANIM_GFX_U_TURN, ANIM_GFX_FIRE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_FIRE
	anim_sound 6, 2, SFX_THROW_BALL
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 12
	anim_clearobjs
	; the slide, with flames left behind along the way
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BLUR_DIAGONAL, 64, 92, $14
	anim_wait 6
	anim_obj ANIM_OBJ_BURNED, 76, 92, $6
	anim_wait 5
	anim_obj ANIM_OBJ_BURNED, 96, 80, $6
	anim_wait 5
	anim_obj ANIM_OBJ_BURNED, 116, 70, $6
	anim_wait 2
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_FIRE, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 12
	anim_clearobjs
	anim_sound 0, 1, SFX_BURN
	anim_obj ANIM_OBJ_BURNED, 136, 56, $10
	anim_obj ANIM_OBJ_BURNED, 136, 56, $90
	anim_wait 24
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 40
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 4
	anim_ret

BattleAnim2_GlitzyGlow:
	; Extrasensory's slot: waves of telekinetic light strike the target, and what
	; remains of the light forms a screen in front of the user
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_2gfx ANIM_GFX_PSYCHIC, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_ALTERNATE_HUES, $0, $2, $0
.waves
	anim_sound 6, 2, SFX_PSYCHIC
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_wait 8
	anim_loop 5, .waves
	anim_wait 24
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 124, 40, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 148, 60, $0
	anim_wait 6
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 136, 48, $0
	anim_wait 24
	anim_incbgeffect ANIM_BG_ALTERNATE_HUES
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_REFLECT
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_LIGHT_SCREEN
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 0, 0, SFX_FLASH
	anim_obj ANIM_OBJ_SCREEN, 72, 80, $0
	anim_wait 4
	anim_call BattleAnimSub2_ScreenSparkle
	anim_wait 48
	anim_ret

BattleAnimSub2_ScreenSparkle:
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $0
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $8
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $10
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $18
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $20
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $28
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $30
	anim_obj ANIM_OBJ_DAZZLE, 72, 80, $38
	anim_ret

BattleAnim2_BaddyBad:
	; Air Slash's slot: the field goes dark as the user acts up and lashes out with
	; wicked energy, then it hides behind a reflecting wall
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DARK_PULSE
	anim_2gfx ANIM_GFX_OBJECTS_2, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_bgp $1b
	anim_sound 0, 1, SFX_SPITE
	anim_obj ANIM_OBJ_DARK_PULSE_E,  52, 92, $0
	anim_obj ANIM_OBJ_DARK_PULSE_SE, 48, 96, $8
	anim_obj ANIM_OBJ_DARK_PULSE_S,  44, 96, $10
	anim_obj ANIM_OBJ_DARK_PULSE_SW, 40, 96, $18
	anim_obj ANIM_OBJ_DARK_PULSE_W,  36, 92, $20
	anim_obj ANIM_OBJ_DARK_PULSE_NW, 40, 88, $28
	anim_obj ANIM_OBJ_DARK_PULSE_N,  44, 88, $30
	anim_obj ANIM_OBJ_DARK_PULSE_NE, 48, 88, $38
	anim_wait 48
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_FAINT
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 24
	anim_bgp $e4
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_REFLECT
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_REFLECT
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_YELLOW
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SCREEN, 72, 80, $0
	anim_wait 4
	anim_call BattleAnimSub2_ScreenSparkle
	anim_wait 48
	anim_ret

BattleAnim2_SappySeed:
	; Crabhammer's slot: a giant stalk sprouts under the target amid flying leaves
	; and petals, scattering seeds that take root in it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_3gfx ANIM_GFX_PLANT, ANIM_GFX_HIT, ANIM_GFX_PETALS
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_LEECH_SEED, 48, 80, $20
	anim_wait 8
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_LEECH_SEED, 48, 80, $30
	anim_wait 8
	anim_sound 16, 2, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_LEECH_SEED, 48, 80, $28
	anim_wait 40
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_Y, $30, $2, $0
	anim_sound 0, 1, SFX_STRENGTH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 6
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $5c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $10
	anim_wait 4
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $dc
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $e8
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 52, $9c
	anim_wait 24
	anim_sound 0, 1, SFX_CHARGE
	anim_wait 64
	anim_ret

BattleAnim2_FreezyFrost:
	; Flash Cannon's slot for Eevee: a freezing black haze gathers over the target,
	; and small shards of ice rain down from it, wiping every stat change off the
	; field
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_HAZE, ANIM_GFX_ICE
	anim_sound 0, 1, SFX_SURF
	anim_obj ANIM_OBJ_FROST_CLOUD, 116, 20, $0
	anim_wait 8
	anim_obj ANIM_OBJ_FROST_CLOUD, 148, 18, $0
	anim_wait 8
	anim_obj ANIM_OBJ_FROST_CLOUD, 132, 14, $0
	anim_wait 8
	anim_obj ANIM_OBJ_FROST_CLOUD, 132, 24, $0
	anim_wait 32
	anim_bgeffect ANIM_BG_WHITE_HUES, $0, $8, $0
.hail
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_FALLING_ICE, 120, 32, $10
	anim_wait 5
	anim_obj ANIM_OBJ_FALLING_ICE, 144, 28, $10
	anim_wait 5
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_FALLING_ICE, 132, 34, $10
	anim_wait 5
	anim_obj ANIM_OBJ_FALLING_ICE, 152, 32, $10
	anim_wait 5
	anim_obj ANIM_OBJ_FALLING_ICE, 112, 30, $10
	anim_wait 5
	anim_loop 5, .hail
	anim_wait 48
	anim_ret

BattleAnim2_SparklySwirl:
	; Strange Steam's slot: a sparkling, scented whirlwind wraps the target, then
	; its fragrance settles over the user's side and soothes it
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_BRIGHT_PINK
	anim_2gfx ANIM_GFX_SMOKE_PUFF, ANIM_GFX_SHINE
	anim_sound 0, 0, SFX_SWEET_SCENT
.swirl
	anim_obj ANIM_OBJ_STEAM_WAVE_RED, 64, 92, $0
	anim_wait 6
	anim_obj ANIM_OBJ_STEAM_WAVE_RED, 64, 92, $20
	anim_wait 6
	anim_loop 3, .swirl
	anim_wait 28
	anim_sound 6, 2, SFX_SWEET_SCENT
.engulf
	anim_obj ANIM_OBJ_STEAM_ENGULF_RED, 132, 68, $0
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_ENGULF_RED, 132, 68, $20
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 120, 40, $0
	anim_obj ANIM_OBJ_STEAM_ENGULF_RED, 132, 68, $10
	anim_wait 4
	anim_obj ANIM_OBJ_STEAM_ENGULF_RED, 132, 68, $30
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 148, 60, $0
	anim_loop 4, .engulf
	anim_wait 24
	anim_clearobjs
	anim_bgeffect ANIM_BG_CYCLE_MID_OBPALS_GRAY_AND_YELLOW, $0, $0, $0
.soothe
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER, 24, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 56, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 24, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 56, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 40, 84, $0
	anim_wait 5
	anim_loop 2, .soothe
	anim_wait 32
	anim_ret

BattleAnim2_Strength:
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SIGNAL_BEAM_RED
	anim_2gfx ANIM_GFX_BULK_UP, ANIM_GFX_HIT
	anim_battlergfx_2row
; the user bulks up
	anim_sound 0, 0, SFX_SQUEAK
	anim_obj ANIM_OBJ_BULK_UP, 48, 88, $0
	anim_wait 32
.flex
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $08, $2, $0
	anim_sound 0, 0, SFX_HORN_ATTACK
	anim_wait 20
	anim_loop 2, .flex
	anim_clearobjs
; then charges in with a flurry of blows
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_TARGET, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 124, 44, $0
	anim_wait 3
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 146, 60, $0
	anim_wait 3
	anim_obj ANIM_OBJ_HIT_YFIX, 146, 60, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 146, 40, $0
	anim_wait 3
	anim_obj ANIM_OBJ_HIT_YFIX, 146, 40, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 124, 60, $0
	anim_wait 3
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 60, $0
	anim_wait 16
; and finishes with a heavy punch
	anim_bgeffect ANIM_BG_TACKLE, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $4, $0
	anim_obj ANIM_OBJ_PUNCH, 136, 52, $0
	anim_wait 5
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 20
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_TARGET, $0
	anim_wait 5
	anim_incobj 2 ; the target's lower row
	anim_wait 1
	anim_ret

BattleAnim2_PartingShot:
	; Teleport's slot for Parting Shot users: the user wags a finger, then rants in
	; dark waves, fuming, which leaves the target fuming too
	anim_3gfx ANIM_GFX_TAUNT, ANIM_GFX_NOISE, ANIM_GFX_MISC
	anim_obj ANIM_OBJ_TAUNT, 72, 76, $0
	anim_sound 0, 0, SFX_SQUEAK
	anim_wait 30
	anim_sound 0, 0, SFX_SQUEAK
	anim_wait 24
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_DARK_PULSE
	anim_cry $0
.rant
	anim_obj ANIM_OBJ_USER_ANGER, 20, 72, $0
	anim_sound 6, 2, SFX_LEER
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_wait 16
	anim_sound 6, 2, SFX_LEER
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_wait 16
	anim_loop 2, .rant
	anim_wait 8
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 1, SFX_KINESIS_2
	anim_obj ANIM_OBJ_ANGER, 108, 44, $0
	anim_wait 16
	anim_sound 0, 1, SFX_KINESIS_2
	anim_obj ANIM_OBJ_ANGER, 148, 36, $0
	anim_wait 32
	anim_ret

BattleAnim2_Coaching:
	; Teleport's slot for Coaching users: the user claps its hands, then fires up its
	; team with a glow of fighting spirit and a rallying shout
	anim_1gfx ANIM_GFX_OBJECTS
	anim_obj ANIM_OBJ_ENCORE_HAND, 48, 84, $90
	anim_obj ANIM_OBJ_ENCORE_HAND, 48, 84, $10
	anim_sound 0, 0, SFX_ENCORE
	anim_wait 48
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BULK_UP
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_NOISE
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT, $0, $1, $40
	anim_call BattleAnim2_NoRetreatFocus
	anim_call BattleAnim2_NoRetreatFocus
	anim_wait 8
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT
	anim_call BattleAnim2_ShowMon_0
	anim_cry $0
.shout
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_wait 16
	anim_loop 3, .shout
	anim_wait 16
	anim_ret

BattleAnim2_Dazzle:
	; Lights gather in front of the user, then a flash
	; bursts into glimmers around the target
	anim_2gfx ANIM_GFX_SHINE, ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $0
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $8
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $10
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $18
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $20
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $28
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $30
	anim_obj ANIM_OBJ_DAZZLE, 44, 88, $38
	anim_wait 48
	anim_sound 0, 1, SFX_FLASH
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $6, $20
.loop
	anim_obj ANIM_OBJ_GLIMMER, 116, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 148, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 148, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 116, 72, $0
	anim_wait 5
	anim_loop 2, .loop
	anim_wait 24
	anim_ret

BattleAnim2_Dazzled:
	; Confusion's ducks circle the dazzled Pokemon (the user of this animation)
	; while pink lights sparkle around it
	anim_2gfx ANIM_GFX_STATUS, ANIM_GFX_SHINE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PINK
	anim_sound 0, 0, SFX_KINESIS
	anim_obj ANIM_OBJ_CHICK,   5, 4,   7, 0, $15
	anim_obj ANIM_OBJ_CHICK,   5, 4,   7, 0, $aa
	anim_obj ANIM_OBJ_CHICK,   5, 4,   7, 0, $bf
.loop
	; one glimmer at a time, to fit in OAM along with the ducks
	anim_obj ANIM_OBJ_GLIMMER, 24, 72, $0
	anim_wait 16
	anim_obj ANIM_OBJ_GLIMMER, 60, 100, $0
	anim_wait 16
	anim_obj ANIM_OBJ_GLIMMER, 64, 68, $0
	anim_wait 16
	anim_loop 2, .loop
	anim_ret

BattleAnim2_TailSlap:
	; Double Slap's slot for Tail Slap users: the user swings its tail, which hits
	; the target from alternating sides
	anim_1gfx ANIM_GFX_HIT
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_wait 8
	anim_sound 0, 1, SFX_DOUBLE_SLAP
	anim_jumpif $1, .alternate
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 144, 48, $0
	anim_jump .hit
.alternate
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 120, 48, $0
.hit
	anim_wait 8
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_0
	anim_ret

BattleAnim2_Flatter:
	; The user applauds the target, which beams with pride
	anim_2gfx ANIM_GFX_OBJECTS, ANIM_GFX_SHINE
	anim_obj ANIM_OBJ_ENCORE_HAND, 48, 84, $90
	anim_obj ANIM_OBJ_ENCORE_HAND, 48, 84, $10
	anim_sound 0, 0, SFX_ENCORE
	anim_wait 64
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER, 116, 40, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 148, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 132, 52, $0
	anim_wait 32
	anim_ret

BattleAnim2_FlipTurn:
	; Bug Bite's slot for Flip Turn users: the user darts over, bursts against the
	; target in a splash of water, and flips back
	anim_1gfx ANIM_GFX_SPEED
	anim_sound 0, 0, SFX_SURF
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 12
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_1gfx ANIM_GFX_U_TURN
	anim_obj ANIM_OBJ_BLUR_DIAGONAL, 64, 92, $18
	anim_wait 8
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_BUBBLE
	anim_wait 1
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 132, 56, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 20
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_WATER
	anim_1gfx ANIM_GFX_U_TURN
	anim_wait 1
	anim_sound 0, 0, SFX_RETURN
	anim_obj ANIM_OBJ_BLUR_VERTICAL_UP, 132, 30, $30
	anim_wait 32
	anim_clearobjs
	anim_obj ANIM_OBJ_BLUR_VERTICAL_DOWN, 48, 0, $10
	anim_wait 16
	anim_clearobjs
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_ret

BattleAnim2_FirstImpression:
	; Fake Out's slot for First Impression users: the user spots its chance, is gone
	; in a flash, and lands one heavy blow before the target can react
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_EXCLAMATION
	anim_1gfx ANIM_GFX_EXCLAMATION
	anim_sound 0, 0, SFX_FORESIGHT
	anim_obj ANIM_OBJ_EXCLAMATION, 72, 64, $0
	anim_wait 32
	anim_clearobjs
	anim_wait 1
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_HIT
	anim_sound 0, 0, SFX_MENU
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_call BattleAnimSub2_QuickAttack
	anim_wait 16
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $3, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 8
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 60, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 8
	anim_ret

BattleAnim2_BodyPress:
	; Foul Play's slot for Body Press users: the user leaps out of sight, comes down
	; from above, and squashes the target under its whole weight
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BROWN
	anim_1gfx ANIM_GFX_U_TURN
	anim_sound 0, 0, SFX_RETURN
	anim_bgeffect ANIM_BG_HIDE_MON, $0, $1, $0
	anim_obj ANIM_OBJ_BLUR_VERTICAL_UP, 48, 92, $30
	anim_wait 24
	anim_clearobjs
	anim_wait 8
	anim_clearopponenthud ; the HUD shares the squashed lines; it comes back after the animation
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_BODY_PRESS, 136, 0, -32
	anim_wait 22
	anim_bgeffect ANIM_BG_SQUASH_MON, $0, BG_EFFECT_TARGET, $10
	anim_sound 0, 1, SFX_STRENGTH
	anim_wait 15
	anim_clearobjs
	anim_wait 1
	anim_1gfx ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 60, $0
	anim_wait 8
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_YFIX, 116, 64, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 156, 64, $0
	anim_wait 32
	anim_incbgeffect ANIM_BG_SQUASH_MON
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, $1, $0
	anim_wait 8
	anim_ret

BattleAnim2_StrengthSap:
	; Trick's slot for Strength Sap users: the target's flexed arms go slack, a
	; blow breaks them, and the user soaks up its strength as it turns pale
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ATTACK
	anim_2gfx ANIM_GFX_BULK_UP, ANIM_GFX_HIT
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_obj ANIM_OBJ_BULK_DOWN, 136, 52, $0
	anim_wait 32
	anim_sound 0, 1, SFX_SQUEAK
	anim_wait 28
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $6, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $2, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 16
	anim_clearobjs
	anim_wait 1
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_METALLIC
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ATTACK
	anim_2gfx ANIM_GFX_CHARGE, ANIM_GFX_SHINE
	anim_sound 6, 3, SFX_GIGA_DRAIN
	anim_obj ANIM_OBJ_ABSORB_CENTER, 44, 88, $0
.drain
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 5
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 5
	anim_obj ANIM_OBJ_ABSORB, 136, 32, $4
	anim_wait 5
	anim_loop 5, .drain
	anim_wait 32
	anim_clearobjs
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GREEN
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER, 24, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 56, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 24, 104, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 56, 64, $0
	anim_wait 32
	anim_ret

BattleAnim2_EerieImpulse:
	; Captivate's slot for Eerie Impulse users: the user crackles in the dark and
	; sends out slow, unsettling pulses
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_2gfx ANIM_GFX_LIGHTNING, ANIM_GFX_PSYCHIC
	anim_bgp $1b
	anim_sound 0, 0, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 44, 88, $0
	anim_wait 24
.pulse
	anim_sound 6, 2, SFX_KINESIS_2
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_wait 12
	anim_loop 4, .pulse
	anim_wait 24
	anim_wait 16
	anim_bgp $e4
	anim_wait 8
	anim_ret

BattleAnim2_CottonGuard:
	; Barrier's slot for Cotton Guard users: tufts of cotton drift down onto the
	; user and pile up around it into thick padding
	anim_1gfx ANIM_GFX_COTTON
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_COTTON
	anim_sound 0, 0, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_COTTON_FALL, 32, 72, $0
	anim_wait 12
	anim_obj ANIM_OBJ_COTTON_FALL, 64, 68, $0
	anim_wait 12
	anim_obj ANIM_OBJ_COTTON_FALL, 48, 64, $0
	anim_wait 32
	anim_clearobjs
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 48, 72, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 32, 76, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 64, 78, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 28, 92, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 68, 94, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 48, 88, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 34, 108, $0
	anim_wait 6
	anim_sound 0, 0, SFX_POWDER
	anim_obj ANIM_OBJ_COTTON_GUARD, 62, 108, $0
	anim_wait 6
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $1, $0
	anim_sound 0, 0, SFX_MENU
	anim_wait 40
	anim_ret

BattleAnim2_HeatWave:
	; Petal Dance's slot for Heat Wave users: the screen reddens in the heat as a
	; burning wind streams from the user, then flames engulf the target
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_HEAT_STREAK
	anim_3gfx ANIM_GFX_HAZE, ANIM_GFX_FIRE, ANIM_GFX_WIND_BG
	anim_bgeffect ANIM_BG_HEAT_OVERLAY, $0, $0, $0
	anim_sound 0, 0, SFX_RAZOR_WIND
	; red streaks, which keep blowing across the screen
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 56, $c
	anim_obj ANIM_OBJ_AGILITY, 8, 88, $8
	anim_wait 14
.loop
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 76, $4
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 92, $4
	anim_wait 6
	anim_obj ANIM_OBJ_DRAGONBREATH, 56, 80, $4
	anim_wait 6
	anim_sound 6, 2, SFX_EMBER
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 84, $4
	anim_wait 6
	anim_obj ANIM_OBJ_DRAGONBREATH, 56, 98, $4
	anim_wait 6
	anim_loop 4, .loop
	anim_wait 8
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $1, $0
.engulf
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 136, 72, $1
	anim_wait 5
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 120, 72, $1
	anim_wait 5
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 152, 72, $1
	anim_wait 5
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 128, 72, $1
	anim_wait 5
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 144, 72, $1
	anim_wait 5
	anim_loop 4, .engulf
	anim_wait 24
	anim_incbgeffect ANIM_BG_HEAT_OVERLAY
	anim_wait 18
	anim_ret

BattleAnim2_FocusPunch:
	; Ceaseless Edge's slot for Focus Punch users: in the dark, energy pours into
	; the user as it focuses. Then the punch lands: the screen inverts and shakes
	; as the fist keeps flashing in a fiery burst.
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_HIT, ANIM_GFX_GLOW
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 0, SFX_SWORDS_DANCE
.focus
	; the energy flashes. This doesn't use ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW,
	; because that can't be stopped before the punch.
	anim_obp0 $90
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 56, 90, $30
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 88, $38
	anim_wait 4
	anim_obp0 $e4
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 88, $18
	anim_wait 4
	anim_obp0 $90
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 40, 90, $20
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 88, $28
	anim_wait 4
	anim_obp0 $e4
	anim_obj ANIM_OBJ_ENERGY_ORB, 44, 88, $8
	anim_wait 4
	anim_loop 5, .focus
	; a glow builds up in the user
	anim_sound 0, 0, SFX_SWORDS_DANCE
	anim_obj ANIM_OBJ_SLOW_GROWING_GLOW, 44, 92, $0
.glow
	anim_obp0 $90
	anim_wait 3
	anim_obp0 $e4
	anim_wait 3
	anim_loop 6, .glow
	anim_clearobjs
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 28
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_bgp $1b
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $40, $2, $0
.impact
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 136, 56, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 6
	anim_obj ANIM_OBJ_PUNCH, 136, 56, $0
	anim_wait 6
	anim_loop 5, .impact
	anim_wait 4
	anim_bgp $e4
	anim_wait 16
	anim_ret

BattleAnim2_PlasmaFists:
	; Drill Peck's slot for Plasma Fists users: blue plasma crackles around the
	; user in the dark, then a flurry of fists hits with sparks flying, and the
	; last blow brings down lightning
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_LIGHTNING, ANIM_GFX_EXPLOSION
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SIGNAL_BEAM_BLUE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SIGNAL_BEAM_BLUE
	anim_bgp $1b
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 48, 88, $0
	anim_wait 24
	anim_sound 0, 0, SFX_ZAP_CANNON
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 48, 88, $0
	anim_wait 24
	anim_clearobjs
	anim_bgp $e4
	anim_wait 4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $1, $0
.flurry
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 124, 44, $0
	anim_wait 4
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_BULLET_PUNCH, 148, 60, $0
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 124, 44, $0
	anim_wait 4
	anim_sound 0, 1, SFX_COMET_PUNCH
	anim_obj ANIM_OBJ_BULLET_PUNCH, 148, 40, $0
	anim_wait 4
	anim_sound 0, 1, SFX_SPARK
	anim_obj ANIM_OBJ_BULLET_PUNCH, 124, 64, $0
	anim_obj ANIM_OBJ_SPARKS_CIRCLE, 148, 60, $0
	anim_wait 4
	anim_loop 2, .flurry
	anim_wait 8
	anim_clearobjs
	anim_wait 1
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_PUNCH, 136, 52, $0
	anim_wait 6
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $8, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $30, $3, $0
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 52, $0
	anim_wait 6
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER3, 136, 68, $0
	anim_wait 16
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 40
	anim_ret

BattleAnim2_ShackleShot:
	; Crabhammer's slot for Shackle Shot users: in the dark, ghostly flames
	; gather around the user, which looses an arrow of shadow; where it strikes,
	; chains rise around the target one by one and pull tight
	anim_4gfx ANIM_GFX_HORN, ANIM_GFX_HIT, ANIM_GFX_FIRE, ANIM_GFX_CHAIN
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_WILL_O_WISP
	anim_bgp $1b
	anim_sound 0, 0, SFX_SPITE
	anim_obj ANIM_OBJ_BURNED, 32, 88, $10
	anim_obj ANIM_OBJ_BURNED, 64, 88, $90
	anim_wait 36
	anim_clearobjs
	; the arrow flies
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHACKLE_ARROW, 64, 84, $28
	anim_wait 12
	anim_clearobjs
	; and strikes
	anim_sound 0, 1, SFX_HORN_ATTACK
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 56, $0
	anim_obj ANIM_OBJ_BURNED, 116, 56, $10
	anim_obj ANIM_OBJ_BURNED, 148, 56, $90
	anim_wait 24
	anim_clearobjs
	; objects 1-6 are gone, so the chains are 7-9
	anim_sound 0, 1, SFX_SHARPEN
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 68, $0
	anim_wait 10
	anim_sound 0, 1, SFX_SHARPEN
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 58, $0
	anim_wait 10
	anim_sound 0, 1, SFX_SHARPEN
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 48, $0
	anim_wait 14
	anim_sound 0, 1, SFX_BIND
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_incobj 7
	anim_incobj 8
	anim_incobj 9
	anim_wait 48
	anim_bgp $e4
	anim_ret

BattleAnim2_ShackleShotHurt:
	; the chains appear around the target and pull tight
	anim_1gfx ANIM_GFX_CHAIN
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PURPLE
	anim_sound 0, 1, SFX_SHARPEN
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 68, $0
	anim_wait 6
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 58, $0
	anim_wait 6
	anim_obj ANIM_OBJ_SHACKLE_CHAIN, 132, 48, $0
	anim_wait 10
	anim_sound 0, 1, SFX_BIND
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_incobj 1
	anim_incobj 2
	anim_incobj 3
	anim_wait 40
	anim_ret

BattleAnim2_DrumBeating:
	; Leech Life's slot for Drum Beating users: the user beats its stump drum, and
	; every beat drives a root out of the ground into the target, until three come
	; up at once and strike it again and again
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_DRUM
	anim_5gfx ANIM_GFX_DRUM, ANIM_GFX_DRUMSTICK, ANIM_GFX_DRUM_ROOT, ANIM_GFX_NOISE, ANIM_GFX_HIT
	; the drumsticks have to come before the drum to be drawn in front of it
	anim_obj ANIM_OBJ_DRUMSTICK_LEFT, 64, 88, 12
	anim_obj ANIM_OBJ_DRUMSTICK_RIGHT, 80, 88, 0
	anim_obj ANIM_OBJ_DRUM, 72, 104, $0
.intro
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_obj ANIM_OBJ_BELLY_DRUM_NOTE, 72, 92, $f8
	anim_wait 12
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_obj ANIM_OBJ_BELLY_DRUM_NOTE, 72, 92, $e8
	anim_wait 12
	anim_loop 2, .intro
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 124, 72, $3
	anim_wait 5
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_HIT_YFIX, 128, 52, $0
	anim_wait 7
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 148, 72, $83
	anim_wait 5
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_HIT_YFIX, 144, 52, $0
	anim_wait 7
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 132, 72, $4
	anim_wait 5
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 44, $0
	anim_wait 7
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 152, 72, $83
	anim_wait 5
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 56, $0
	anim_wait 7
	anim_sound 0, 0, SFX_BELLY_DRUM
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $8, $2, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 120, 72, $3
	anim_wait 5
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 56, $0
	anim_wait 7
	anim_wait 12
	anim_clearobjs
	anim_wait 1
	anim_3gfx ANIM_GFX_DRUM_ROOT, ANIM_GFX_PLANT, ANIM_GFX_HIT
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_obj ANIM_OBJ_DRUM_ROOT, 120, 72, $4
	anim_obj ANIM_OBJ_DRUM_ROOT, 152, 72, $84
	anim_wait 4
	anim_obj ANIM_OBJ_DRUM_ROOT, 136, 76, $5
	anim_wait 6
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_HIT_YFIX, 124, 44, $0
	anim_wait 7
	anim_sound 0, 1, SFX_DOUBLE_KICK
	anim_obj ANIM_OBJ_HIT_YFIX, 148, 52, $0
	anim_wait 7
	anim_sound 0, 1, SFX_MEGA_KICK
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 48, $0
	anim_wait 8
	anim_sound 0, 1, SFX_VINE_WHIP
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $28
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $d0
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $10
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $dc
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $5c
	anim_obj ANIM_OBJ_RAZOR_LEAF, 136, 52, $90
	anim_wait 56
	anim_ret

BattleAnim2_SparklingAria:
	; Bug Buzz's slot for Sparkling Aria users: on the user's song, bubbles and a few
	; notes rise off the screen. They come down on the target: the bubbles merge into
	; one big bubble while the notes circle it. It glimmers until it pops.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ARIA
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	; the notes and the big bubble have to stay first, since they are still in use
	; when the glimmers replace the small bubbles
	anim_3gfx ANIM_GFX_NOISE, ANIM_GFX_BIG_BUBBLE, ANIM_GFX_BUBBLE
	anim_sound 16, 2, SFX_SING
.rise
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE, 48, 92, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE_SMALL, 28, 92, $10
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_NOTE2, 64, 92, $20
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE, 36, 92, $30
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE_SMALL, 68, 92, $8
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE, 58, 92, $18
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_NOTE, 32, 92, $28
	anim_wait 5
	anim_obj ANIM_OBJ_ARIA_RISING_BUBBLE_SMALL, 44, 92, $38
	anim_wait 5
	anim_loop 2, .rise
	anim_wait 12
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $30
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $2a
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $36
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $33
	anim_wait 6
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $2c
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $38
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE, 136, 56, $28
	anim_wait 4
	anim_obj ANIM_OBJ_ARIA_FORMING_BUBBLE, 136, 56, $32
	anim_wait 4
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $2e
	anim_wait 8
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $34
	anim_wait 2
	anim_sound 16, 2, SFX_BUBBLE_BEAM
	anim_wait 3
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE2, 136, 56, $28
	anim_wait 3
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $29
	anim_wait 8
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $31
	anim_wait 8
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $36
	anim_wait 2
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE, 136, 56, $28
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $2d
	anim_wait 6
	anim_obj ANIM_OBJ_ARIA_BIG_BUBBLE, 136, 56, $0
	anim_wait 2
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE, 136, 56, $32
	anim_wait 8
	anim_obj ANIM_OBJ_ARIA_FALLING_BUBBLE_SMALL, 136, 56, $2b
	anim_wait 36
	anim_3gfx ANIM_GFX_NOISE, ANIM_GFX_BIG_BUBBLE, ANIM_GFX_SHINE
	; one glimmer at a time, or there would be too many sprites for the big bubble
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 124, 46, $0
	anim_wait 15
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 148, 64, $0
	anim_wait 15
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 140, 42, $0
	anim_wait 15
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 124, 64, $0
	anim_wait 15
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 148, 48, $0
	anim_wait 15
	anim_obj ANIM_OBJ_GLIMMER_YFIX, 136, 56, $0
	anim_wait 15
	anim_clearobjs
	anim_wait 1
	anim_2gfx ANIM_GFX_BUBBLE, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $2
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_sound 0, 1, SFX_HYDRO_PUMP
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $dc
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 56, $90
	anim_wait 10
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 48, $1c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 48, $e4
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 48, $54
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 48, $9c
	anim_wait 32
	anim_ret

BattleAnim2_TorchSong:
	; Fiery Dance's slot for Torch Song users: flames flare up around the user as it
	; sings, and burning notes and embers drift over to the target. The notes circle
	; it as the fire closes in, until it all goes up in a burst of flames.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_FIRE
	anim_2gfx ANIM_GFX_NOISE, ANIM_GFX_FIRE
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 48, 104, $0
	anim_wait 8
	anim_obj ANIM_OBJ_SACRED_FIRE, 48, 104, $0
	anim_wait 16
	anim_sound 16, 2, SFX_SING
.sing
	anim_obj ANIM_OBJ_SING, 64, 92, $0
	anim_wait 6
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 92, $4
	anim_wait 6
	anim_obj ANIM_OBJ_SING, 64, 92, $1
	anim_wait 6
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 84, $4
	anim_wait 6
	anim_obj ANIM_OBJ_SING, 64, 92, $2
	anim_wait 6
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 98, $4
	anim_wait 6
	anim_loop 2, .sing
	; the last notes go on to circle the target
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE, 136, 56, $28
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 92, $4
	anim_wait 11
	anim_obj ANIM_OBJ_SING, 64, 92, $1
	anim_wait 10
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE2, 136, 56, $28
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 84, $4
	anim_wait 11
	anim_obj ANIM_OBJ_SING, 64, 92, $2
	anim_wait 10
	anim_obj ANIM_OBJ_ARIA_CIRCLING_NOTE, 136, 56, $28
	anim_obj ANIM_OBJ_DRAGONBREATH, 64, 98, $4
	anim_wait 16
.engulf
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 136, 72, $1
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 120, 72, $1
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 152, 72, $1
	anim_wait 6
	anim_loop 4, .engulf
	anim_wait 16
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $2, $0
	anim_sound 0, 1, SFX_EGG_BOMB
.burst
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $10
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 12
	anim_clearobjs
	anim_sound 0, 1, SFX_BURN
	anim_loop 3, .burst
	anim_wait 16
	anim_ret

BattleAnim2_WaterShuriken:
	; Icicle Spear's slot for Water Shuriken users: each hit throws one spinning
	; star of water that bursts on the target, alternating between two spots
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BUBBLE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_3gfx ANIM_GFX_WATER_SHURIKEN, ANIM_GFX_BUBBLE, ANIM_GFX_HIT
	anim_jumpif $1, .alternate
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_WATER_SHURIKEN, 64, 88, $88
	anim_wait 17
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_HIT_YFIX, 136, 52, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 52, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 52, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 52, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 136, 52, $e8
	anim_wait 20
	anim_ret

.alternate
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_WATER_SHURIKEN, 56, 100, $88
	anim_wait 18
	anim_sound 0, 1, SFX_WATER_GUN
	anim_obj ANIM_OBJ_HIT_YFIX, 130, 60, $0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 130, 60, $28
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 130, 60, $5c
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 130, 60, $d0
	anim_obj ANIM_OBJ_BUBBLE_SPLASH, 130, 60, $e8
	anim_wait 20
	anim_ret

BattleAnim2_AirCutter:
	; Acid's slot for Air Cutter users: three crescents of wind fly at the target
	; one after another, each cutting it as it passes through
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_2gfx ANIM_GFX_BIG_WHIP, ANIM_GFX_CUT
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_WIND_BLADE, 44, 96, $18
	anim_wait 6
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_WIND_BLADE, 44, 84, $18
	anim_wait 6
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_WIND_BLADE, 44, 104, $18
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 152, 40, $0
	anim_wait 6
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 120, 40, $0
	anim_wait 6
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_UP_RIGHT, 120, 68, $0
	anim_wait 32
	anim_ret

BattleAnim2_EerieSpell:
	; Hydro Pump's slot for Eerie Spell users: in the dark, the user's eyes gleam and
	; it chants, sending out slow rings of sound. The target warps as spirits circle
	; it, and they carry off its power.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PURPLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_PINK
	anim_2gfx ANIM_GFX_SHINE, ANIM_GFX_PSYCHIC
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_sound 0, 0, SFX_LEER
	anim_obj ANIM_OBJ_GLIMMER, 48, 80, $0
	anim_wait 4
	anim_obj ANIM_OBJ_GLIMMER, 60, 80, $0
	anim_wait 28
.chant
	anim_sound 6, 2, SFX_KINESIS_2
	anim_obj ANIM_OBJ_WAVE, 64, 88, $2
	anim_wait 12
	anim_loop 4, .chant
	anim_wait 16
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
	anim_wait 24
	anim_clearobjs
	anim_wait 1
	anim_1gfx ANIM_GFX_ANGELS
	anim_sound 0, 1, SFX_SPITE
	anim_obj ANIM_OBJ_NIGHTMARE, 132, 40, $0
	anim_obj ANIM_OBJ_NIGHTMARE, 132, 40, $20
	anim_wait 88
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_clearobjs
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_Electroweb:
	; Mystic Fire's slot for Electroweb users: strands of web shoot at the target, a
	; net opens over it, and electricity runs through the net
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_YELLOW
	anim_2gfx ANIM_GFX_WEB, ANIM_GFX_LIGHTNING
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 0, $0
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  11, 0, $0
	anim_wait 4
	anim_sound 6, 2, SFX_MENU
	anim_obj ANIM_OBJ_STRING_SHOT,   8, 0,  10, 4, $0
	anim_wait 24
	anim_sound 0, 1, SFX_SPIDER_WEB
	anim_obj ANIM_OBJ_SPIDER_WEB_YFIX, 132, 48, $0
	anim_wait 24
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 132, 52, $0
.loop
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $3
	anim_wait 32
	anim_loop 2, .loop
	anim_wait 16
	anim_ret

BattleAnim2_FlowerTrick:
	; Feint Attack's slot for Flower Trick users: the user tosses a bouquet, the
	; lights go down, and a spotlight falls on the target as it gets the flowers,
	; which go off in a burst of petals
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_BOUQUET
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SPOTLIGHT
	anim_4gfx ANIM_GFX_BOUQUET, ANIM_GFX_PETALS, ANIM_GFX_EXPLOSION, ANIM_GFX_SPOTLIGHT
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $1, $0 ; keep the target lit
	anim_wait 8
	; the bouquet has to come before the spotlight to be drawn in front of it
	anim_sound 6, 2, SFX_THROW_BALL
	anim_obj ANIM_OBJ_BOUQUET, 64, 78, $16
	anim_wait 24
	anim_sound 0, 1, SFX_PUSH_BUTTON
	anim_obj ANIM_OBJ_SPOTLIGHT, 132, 44, $0
	anim_wait 24
	anim_sound 0, 1, SFX_TWINKLE
	anim_wait 52
	anim_clearobjs
	anim_wait 1
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $3, $0
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 136, 56, $0
	anim_wait 6
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $28
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $5c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $10
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $e8
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 128, 48, $0
	anim_wait 8
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $9c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $d0
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_EXPLOSION2, 144, 62, $0
	anim_wait 12
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_wait 56
	anim_ret

BattleAnim2_KowtowCleave:
	; Rage's slot for Kowtow Cleave users: night falls and a pair of evil eyes opens
	; over the user, then it cleaves the target twice with the blade on its head
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_THROAT_CHOP
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_EVIL_EYES
	anim_3gfx ANIM_GFX_CUT, ANIM_GFX_HIT, ANIM_GFX_EVIL_EYES
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 28
	anim_sound 0, 0, SFX_MEAN_LOOK
	anim_obj ANIM_OBJ_EVIL_EYES, 53, 72, $0
	anim_wait 72
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $10, $2, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 152, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_LEFT, 148, 36, $0
	anim_wait 28
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $18, $4, $0
	anim_sound 0, 1, SFX_CUT
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 116, 40, $0
	anim_obj ANIM_OBJ_CUT_LONG_DOWN_RIGHT, 120, 36, $0
	anim_wait 6
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 32
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_clearobjs
	anim_wait 24
	anim_ret

BattleAnim2_ThroatChop:
	; Octazooka's slot for Throat Chop users: in the dark, like Night Slash, a hand
	; flies sideways into the target's throat. A red line crosses it and the neck snaps.
	; The hand and the line stay there, shaking, while the head drops to the side.
	anim_3gfx ANIM_GFX_HIT, ANIM_GFX_CUT, ANIM_GFX_WIND_BG
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_THROAT_CHOP
	anim_bgp $1b
	anim_obp0 $1b
	; the player's side shares a row with the foe, so the user is kept in place as objects
	anim_battlergfx_2row
	anim_obp1 $1b
	anim_clearopponenthud ; the HUD shares the moved lines; it comes back after the animation
	anim_bgeffect ANIM_BG_BATTLEROBJ_1ROW, $0, BG_EFFECT_USER, $0
	anim_wait 6
	anim_obj ANIM_OBJ_AGILITY, 8, 24, $10
	anim_obj ANIM_OBJ_AGILITY, 8, 88, $8
	anim_wait 4
	anim_obj ANIM_OBJ_AGILITY, 8, 32, $6
	anim_obj ANIM_OBJ_AGILITY, 8, 80, $4
	anim_wait 12
	anim_obj ANIM_OBJ_THROAT_CHOP_HAND, 136, 44, $10
	anim_wait 15
	anim_sound 63, 1, SFX_THROAT_CHOP ; on both speakers
	anim_obj ANIM_OBJ_THROAT_CHOP_LINE, 112, 44, $0
	anim_wait 8
	anim_bgeffect ANIM_BG_BREAK_NECK, $0, BG_EFFECT_TARGET, $0
	anim_wait 6 ; let the chop be heard before the crack
	anim_sound 0, 1, SFX_EGG_CRACK
	anim_wait 66
	anim_incobj 6 ; hand
	anim_incobj 7 ; line
	anim_wait 28
	anim_incbgeffect ANIM_BG_BREAK_NECK
	anim_wait 1
	anim_bgeffect ANIM_BG_SHOW_MON, $0, BG_EFFECT_USER, $0
	anim_wait 4
	anim_ret

BattleAnim2_TailGlow:
	; Quiver Dance's slot for Tail Glow users: in the dark, a light on the user
	; blinks three times, then stays lit as energy rises from its flashing body
	anim_3gfx ANIM_GFX_GLOW, ANIM_GFX_CHARGE, ANIM_GFX_SHINE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_bgp $1b
	anim_wait 8
.blink
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SMALL_GLOW, 24, 96, $0
	anim_wait 18
	anim_clearobjs
	anim_wait 10
	anim_loop 3, .blink
	anim_bgp $e4
	anim_wait 4
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 63, 1, SFX_GAME_FREAK_LOGO_GS
	anim_obj ANIM_OBJ_SMALL_GLOW, 24, 96, $0
.loop
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 56, 90, $30
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 40, 90, $20
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 60, 106, $10
	anim_wait 4
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 36, 106, $0
	anim_wait 4
	anim_loop 4, .loop
	anim_wait 16
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 16
	anim_ret

BattleAnim2_SpellWard:
	; Amnesia's slot for Spellbind users: night falls and the user gives its wand
	; a wave. The wand flies a lap around the user, leaving a star at each corner
	; of a six-sided ward, which then springs up and glints.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SPELLBIND
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_3gfx ANIM_GFX_SPELLBIND, ANIM_GFX_SPEED, ANIM_GFX_SPELL_WARD
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_obj ANIM_OBJ_SPELLBIND_WAND, 64, 88, $0
	anim_wait 4
	anim_sound 0, 0, SFX_SPELLBIND_CAST
.wave
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $3c
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $28
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $34
	anim_wait 6
	anim_loop 2, .wave
	anim_clearobjs
	; the wand's lap takes 64 frames
	anim_obj ANIM_OBJ_SPELL_WARD_WAND, 34, 98, $0
	anim_wait 5
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_GOLD, 67, 100, $0
	anim_wait 11
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_PINK, 48, 112, $0
	anim_wait 11
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_BLUE, 29, 100, $0
	anim_wait 10
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_GOLD, 29, 76, $0
	anim_wait 11
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_PINK, 48, 64, $0
	anim_wait 11
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_SPELL_WARD_STAR_BLUE, 67, 76, $0
	anim_wait 5
	anim_clearobjs
	; the stars join up into the ward
	anim_sound 0, 0, SFX_PROTECT
	anim_obj ANIM_OBJ_SPELL_WARD_HEX, 48, 88, $0
	anim_wait 5
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $5
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $1b
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $25
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $3b
	anim_wait 60
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_ArcaneBloom:
	; Roost's slot for Spellbind users: night falls and the user gives its wand a
	; wave. The wand flies a lap around it, trailing sparks that open a golden magic
	; circle. Healing petals gather inside and form a flower bud.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SPELLBIND
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ARCANE_BLOOM
	anim_3gfx ANIM_GFX_SPELLBIND, ANIM_GFX_SPEED, ANIM_GFX_ARCANE_BLOOM
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_obj ANIM_OBJ_SPELLBIND_WAND, 64, 88, $0
	anim_wait 4
	anim_sound 0, 0, SFX_SPELLBIND_CAST
.wave
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $3c
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $28
	anim_wait 6
	anim_obj ANIM_OBJ_SPELLBIND_GLINT, 78, 78, $34
	anim_wait 6
	anim_loop 2, .wave
	anim_clearobjs
	; the wand's lap takes 64 frames
	anim_sound 0, 0, SFX_GAME_FREAK_LOGO_GS
	anim_obj ANIM_OBJ_SPELL_WARD_WAND, 34, 98, $0
	anim_wait 5
	anim_obj ANIM_OBJ_WIND_SPARKLE, 67, 100, $8
	anim_wait 11
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 112, $10
	anim_wait 11
	anim_obj ANIM_OBJ_WIND_SPARKLE, 29, 100, $18
	anim_wait 10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 29, 76, $28
	anim_wait 11
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 64, $30
	anim_wait 11
	anim_obj ANIM_OBJ_WIND_SPARKLE, 67, 76, $38
	anim_wait 5
	anim_clearobjs
	anim_sound 0, 0, SFX_SPELLBIND_SEAL
	anim_obj ANIM_OBJ_SPELLBIND_CIRCLE, 48, 88, $0
	anim_wait 16
	anim_sound 0, 0, SFX_FULL_HEAL
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $20
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $21
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $22
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $23
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $24
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $25
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $26
	anim_obj ANIM_OBJ_ARCANE_PETAL_IN, 48, 88, $27
	anim_wait 60
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_ARCANE_BLOOM, 48, 88, $0
	anim_wait 48
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_ArcaneBloomBoost:
	; the bud lights up in its magic circle and takes in five lights in the colors of
	; the five stats, then blooms over its user and scatters its petals
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SPELLBIND
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ATTACK
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_DEFENSE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_SPEED
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SP_ATTACK
	anim_setobjpal PAL_BATTLE_OB_BROWN, PAL_BTLCUSTOM_SP_DEFENSE
	anim_2gfx ANIM_GFX_SPELLBIND, ANIM_GFX_ARCANE_BLOOM
	anim_obj ANIM_OBJ_SPELLBIND_CIRCLE, 48, 88, $0
	anim_obj ANIM_OBJ_ARCANE_BLOOM, 48, 88, $0
	anim_wait 6
	anim_sound 0, 0, SFX_SPELLBIND_SEAL
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_POISON, 48, 88, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_PARALYSIS, 48, 88, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_SLEEP, 48, 88, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_FREEZE, 48, 88, $1c
	anim_wait 13
	anim_obj ANIM_OBJ_SPELLBIND_LIGHT_BURN, 48, 88, $1c
	anim_wait 16
	anim_incobj 3
	anim_incobj 4
	anim_incobj 5
	anim_incobj 6
	anim_incobj 7
	; the circle is gone by the time the flower opens, as both don't fit on screen
	anim_wait 30
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ARCANE_BLOOM
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ARCANE_BLOOM
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_incobj 2
	anim_wait 34
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $0
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $8
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $10
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $18
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $20
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $28
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $30
	anim_obj ANIM_OBJ_ARCANE_PETAL_OUT, 48, 88, $38
	anim_wait 40
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 16
	anim_ret

BattleAnim2_AuroraVeil:
	; Foresight's slot for Aurora Veil users: night falls and curtains of green, blue
	; and pink light ripple down in front of the user, glittering with ice
	anim_2gfx ANIM_GFX_SPEED, ANIM_GFX_REFLECT
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_EVASION
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_MOONBLAST
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_SP_ATTACK
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_ICE
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_sound 0, 0, SFX_GAME_FREAK_LOGO_GS
.loop
	anim_obj ANIM_OBJ_AURORA_GREEN, 72, 80, $0
	anim_wait 10
	anim_obj ANIM_OBJ_AURORA_BLUE, 80, 80, $0
	anim_wait 10
	anim_obj ANIM_OBJ_AURORA_PINK, 64, 80, $0
	anim_wait 10
	anim_loop 4, .loop
	anim_wait 8
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_AURORA_GREEN, 72, 80, $0
	anim_wait 4
	anim_call BattleAnimSub2_ScreenSparkle
	anim_wait 40
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_Coil:
	; Bulk Up's slot for Coil users: Wrap's coils close around the user one by
	; one and squeeze tight, then its body flashes as strength rises from it
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GRAY
	anim_2gfx ANIM_GFX_ROPE, ANIM_GFX_SPEED
	; these heights mirror each other, so the coils fit either side's user
	anim_sound 0, 0, SFX_MENU
	anim_obj ANIM_OBJ_COIL, 48, 104, $0
	anim_wait 10
	anim_sound 0, 0, SFX_MENU
	anim_obj ANIM_OBJ_COIL, 48, 96, $0
	anim_wait 10
	anim_sound 0, 0, SFX_MENU
	anim_obj ANIM_OBJ_COIL, 48, 88, $0
	anim_wait 10
	anim_sound 0, 0, SFX_BIND
	anim_incobj 1
	anim_incobj 2
	anim_incobj 3
	anim_wait 56
	anim_clearobjs
	anim_wait 4
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_call BattleAnim2_NoRetreatFocus
	anim_call BattleAnim2_NoRetreatFocus
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 16
	anim_ret

BattleAnim2_NobleRoar:
	; Growl's slot for Noble Roar users: the user stands tall in a golden glow
	; as sparkles burst from it, then it lets out a roar in golden waves that
	; shakes the screen
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_3gfx ANIM_GFX_NOISE, ANIM_GFX_PSYCHIC, ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $0
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $8
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $18
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $20
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $28
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 44, 88, $38
	anim_wait 48
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_wait 4
	anim_clearobjs
	anim_cry $1
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $60, $2, $0
.roar
	anim_obj ANIM_OBJ_SOUND, 64, 76, $0
	anim_obj ANIM_OBJ_SOUND, 64, 88, $1
	anim_obj ANIM_OBJ_SOUND, 64, 100, $2
	anim_obj ANIM_OBJ_HYPER_VOICE, 64, 88, $2
	anim_wait 8
	anim_obj ANIM_OBJ_HYPER_VOICE, 64, 88, $2
	anim_wait 12
	anim_loop 5, .roar
	anim_wait 16
	anim_ret

BattleAnim2_MagnetRise:
	; Tailwind's slot for Magnet Rise users: a ring of sparks grows around the
	; user into orbs, then it bobs up and down as magnetic rings circle up and wind
	; streaks rush up past it
	anim_3gfx ANIM_GFX_CHARGE, ANIM_GFX_PSYCHIC, ANIM_GFX_SPEED
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $4, $0
	anim_sound 0, 0, SFX_MAGNET_PULL
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $0
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $8
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $10
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $18
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $20
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $28
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $30
	anim_obj ANIM_OBJ_MAGNET_RISE_ORB, 44, 92, $38
	anim_wait 68
	anim_clearobjs
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_MAGNET_RING
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SPEED
	anim_call BattleAnim2_UserObj_1Row
	anim_sound 0, 0, SFX_MAGNET_RISE
	anim_bgeffect ANIM_BG_FLOAT_MON, $0, BG_EFFECT_USER, $0
.rise
	anim_obj ANIM_OBJ_MAGNET_RISE, 44, 108, $18
	anim_call .Streaks
	anim_loop 6, .rise
	anim_call .Streaks
	anim_wait 23
	anim_incbgeffect ANIM_BG_FLOAT_MON
	anim_call BattleAnim2_ShowMon_1
	anim_ret

.Streaks:
	anim_obj ANIM_OBJ_WIND_STREAK, 24, 102, $6
	anim_wait 3
	anim_obj ANIM_OBJ_WIND_STREAK, 60, 102, $5
	anim_wait 3
	anim_obj ANIM_OBJ_WIND_STREAK, 38, 102, $6
	anim_wait 3
	anim_obj ANIM_OBJ_WIND_STREAK, 72, 102, $5
	anim_wait 3
	anim_ret

BattleAnim2_Aromatherapy:
	; Heal Bell's slot for Aromatherapy users: flowers and sparkles drift over to
	; the user on the scent as it glows yellow and green, and the screen turns
	; light green
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GRASSWHISTLE
	anim_3gfx ANIM_GFX_FLOWER, ANIM_GFX_SPEED, ANIM_GFX_SHINE
	anim_sound 0, 0, SFX_AROMATHERAPY
	anim_bgeffect ANIM_BG_GREEN_OVERLAY, $0, $5, $0
	; anim_setbgpal resets the displayed palettes, so it has to be on the same
	; frame as a step of the overlay (here, the last one of its fade in)
	anim_wait 8
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_AROMATHERAPY
	anim_bgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING, $0, BG_EFFECT_USER, $40
.loop
	anim_obj ANIM_OBJ_AROMATHERAPY_FLOWER, 145, 88, $20
	anim_wait 8
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_BLUE, 145, 92, $20
	anim_wait 6
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_GREEN, 145, 84, $20
	anim_wait 6
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_BLUE, 145, 88, $20
	anim_wait 8
	anim_obj ANIM_OBJ_AROMATHERAPY_FLOWER, 145, 88, $0
	anim_wait 8
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_GREEN, 145, 84, $0
	anim_wait 6
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_BLUE, 145, 92, $0
	anim_wait 6
	anim_obj ANIM_OBJ_AROMATHERAPY_SPARKLE_GREEN, 145, 88, $0
	anim_wait 8
	anim_loop 2, .loop
	anim_wait 68
	anim_obj ANIM_OBJ_GLIMMER, 44, 64, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 24, 96, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 56, 104, $0
	anim_wait 24
	anim_incbgeffect ANIM_BG_CYCLE_MON_LIGHT_DARK_REPEATING
	anim_wait 1
	anim_incbgeffect ANIM_BG_GREEN_OVERLAY
	anim_wait 0
	anim_setbgpal PAL_BATTLE_BG_USER, PAL_BTLCUSTOM_DEFAULT
	anim_wait 16
	anim_ret

BattleAnim2_MagusRobe:
	; Heal Bell's slot for Magus Robe users: night falls and a robe of light fades in
	; around the user, which glimmers as the team is healed
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_MAGUS_ROBE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_PINK
	anim_3gfx ANIM_GFX_MAGUS_ROBE, ANIM_GFX_SPEED, ANIM_GFX_SHINE
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_wait 24
	anim_sound 0, 0, SFX_GAME_FREAK_LOGO_GS
	anim_obj ANIM_OBJ_MAGUS_ROBE, 48, 100, $0
	anim_wait 28
	anim_sound 0, 0, SFX_SPELLBIND_SEAL
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $5
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $10
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $1b
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $25
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $30
	anim_obj ANIM_OBJ_WIND_SPARKLE, 48, 88, $3b
	anim_wait 53
	anim_sound 0, 0, SFX_FULL_HEAL
	; one glimmer at a time, as more don't fit on screen along with the robe
.loop
	anim_obj ANIM_OBJ_GLIMMER, 44, 64, $0
	anim_wait 13
	anim_obj ANIM_OBJ_GLIMMER, 24, 96, $0
	anim_wait 13
	anim_obj ANIM_OBJ_GLIMMER, 64, 88, $0
	anim_wait 13
	anim_loop 2, .loop
	anim_incobj 1
	anim_wait 28
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_PowerTrick:
	; Belly Drum's slot for Power Trick users: a sword and a shield, in the colors
	; of Attack and Defense, circle the user and trade places
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_ATTACK
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_DEFENSE
	anim_3gfx ANIM_GFX_POWER_TRICK_SWORD, ANIM_GFX_POWER_TRICK_SHIELD, ANIM_GFX_SHINE
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_POWER_TRICK_SWORD, 44, 88, $20
	anim_obj ANIM_OBJ_POWER_TRICK_SHIELD, 44, 88, $0
	anim_wait 24
	anim_bgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING, $0, $1, $40
.spin
	anim_sound 0, 0, SFX_SWITCH_POCKETS
	anim_wait 8
	anim_loop 6, .spin
	anim_incbgeffect ANIM_BG_FADE_MON_TO_LIGHT_REPEATING
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_GLIMMER, 20, 80, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 68, 80, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 20, 100, $0
	anim_wait 5
	anim_obj ANIM_OBJ_GLIMMER, 68, 100, $0
	anim_wait 32
	anim_ret

BattleAnim2_Boil:
	; Moonblast's slot for Boil users: the target simmers in rising heat. Bubbles
	; start slow and few, then come faster and thicker, turning from blue to red,
	; until it's at a full boil. The bubbling sound speeds up along with them.
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BUBBLE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_GREY_SMOKE
	anim_3gfx ANIM_GFX_FIRE, ANIM_GFX_BUBBLE, ANIM_GFX_SMOKE_PUFF
	anim_obj ANIM_OBJ_BOIL_FLAME, 120, 72, $0
	anim_obj ANIM_OBJ_BOIL_FLAME, 144, 72, $0
	anim_wait 20
	; the first bubbles
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 128, 72, $8
	anim_wait 22
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 144, 72, $8
	anim_wait 20
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 118, 72, $a
	anim_wait 18
	; simmering
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BOILING_1
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 136, 72, $10
	anim_wait 16
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 122, 72, $10
	anim_wait 14
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BOILING_2
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 146, 72, $12
	anim_wait 12
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 130, 72, $16
	anim_wait 11
	; the target turns red and starts to shake
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_HEAT_STREAK
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_call .Bubbling
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BOILING_3
	anim_call .Bubbling
	; a full boil
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_BOILING_4
	anim_bgeffect ANIM_BG_HEAT_OVERLAY, $0, $0, $0
	anim_call .FullBoil
	anim_call .FullBoil
	anim_call .FullBoil
	anim_clearobjs
	anim_incbgeffect ANIM_BG_HEAT_OVERLAY
.steam
	anim_obj ANIM_OBJ_SCALD_STEAM, 120, 48, $30
	anim_wait 4
	anim_obj ANIM_OBJ_SCALD_STEAM, 144, 38, $30
	anim_wait 4
	anim_obj ANIM_OBJ_SCALD_STEAM, 132, 56, $30
	anim_wait 4
	anim_loop 3, .steam
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 28
	anim_ret

.Bubbling:
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 118, 72, $1c
	anim_wait 5
	anim_obj ANIM_OBJ_BOIL_BUBBLE, 140, 72, $1e
	anim_wait 5
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 128, 72, $a0
	anim_wait 5
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 148, 72, $20
	anim_wait 4
	anim_ret

.FullBoil:
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
.boiling
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 132, 72, $30
	anim_wait 2
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 116, 72, $b8
	anim_wait 3
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 146, 72, $bc
	anim_wait 2
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 120, 72, $34
	anim_wait 3
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 130, 72, $bc
	anim_wait 2
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 148, 72, $30
	anim_wait 2
	anim_obj ANIM_OBJ_BOIL_BIG_BUBBLE, 138, 72, $b4
	anim_wait 3
	anim_loop 2, .boiling
	anim_ret

BattleAnim2_FreezeDry:
	; Flamethrower's slot for Freeze-Dry users: a freezing mist blows over the
	; target, ice crystals rise around it and freeze it solid, then the ice shatters
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ICE
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ICE_BLOCK
	anim_3gfx ANIM_GFX_ICE, ANIM_GFX_HAZE, ANIM_GFX_ICE_BLOCK
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 80, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 88, $4
	anim_wait 8
	anim_obj ANIM_OBJ_ICE_BLOCK, 132, 44, $0
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_ICE
.grow
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 80, $4
	anim_wait 4
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 96, $4
	anim_wait 4
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_SHOOTING_MIST, 64, 88, $4
	anim_wait 4
	anim_loop 4, .grow
	anim_wait 8
	; frozen solid
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_WHITE, $0, $4, $1
	anim_sound 0, 1, SFX_GLASS_TING
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_FROZEN
	anim_obj ANIM_OBJ_ICE_BLOCK, 132, 44, $1
	anim_wait 24
	anim_sound 0, 1, SFX_SHINE
	anim_wait 40
	; shatter
	anim_clearobjs
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_ICE
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $1
	anim_sound 0, 1, SFX_GLASS_TING_2
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 60, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 60, $9c
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 44, $5c
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 44, $e8
	anim_obj ANIM_OBJ_ICE_SPLASH, 132, 52, $d0
	anim_obj ANIM_OBJ_ICE_SPLASH, 116, 40, $5c
	anim_obj ANIM_OBJ_ICE_SPLASH, 148, 40, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 116, 60, $9c
	anim_obj ANIM_OBJ_ICE_SPLASH, 148, 60, $e8
	anim_wait 36
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_ret

BattleAnim2_SteelEater:
	; Extrasensory's slot for Steel Eater users: purple and green acid splashes over
	; the target, which shines like steel until the acid eats through it. It runs
	; down the target while smoke rises from the corrosion.
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ACCURACY
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_GASTRO_ACID
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_CHARRED
	anim_3gfx ANIM_GFX_POISON, ANIM_GFX_ACID_DRIP, ANIM_GFX_SMOKE_PUFF
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_METALLIC
	anim_sound 0, 1, SFX_SHINE
	anim_wait 24
.spit
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_ACID, 64, 92, $10
	anim_wait 6
	anim_sound 6, 2, SFX_SLUDGE_BOMB
	anim_obj ANIM_OBJ_ACID_GREEN, 64, 92, $10
	anim_wait 6
	anim_loop 3, .spit
	; the acid starts to run down as soon as it touches the target: one bubble, then
	; it sizzles
	anim_sound 0, 1, SFX_TOXIC
	anim_obj ANIM_OBJ_ACID_DRIP, 128, 50, $0
	anim_wait 6
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 138, 54, $0
	anim_wait 6
	anim_sound 0, 1, SFX_CORRODE
	anim_call .Corrode
	anim_call .Corrode
	anim_call .Corrode
	anim_call .Corrode
	anim_wait 36
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_DEFAULT
	anim_wait 4
	anim_ret

.Corrode:
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_ACCURACY
	anim_obj ANIM_OBJ_ACID_DRIP, 121, 54, $0
	anim_obj ANIM_OBJ_CORROSION_SMOKE, 138, 48, $12
	anim_wait 6
	anim_obj ANIM_OBJ_SLUDGE_GREEN, 124, 72, $0
	anim_wait 5
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 134, 50, $0
	anim_obj ANIM_OBJ_CORROSION_SMOKE, 122, 52, $15
	anim_wait 6
	anim_setbgpal PAL_BATTLE_BG_TARGET, PAL_BTLCUSTOM_GASTRO_ACID
	anim_obj ANIM_OBJ_ACID_DRIP, 143, 56, $0
	anim_wait 5
	anim_obj ANIM_OBJ_SLUDGE, 142, 72, $0
	anim_obj ANIM_OBJ_CORROSION_SMOKE, 148, 50, $14
	anim_wait 6
	anim_obj ANIM_OBJ_ACID_DRIP_GREEN, 127, 58, $0
	anim_wait 6
	anim_ret

BattleAnim2_CrystalBolt:
	; Dream Eater's slot for Crystal Bolt users: three glinting crystals float up
	; around the user, shoot at the target and stick in it upright. Then each one is
	; struck by blue lightning.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_CRYSTAL
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_BLUE_BOLT
	anim_2gfx ANIM_GFX_CRYSTAL_SHARD, ANIM_GFX_LIGHTNING
	anim_bgp $1b
	anim_sound 0, 0, SFX_METRONOME
	anim_obj ANIM_OBJ_CRYSTAL_SHARD, 20, 104, 116
	anim_wait 8
	anim_obj ANIM_OBJ_CRYSTAL_SHARD, 44, 96, 132
	anim_wait 8
	anim_obj ANIM_OBJ_CRYSTAL_SHARD, 68, 96, 148
	anim_wait 52
	anim_sound 6, 2, SFX_SHINE
	anim_incobj 3
	anim_wait 11
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_wait 3
	anim_sound 6, 2, SFX_SHINE
	anim_incobj 2
	anim_wait 11
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_wait 3
	anim_sound 6, 2, SFX_SHINE
	anim_incobj 1
	anim_wait 12
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_wait 24
	; the lightning strikes the crystals
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $6, $a
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_CRYSTAL_THUNDER2, 108, 54, $0
	anim_wait 18
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_CRYSTAL_THUNDER1, 132, 50, $0
	anim_wait 18
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_CRYSTAL_THUNDER3, 156, 54, $0
	anim_wait 48
	anim_bgp $e4
	anim_ret

BattleAnim2_RegalBurst:
	; Aura Sphere's slot for Eevee and its evolutions: proud blue flames and rising light
	; surround the user, then a beam wrapped in flames bursts on the target
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_BLUE_FLAME
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_BLUE_FLAME
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_BLUE_FLAME
	anim_3gfx ANIM_GFX_FIRE, ANIM_GFX_CHARGE, ANIM_GFX_BEAM
.aura
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_SACRED_FIRE, 48, 104, $0
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 60, 100, $30
	anim_wait 6
	anim_obj ANIM_OBJ_TINY_RISING_ORB, 36, 100, $10
	anim_wait 6
	anim_loop 5, .aura
	anim_wait 48
	anim_clearobjs
	; the screen flashes blue and the beam shimmers, like Aurora Beam
	anim_bgeffect ANIM_BG_BLUE_FLASHES, $0, $0, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $2, $0
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 64, 92, $0
	anim_wait 4
	anim_obp0 $93
	anim_sound 0, 0, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 80, 84, $0
	anim_obj ANIM_OBJ_BEAM_FLAME, 58, 78, $3
	anim_wait 4
	anim_obp0 $4e
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 96, 76, $0
	anim_obj ANIM_OBJ_BEAM_FLAME, 72, 106, $3
	anim_wait 4
	anim_obp0 $39
	anim_sound 0, 1, SFX_HYPER_BEAM
	anim_obj ANIM_OBJ_BEAM, 112, 68, $0
	anim_obj ANIM_OBJ_BEAM_TIP, 126, 62, $0
	anim_wait 2
.beam_flames
	anim_obj ANIM_OBJ_BEAM_FLAME, 58, 78, $3
	anim_obp0 $e4
	anim_wait 4
	anim_obp0 $93
	anim_wait 3
	anim_obj ANIM_OBJ_BEAM_FLAME, 72, 106, $3
	anim_obp0 $4e
	anim_wait 4
	anim_obp0 $39
	anim_wait 3
	anim_loop 2, .beam_flames
	anim_wait 2
	anim_clearobjs
	anim_obp0 $e4 ; back to normal
	anim_sound 0, 1, SFX_EGG_BOMB
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $10
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_wait 2
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 24
	anim_incbgeffect ANIM_BG_BLUE_FLASHES
	anim_wait 16
	anim_ret

BattleAnim2_StormFront:
	; Draining Kiss's slot for Storm Front users: the sky darkens and rain falls, then
	; the user sends out a thin whirlwind (the old Twister's) that catches the target
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_STORM
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_WATER
	anim_2gfx ANIM_GFX_WIND, ANIM_GFX_WATER
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 1, SFX_RAIN_DANCE
	anim_obj ANIM_OBJ_RAIN, 88, 0, $1
	anim_wait 32
.form
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_STORM_TORNADO, 64, 112, $0
	anim_wait 6
	anim_loop 9, .form
.spin
	anim_sound 0, 0, SFX_RAZOR_WIND
	anim_wait 8
	anim_loop 3, .spin
	; launch it at the target
	anim_incobj 2
	anim_incobj 3
	anim_incobj 4
	anim_incobj 5
	anim_incobj 6
	anim_incobj 7
	anim_incobj 8
	anim_incobj 9
	anim_incobj 10
.travel
	anim_sound 6, 2, SFX_RAZOR_WIND
	anim_wait 8
	anim_loop 9, .travel
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $38, $2, $0
.caught
	anim_sound 0, 1, SFX_RAZOR_WIND
	anim_wait 8
	anim_loop 6, .caught
	anim_sound 0, 1, SFX_WHIRLWIND
	anim_incobj 2
	anim_incobj 3
	anim_incobj 4
	anim_incobj 5
	anim_incobj 6
	anim_incobj 7
	anim_incobj 8
	anim_incobj 9
	anim_incobj 10
	anim_wait 48
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_clearobjs
	anim_wait 8
	anim_ret

BattleAnim2_LaughingGas:
	; Bubble Beam's slot for Laughing Gas users: sweet-smelling, indigo gas drifts
	; over and circles the target, which can't stop laughing
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_LAUGHING_GAS
	anim_1gfx ANIM_GFX_LAUGHING_GAS
	anim_sound 0, 0, SFX_SWEET_SCENT
	; a sixth of a turn apart, so they close into a ring around the target
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 7
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 7
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 7
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 7
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 5
	anim_sound 0, 0, SFX_SWEET_SCENT
	anim_wait 2
	anim_obj ANIM_OBJ_LAUGHING_GAS, 72, 88, $0
	anim_wait 31
	anim_sound 0, 0, SFX_SWEET_SCENT
	anim_wait 33
	anim_bgeffect ANIM_BG_VIBRATE_MON, $0, $0, $0
	anim_sound 0, 1, SFX_LAUGH
	anim_wait 128
	anim_ret

BattleAnim2_RegalShieldBreak:
	; Regal Shield taking a hit: a golden barrier lights up in front of the
	; target, then shatters
	anim_2gfx ANIM_GFX_REFLECT, ANIM_GFX_ICE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_GLOW_YELLOW
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_SCREEN, 132, 52, $0
	anim_wait 32
	anim_clearobjs
	anim_bgeffect ANIM_BG_FLASH_INVERTED, $0, $4, $1
	anim_sound 0, 1, SFX_GLASS_TING_2
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 60, $28
	anim_obj ANIM_OBJ_ICE_SPLASH, 128, 60, $9c
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 44, $5c
	anim_obj ANIM_OBJ_ICE_SPLASH, 136, 44, $e8
	anim_obj ANIM_OBJ_ICE_SPLASH, 132, 52, $d0
	anim_obj ANIM_OBJ_ICE_SPLASH, 116, 40, $5c
	anim_obj ANIM_OBJ_ICE_SPLASH, 148, 40, $28
	anim_wait 40
	anim_ret

BattleAnim2_Grudge:
	; Shell Smash's slot for Grudge users: the user goes dark with spite, then the
	; colors invert as a white piece of its soul tears out of it, until the piece has
	; flown over to the target and sunk into it.
	anim_1gfx ANIM_GFX_ANGELS
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING, $0, $1, $40
	anim_sound 0, 0, SFX_CURSE
	anim_wait 48
	anim_incbgeffect ANIM_BG_FADE_MON_TO_BLACK_REPEATING
	anim_call BattleAnim2_ShowMon_0
	anim_wait 1
	anim_bgp $1b
	anim_obp0 $1c ; white, with a dark face
	anim_sound 0, 0, SFX_SOUL_TEAR
	anim_obj ANIM_OBJ_SOUL_PIECE, 48, 92, $0
	anim_wait 91
	anim_obj ANIM_OBJ_SPITE, 132, 16, $0
	anim_sound 0, 1, SFX_SPITE
	anim_wait 96
	anim_bgp $e4
	anim_ret

BattleAnim2_UnderGrudge:
	; Grudge taking PP: Nightmare's two ghosts circle the haunted Pokemon (the
	; user of this animation) in the dark
	anim_1gfx ANIM_GFX_ANGELS
	anim_bgp $1b
	anim_obp0 $f
	anim_obj ANIM_OBJ_NIGHTMARE, 48, 72, $0
	anim_obj ANIM_OBJ_NIGHTMARE, 48, 72, $a0
	anim_sound 0, 0, SFX_NIGHTMARE
	anim_wait 96
	anim_bgp $e4
	anim_ret

BattleAnim2_Seance:
	; Dazzle's slot for Séance users: night falls, and purple flames light up around
	; the user. Ghosts rise from the circle one after the other, fly over to the
	; target and join a ring around it.
	anim_2gfx ANIM_GFX_SEANCE_GHOST, ANIM_GFX_FIRE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SEANCE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_sound 0, 0, SFX_CURSE
	anim_wait 24
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_SEANCE_FLAME, 48, 100, $10
	anim_wait 6
	anim_obj ANIM_OBJ_SEANCE_FLAME, 48, 100, $1b
	anim_wait 6
	anim_sound 0, 0, SFX_EMBER
	; none straight behind the user, where it would show through white fur or teeth
	anim_obj ANIM_OBJ_SEANCE_FLAME, 48, 100, $25
	anim_wait 6
	anim_obj ANIM_OBJ_SEANCE_FLAME, 48, 100, $3b
	anim_wait 6
	anim_sound 0, 0, SFX_EMBER
	anim_obj ANIM_OBJ_SEANCE_FLAME, 48, 100, $5
	anim_wait 18
.summon
	anim_sound 0, 0, SFX_SPITE
	anim_obj ANIM_OBJ_SEANCE_SUMMON, 48, 80, $0
	anim_wait 16
	anim_loop 4, .summon
	anim_wait 104
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_clearobjs
	anim_wait 24
	anim_ret

BattleAnim2_SeanceDrain:
	; Séance draining HP: the ghosts circle the haunted Pokemon (the target of this
	; animation) and send its HP over to the other side
	anim_2gfx ANIM_GFX_SEANCE_GHOST, ANIM_GFX_CHARGE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SEANCE
	anim_setobjpal PAL_BATTLE_OB_YELLOW, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_bgeffect ANIM_BG_NIGHT_OVERLAY, $0, $0, $0
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $0
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $10
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $20
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $30
	anim_sound 0, 1, SFX_NIGHTMARE
	anim_wait 24
.drain
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 128, 48, $2
	anim_wait 10
	anim_sound 6, 3, SFX_WATER_GUN
	anim_obj ANIM_OBJ_ABSORB, 136, 64, $3
	anim_wait 10
	anim_loop 3, .drain
	anim_wait 32
	anim_incbgeffect ANIM_BG_NIGHT_OVERLAY
	anim_clearobjs
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDanceFire:
	; Power Gem's slot for Revelation Dance users: see BattleAnim2_RevelationDance.
	; Baile Style's strikes in a burst of flames.
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_FIRE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_FIRE
	anim_4gfx ANIM_GFX_SPOTLIGHT, ANIM_GFX_SPEED, ANIM_GFX_HIT, ANIM_GFX_FIRE
	anim_call BattleAnim2_RevelationDance
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_MEGA_PUNCH
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, 136, 56, $0
	anim_wait 8
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $0
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $8
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $10
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $18
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $20
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $28
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $30
	anim_obj ANIM_OBJ_RADIAL_FLAME, 136, 56, $38
	anim_wait 12
.engulf
	anim_sound 0, 1, SFX_EMBER
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 136, 72, $1
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 120, 72, $1
	anim_wait 6
	anim_obj ANIM_OBJ_ENGULFING_FLAME, 152, 72, $1
	anim_wait 6
	anim_loop 3, .engulf
	anim_wait 16
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDanceElectric:
	; Pom-Pom Style's Revelation Dance brings down lightning
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_YELLOW
	anim_3gfx ANIM_GFX_SPOTLIGHT, ANIM_GFX_SPEED, ANIM_GFX_LIGHTNING
	anim_call BattleAnim2_RevelationDance
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER2, 120, 68, $0
	anim_wait 12
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER3, 152, 68, $0
	anim_wait 12
	anim_sound 0, 1, SFX_THUNDER
	anim_obj ANIM_OBJ_THUNDER1, 136, 68, $0
	anim_wait 20
	anim_clearobjs
	anim_sound 0, 1, SFX_THUNDERSHOCK
	anim_obj ANIM_OBJ_SPARKS_CIRCLE_BIG, 136, 56, $0
	anim_wait 40
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDancePsychic:
	; Pa'u Style's Revelation Dance bursts into a pink psychic light
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_ARCANE_BLOOM
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_ARCANE_BLOOM
	anim_4gfx ANIM_GFX_SPOTLIGHT, ANIM_GFX_SPEED, ANIM_GFX_LUMINA_CRASH, ANIM_GFX_SHINE
	anim_call BattleAnim2_RevelationDance
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_PSYCHIC
	anim_obj ANIM_OBJ_LUMINA_CRASH, 136, 56, $0
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $0
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $28
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $10
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $38
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $20
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $8
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $30
	anim_wait 3
	anim_obj ANIM_OBJ_LUMINA_CRASH_TINY, 136, 56, $18
	anim_wait 3
	anim_wait 40
	anim_clearobjs
	anim_wait 1
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDanceGhost:
	; Sensu Style's Revelation Dance calls ghosts, which circle the target and haunt it
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_setobjpal PAL_BATTLE_OB_GRAY, PAL_BTLCUSTOM_SEANCE
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_SEANCE_DRAIN
	anim_4gfx ANIM_GFX_SPOTLIGHT, ANIM_GFX_SPEED, ANIM_GFX_SEANCE_GHOST, ANIM_GFX_FIRE
	anim_call BattleAnim2_RevelationDance
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_CURSE
	anim_obj ANIM_OBJ_SEANCE_FLAME, 132, 60, $5
	anim_obj ANIM_OBJ_SEANCE_FLAME, 132, 60, $10
	anim_obj ANIM_OBJ_SEANCE_FLAME, 132, 60, $1b
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $0
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $15
	anim_obj ANIM_OBJ_SEANCE_GHOST, 132, 52, $2a
	anim_wait 40
	anim_sound 0, 1, SFX_SPITE
	anim_wait 32
	anim_clearobjs
	anim_wait 1
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDanceFairy:
	; Bellossom's Revelation Dance bursts into petals and pink glimmers
	anim_setobjpal PAL_BATTLE_OB_GREEN, PAL_BTLCUSTOM_PINK ; the sparkles and glimmers
	anim_setobjpal PAL_BATTLE_OB_RED, PAL_BTLCUSTOM_PINK ; the petals
	anim_4gfx ANIM_GFX_SPOTLIGHT, ANIM_GFX_SPEED, ANIM_GFX_PETALS, ANIM_GFX_SHINE
	anim_call BattleAnim2_RevelationDance
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $28, $3, $0
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $28
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $5c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $10
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $e8
	anim_wait 6
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $9c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $d0
	anim_wait 6
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_RED, 136, 56, $0
	anim_wait 9
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_RED, 118, 42, $0
	anim_wait 9
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $28
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $10
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $e8
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_RED, 154, 66, $0
	anim_wait 9
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_RED, 150, 38, $0
	anim_wait 9
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $5c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $9c
	anim_obj ANIM_OBJ_PETAL_DANCE_IMPACT, 136, 56, $d0
	anim_sound 0, 1, SFX_SHINE
	anim_obj ANIM_OBJ_GLIMMER_RED, 120, 68, $0
	anim_wait 9
	anim_wait 32
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY
	anim_wait 24
	anim_ret

BattleAnim2_RevelationDance:
	; The part that every style shares: the lights go down, a spotlight falls on the
	; user, and it sways through a slow dance as sparkles in the color of its type
	; circle up around it. It ends in the dark, for the strike to light up.
	; The spotlight leaves room for five more sprites on screen, so no more than
	; that many sparkles are up at a time. Palettes have to be set before the lights go
	; down, because setting one brings the lights back up.
	anim_setobjpal PAL_BATTLE_OB_BLUE, PAL_BTLCUSTOM_SPOTLIGHT
	anim_bgeffect ANIM_BG_DUSK_OVERLAY, $0, $0, $0
	anim_wait 28
	anim_sound 0, 0, SFX_MOONLIGHT
	anim_obj ANIM_OBJ_DANCE_SPOTLIGHT, 48, 84, $0
	anim_wait 16
	anim_bgeffect ANIM_BG_DANCE, $0, $1, $0
	; the dance is three sways of 64 frames
.sway
	anim_sound 0, 0, SFX_SHINE
	anim_obj ANIM_OBJ_DANCE_SPARKLE, 48, 104, $0
	anim_wait 11
	anim_obj ANIM_OBJ_DANCE_SPARKLE, 48, 104, $10
	anim_wait 11
	anim_obj ANIM_OBJ_DANCE_SPARKLE, 48, 104, $20
	anim_wait 10
	anim_loop 5, .sway
	anim_wait 32
	anim_incbgeffect ANIM_BG_DANCE
	anim_wait 8
	anim_incbgeffect ANIM_BG_DUSK_OVERLAY ; darken the user as its spotlight goes out
	anim_clearobjs
	anim_wait 12
	anim_ret

BattleAnim2_FeatherDance:
	; Charm's slot for Feather Dance users: the user sways as in Charm, then a mass
	; of feathers drifts down onto the target
	anim_1gfx ANIM_GFX_MISC
	; the target shares lines with the swaying user, so it is kept in place as objects
	anim_call BattleAnim2_TargetObj_1Row
	anim_bgeffect ANIM_BG_WOBBLE_MON, $0, $1, $0
	anim_sound 0, 0, SFX_ATTRACT
	anim_wait 48
	anim_incbgeffect ANIM_BG_WOBBLE_MON
	anim_call BattleAnim2_ShowMon_0
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_FEATHER_FALL, 132, 24, $0
	anim_wait 12
	anim_obj ANIM_OBJ_FEATHER_FALL, 140, 16, $0
	anim_wait 12
	anim_obj ANIM_OBJ_FEATHER_FALL, 122, 20, $0
	anim_wait 12
	anim_sound 0, 1, SFX_SWEET_SCENT
	anim_obj ANIM_OBJ_FEATHER_FALL, 136, 28, $0
	anim_wait 12
	anim_obj ANIM_OBJ_FEATHER_FALL, 126, 16, $0
	anim_wait 12
	anim_obj ANIM_OBJ_FEATHER_FALL, 138, 22, $0
	anim_wait 104
	anim_ret

BattleAnim2_WingAttack:
	; both wings beat the target, knocking feathers loose
	anim_2gfx ANIM_GFX_HIT, ANIM_GFX_MISC
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, -14, 4,   7, 0, $0
	anim_obj ANIM_OBJ_HIT_YFIX,  14, 4,   7, 0, $0
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $26
	anim_wait 6
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, -14, 0,   7, 0, $0
	anim_obj ANIM_OBJ_HIT_YFIX,  15, 0,   7, 0, $0
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $3a
	anim_wait 6
	anim_sound 0, 1, SFX_WING_ATTACK
	anim_obj ANIM_OBJ_HIT_YFIX, -15, 4,   7, 0, $0
	anim_obj ANIM_OBJ_HIT_YFIX,  15, 4,   7, 0, $0
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $20
	anim_obj ANIM_OBJ_FEATHER_BURST, 132, 56, $0
	anim_wait 60
	anim_ret

BattleAnim2_SonicBoom:
	anim_2gfx ANIM_GFX_WHIP, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_CYCLE_OBPALS_GRAY_AND_YELLOW, $0, $2, $0
.loop
	anim_sound 3, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SONICBOOM_JP, 64, 80, $3
	anim_wait 8
	anim_sound 3, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SONICBOOM_JP, 64, 88, $2
	anim_wait 8
	anim_sound 3, 0, SFX_RAZOR_WIND
	anim_obj ANIM_OBJ_SONICBOOM_JP, 64, 96, $4
	anim_wait 8
	anim_loop 2, .loop
.loop2
	anim_sound 0, 1, SFX_KARATE_CHOP
	anim_obj ANIM_OBJ_HIT_YFIX, 132, 56, $0
	anim_wait 8
	anim_loop 3, .loop2
	anim_wait 8
	anim_ret

BattleAnim2_Psywave:
	anim_1gfx ANIM_GFX_PSYCHIC
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
.loop
	anim_sound 6, 2, SFX_PSYCHIC
	anim_obj ANIM_OBJ_WAVE,   8, 0,  10, 0, $2
	anim_wait 8
	anim_sound 6, 2, SFX_PSYCHIC
	anim_obj ANIM_OBJ_WAVE,   8, 0,  11, 0, $3
	anim_wait 8
	anim_sound 6, 2, SFX_PSYCHIC
	anim_obj ANIM_OBJ_WAVE,   8, 0,  12, 0, $4
	anim_wait 8
	anim_loop 3, .loop
	anim_wait 32
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_wait 4
	anim_ret

BattleAnim2_PsychicFangs:
	; the air warps around the target, then psychic jaws snap shut on it
	anim_2gfx ANIM_GFX_CUT, ANIM_GFX_HIT
	anim_bgeffect ANIM_BG_PSYCHIC, $0, $0, $0
	anim_sound 6, 2, SFX_PSYCHIC
	anim_wait 40
	anim_incbgeffect ANIM_BG_PSYCHIC
	anim_wait 4
	anim_bgeffect ANIM_BG_SHAKE_SCREEN_X, $20, $2, $0
	anim_obj ANIM_OBJ_BITE, -15, 0,   7, 0, $a8
	anim_obj ANIM_OBJ_BITE, -15, 0,   7, 0, $28
	anim_wait 8
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_BIG_YFIX, -14, 0,   6, 0, $18
	anim_wait 16
	anim_sound 0, 1, SFX_BITE
	anim_obj ANIM_OBJ_HIT_BIG_YFIX,  16, 0,   8, 0, $18
	anim_wait 24
	anim_ret
