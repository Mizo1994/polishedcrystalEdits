; Here rather than with the other move effects because the Effect Commands bank
; is full.

StartFocusPunches:
; At the start of the turn, before anyone acts, whoever selected Focus Punch
; tightens its focus, in the order that they will act.
	ldh a, [hBattleTurn]
	push af
	ld a, [wEnemyGoesFirst]
	ldh [hBattleTurn], a
	call .TightenFocus
	call SwitchTurn
	call .TightenFocus
	pop af
	ldh [hBattleTurn], a
	ret

.TightenFocus:
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	and a ; switching out or using an item: the move's effect isn't up to date
	ret z
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FOCUS_PUNCH
	ret nz
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and SLP_MASK
	ret nz

	xor a
	ld [wNumHits], a
	ld de, FOCUS_ENERGY
	farcall PlayBattleAnimDE_OnlyIfVisible
	ld hl, TighteningFocusText
	jmp StdBattleTextbox

FocusPunchEffect:
; The user can't move if an attack took some of its HP earlier in the turn. Damage
; dealt to its Substitute doesn't count. As in recent games, no PP is used then.
	ld a, [wBattleTurnFlags]
	bit TURNFLAG_TOOK_DAMAGE_F, a
	ret z
	ld hl, LostFocusText
	call StdBattleTextbox
	farjp EndMoveEffect
