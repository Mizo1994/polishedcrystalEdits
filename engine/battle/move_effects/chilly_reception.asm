ChillyReceptionEffect:
; Start hail, then switch out if there's another Pokemon to send in. CoachingEffect
; jumps here if it isn't hailing yet.
	farcall BattleCommand_starthail
	farjp BattleCommand_switchout
