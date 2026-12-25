; PoisonPowder is a shared move slot: Poison Gas (Poison, 90% accurate, not a
; powder move, so Grass types, Overcoat and Safety Goggles don't block it) for
; these Pokemon, Toxic Thread for some (see toxic_thread_users.asm), and
; PoisonPowder for everyone else.

PoisonGasUsers:
	dp EKANS
	dp ARBOK
	dp GRIMER ; all forms
	dp MUK ; all forms
	dp KOFFING
	dp WEEZING ; all forms
	dp SALANDIT
	dp SALAZZLE
	dp GASTLY
	dp HAUNTER
	dp GENGAR
	dp DROWZEE
	dp HYPNO
	dp MAGBY
	dp MAGMAR
	dp MAGMORTAR
	dw 0
