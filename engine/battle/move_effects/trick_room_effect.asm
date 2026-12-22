; Here rather than in trick_room.asm because the Effect Commands bank is full.

TrickRoomEffect:
	farcall AnimateCurrentMove

	ld hl, wTrickRoom
	ld a, [hl]
	and a
	ld [hl], 5
	jr z, .new_trick_room
	ld [hl], 0

	ld hl, TrickRoomEndedText
	jmp StdBattleTextbox

.new_trick_room
	ld hl, TrickRoomText
	call StdBattleTextbox
	ldh a, [hBattleTurn]
	push af
	farcall HandleRoomService
	pop af
	ldh [hBattleTurn], a
	ret
