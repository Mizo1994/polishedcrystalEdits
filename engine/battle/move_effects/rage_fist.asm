; Rage Fist (Wild Charge's slot for RageFistUsers) has RAGE_FIST_POWER for each time that the
; user was hit since it was sent out, plus one. Unlike in the main games, switching out
; resets the count (see NewBattleMonStatus and NewEnemyMonStatus). Each hit of a
; multi-hit move counts, and hits on a Substitute don't.

CountHitTaken::
; The opponent of the Pokemon whose turn it is took damage from an attack.
; Preserves everything except a.
	push hl
	ldh a, [hBattleTurn]
	xor 1
	call GetHitsTaken
	cp MAX_RAGE_FIST_HITS
	jr nc, .done
	inc [hl]
.done
	pop hl
	ret

RageFistBoost::
; Multiply the damage by the times that the user was hit, plus one. This is done to
; the damage because the power can be too high for a byte.
	ldh a, [hBattleTurn]
	call GetHitsTaken
	and a
	ret z
	ld e, a
	ld hl, wCurDamage
	ld a, [hli]
	ld c, [hl]
	ld b, a
	ld h, a
	ld l, c
.loop
	add hl, bc
	jr c, .overflow
	dec e
	jr nz, .loop
	jr .got_damage
.overflow
	ld hl, $ffff
.got_damage
	ld a, h
	ld [wCurDamage], a
	ld a, l
	ld [wCurDamage + 1], a
	ret

GetHitsTaken:
; input: a = 0 for the player's active Pokemon, 1 for the enemy's
; output: hl = its hit counter, a = [hl]
	and a
	ld hl, wPlayerHitsTaken
	jr z, .got_side
	ld hl, wEnemyHitsTaken
.got_side
	ld a, [hl]
	ret
