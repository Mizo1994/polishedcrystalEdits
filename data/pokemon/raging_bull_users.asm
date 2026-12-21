; Drill Peck is a shared move slot: Raging Bull (physical, contact) for these
; Pokemon. Same 90 power, 100% accuracy and 15 PP as Drill Peck, but it breaks
; the target's Reflect and Light Screen (like Brick Break), has a 30% chance to
; make the target flinch, and lacks Drill Peck's high critical hit ratio.
; Its type depends on the user's breed: the lists below are checked in
; MoveStatVariants order, so the Paldean breeds come before the whole line.

RagingBullFireUsers:
	dp TAUROS, TAUROS_PALDEAN_FIRE_FORM
	dw 0

RagingBullWaterUsers:
	dp TAUROS, TAUROS_PALDEAN_WATER_FORM
	dw 0

RagingBullFightingUsers:
	dp TAUROS, PALDEAN_FORM
	dw 0

RagingBullUsers:
	dp TAUROS
	dw 0
