; Here rather than with the other move effects because the Effect Commands bank
; is full.

BanefulBunkerPoison:
; The user's move just failed. If that's because the target used Baneful Bunker
; (Minimize's slot for BanefulBunkerUsers) and the move makes contact, the user is
; poisoned.
	ld a, [wAttackMissed]
	cp ATKFAIL_PROTECT
	ret nz
	call HasUserFainted ; (Hi) Jump Kick's crash damage
	ret z
	call CheckContactMove
	ret c

	; the target acted first, so its move data is still that of this turn's move
	call StackCallOpponentTurn
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_BANEFUL_BUNKER
	ret nz
	ld b, 1 ; ignore Substitute
	farcall CanPoisonTarget
	ret nz
	ld b, 1 << PSN
	farjp DisplayAndSetStatusProblem
