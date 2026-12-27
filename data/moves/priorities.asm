MovePriorities:
	; no move is for explicit switch-out
	db NO_MOVE,       10
	db ENDURE,        4
	db PROTECT,       4
	db FAKE_OUT,      3
	db EXTREMESPEED,  2
	db SHADOW_SNEAK_MACH_PUNCH, 1
	db AQUA_JET,      1
	db ICE_SHARD_BULLET_PUNCH, 1
	db QUICK_ATTACK,  1
	db SUCKER_PUNCH,  1
	; everything else 0
	db AVALANCHE,    -4
	db COUNTER,      -5
	db MIRROR_COAT,  -5
	db ROAR_SPELLBIND, -6
	db TELEPORT,     -6
	db TRICK_ROOM,   -7
	db -1

VariantEffectPriorities:
; effects that only a variant of a shared move slot has, checked before the slot
	db EFFECT_SPELLBIND, 0        ; Roar's slot
	db EFFECT_PARTING_SHOT, 0     ; Teleport's slot
	db EFFECT_COACHING, 0         ; Teleport's slot
	db EFFECT_CHILLY_RECEPTION, 0 ; Teleport's slot
	db EFFECT_FAIRY_DUST, 0       ; Teleport's slot
	db EFFECT_POWDER_DUST, 1      ; Taunt's slot
	db EFFECT_FIRST_IMPRESSION, 2 ; Fake Out's slot
	db EFFECT_FOCUS_PUNCH, -3     ; Ceaseless Edge's slot
	db EFFECT_SHELL_TRAP, -3      ; Counter's slot
	db EFFECT_BANEFUL_BUNKER, 4   ; Minimize's slot
	db EFFECT_STORM_FRONT, -6     ; Draining Kiss's slot
	db EFFECT_DRAGON_TAIL, -6     ; High Jump Kick's slot
	db EFFECT_SUPERPOWER, 0       ; Extreme Speed's slot
	db -1
