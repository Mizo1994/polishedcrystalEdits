ChillyReceptionEffect:
; Start hail, then switch out. It only fails if it can do neither: it's already
; hailing and the user is the last Pokemon.
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	; without the weather change, this works the same as Coaching (its boost for the
	; replacement goes by the move's effect)
	jr z, CoachingEffect
	farcall BattleCommand_starthail
	farjp BattleCommand_switchout
