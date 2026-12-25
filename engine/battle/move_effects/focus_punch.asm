; Here rather than with the other move effects because the Effect Commands bank
; is full.

StartFocusPunches:
; At the start of the turn, before anyone acts, whoever selected Focus Punch
; tightens its focus and whoever selected Shell Trap sets it, in the order that they
; will act.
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
	ld de, FOCUS_ENERGY
	ld hl, TighteningFocusText
	cp EFFECT_FOCUS_PUNCH
	jr z, .got_move
	ld de, ANIM_SHELL_TRAP_SET
	ld hl, SetShellTrapText
	cp EFFECT_SHELL_TRAP
	ret nz
.got_move
	push hl
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	pop hl
	and SLP_MASK
	ret nz

	push hl
	xor a
	ld [wNumHits], a
	farcall PlayBattleAnimDE_OnlyIfVisible
	pop hl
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

ShellTrapEffect:
; Shell Trap (Counter's slot for ShellTrapUsers) only goes off if a physical move took
; some of the user's HP earlier in the turn. Damage dealt to its Substitute doesn't
; count.
	ld a, [wBattleTurnFlags]
	bit TURNFLAG_TOOK_DAMAGE_F, a
	jr z, .failed
	ld a, 1 << PHYSICAL
	farcall HasOpponentDamagedUs
	ret nz
.failed
	ld hl, ShellTrapFailedText
	call StdBattleTextbox
	farjp EndMoveEffect
