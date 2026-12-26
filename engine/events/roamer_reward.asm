INCLUDE "data/events/roamer_rewards.asm"

RoamerRewardScript::
; Runs after a battle with a roaming Pokémon that wasn't caught.
	callasm RollRoamerReward
	iffalsefwd .no_reward
	opentext
	writetext .LeftSomethingText
	promptbutton
	; RollRoamerReward left the quantity in wStringBuffer2
	verbosegiveitemvar ITEM_FROM_MEM, VAR_STRINGBUFFER2, iffalse_endtext
	endtext

.no_reward
	end

.LeftSomethingText:
	text "The #mon left"
	line "something behind!"
	done

RollRoamerReward:
; If a roamer was just defeated, 50% chance to pick an entry from RoamerRewards.
; Returns the item in hScriptVar (0 if none) and its quantity in wStringBuffer2.
	xor a
	ldh [hScriptVar], a

	; The battle must have been won, not fled from by either side
	ld a, [wBattleResult]
	and a ; WIN, without BATTLERESULT_CAUGHT_POKEMON_F
	ret nz

	call Random
	add a
	ret c

	ld a, ROAMER_REWARDS_TOTAL
	call RandomRange
	ld hl, RoamerRewards
	ld bc, ROAMER_REWARD_LENGTH
.loop
	sub [hl]
	jr c, .got_entry
	add hl, bc
	jr .loop

.got_entry
	inc hl
	ld a, [hli]
	ldh [hScriptVar], a
	ld a, [hli] ; minimum quantity
	ld b, a
	ld a, [hl] ; range size
	call RandomRange
	add b
	ld [wStringBuffer2], a
	ret
