; Here rather than with the other move effects because the Effect Commands bank
; is full.
;
; Dazzled is a special version of confusion: a dazzled Pokemon hurts itself with its
; Sp. Atk against its Sp. Def, instead of its Attack against its Defense. It is
; confusion (SUBSTATUS_CONFUSED) with DAZZLED_F set in the confusion counter, so a
; Pokemon can't be dazzled and confused at once, and whatever prevents or cures
; confusion works on it too.

CheckUserIsDazzled::
; Carry if the user is dazzled. Preserves bc, de and hl.
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	bit SUBSTATUS_CONFUSED, a
	jr z, .no
	ldh a, [hBattleTurn]
	and a
	ld a, [wPlayerConfuseCount]
	jr z, .got_count
	ld a, [wEnemyConfuseCount]
.got_count
	bit DAZZLED_F, a
	jr z, .no
	scf
	ret
.no
	and a
	ret

HandleConfusionTurn::
; Count down the user's confusion before it moves. Carry if it is still confused.
	call CheckUserIsDazzled
	push af
	ldh a, [hBattleTurn]
	and a
	ld hl, wPlayerConfuseCount
	jr z, .got_count
	ld hl, wEnemyConfuseCount
.got_count
	dec [hl]
	ld a, [hl]
	and (1 << DAZZLED_F) - 1
	jr nz, .still_confused

	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	res SUBSTATUS_CONFUSED, [hl]
	pop af
	call PrintConfusedNoMoreText
	and a
	ret

.still_confused
	pop af
	ld hl, IsConfusedText
	jr nc, .got_text
	ld hl, IsDazzledText
.got_text
	call StdBattleTextbox
	xor a
	ld [wNumHits], a
	call GetUserConfusionAnim
	farcall FarPlayBattleAnimation
	scf
	ret

GetTargetConfusionAnim::
; Like GetUserConfusionAnim, but for the target.
	call SwitchTurn
	call GetUserConfusionAnim
	jmp SwitchTurn

GetUserConfusionAnim:
; Return the animation of the user being confused or dazzled in de. Preserves bc and hl.
	call CheckUserIsDazzled
	ld de, ANIM_CONFUSED
	ret nc
	ld de, ANIM_DAZZLED
	ret

CureUserConfusion::
; End the user's confusion and say so.
	call CheckUserIsDazzled
	push af
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	res SUBSTATUS_CONFUSED, [hl]
	pop af
	; fallthrough
PrintConfusedNoMoreText:
; Carry for the dazzled text.
	ld hl, ConfusedNoMoreText
	jr nc, .got_text
	ld hl, DazzledNoMoreText
.got_text
	jmp StdBattleTextbox

PrintHurtItselfText::
	call CheckUserIsDazzled
	ld hl, HurtItselfText
	jr nc, .got_text
	ld hl, HurtItselfDazzledText
.got_text
	jmp StdBattleTextbox

PrintAlreadyConfusedText::
	call SwitchTurn
	call CheckUserIsDazzled
	push af
	call SwitchTurn
	pop af
	ld hl, AlreadyConfusedText
	jr nc, .got_text
	ld hl, AlreadyDazzledText
.got_text
	jmp StdBattleTextbox

StartConfusion::
; Set the target's confusion counter to 2-5 turns, as dazzled if the move does that.
; Returns the text to print in hl, and carry if the move's animation hasn't been
; played yet.
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	ld d, a
	call BattleRandom
	and %11
	inc a
	inc a
	ld e, a
	ld a, d
	ld hl, BecameConfusedText
	cp EFFECT_DAZZLE
	jr z, .dazzle
	cp EFFECT_DAZZLE_HIT
	jr z, .dazzle
	cp EFFECT_FLASH
	jr z, .dazzle
	cp EFFECT_FLATTER
	jr nz, .got_count
.dazzle
	set DAZZLED_F, e
	ld hl, BecameDazzledText
.got_count
	ldh a, [hBattleTurn]
	and a
	ld a, e
	jr z, .enemy
	ld [wPlayerConfuseCount], a
	jr .set_count
.enemy
	ld [wEnemyConfuseCount], a
.set_count
	ld a, d
	cp EFFECT_CONFUSE_HIT
	ret z
	cp EFFECT_DAZZLE_HIT
	ret z
	cp EFFECT_SWAGGER
	ret z
	cp EFFECT_FLATTER
	ret z
	cp EFFECT_ACCURACY_DOWN
	ret z
	cp EFFECT_FLASH
	ret z
	scf
	ret
