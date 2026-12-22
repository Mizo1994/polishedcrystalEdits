BattleCommand_trickroom:
	farjp TrickRoomEffect

HandleRoomService:
	call SetFastestTurn
	call .do_it
	call SwitchTurn

.do_it
	call GetUserItemAfterUnnerve
	ld a, b
	cp HELD_ROOM_SERVICE
	ret nz
	; fallthrough
RoomServiceItem:
	ld b, SPEED
	ld a, STAT_SKIPTEXT
	call _ForceLowerStat
	ld a, [wFailedMessage]
	and a
	ret nz

	farcall UseStatItemText
	jmp ConsumeUserItem
