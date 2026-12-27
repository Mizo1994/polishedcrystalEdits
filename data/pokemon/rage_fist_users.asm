; Wild Charge is a shared move slot: Rage Fist (Ghost, physical) for these Pokemon.
; Like Wild Charge it makes contact and has 100% accuracy and 10 PP, but it's a punching
; move with no recoil and 50 power, plus 50 for each time that the user was hit since it
; came in, up to 350 (see engine/battle/move_effects/rage_fist.asm). None of them can
; learn Wild Charge. No form means all forms.

RageFistUsers:
	dp MANKEY
	dp PRIMEAPE
	dp ANNIHILAPE
	dw 0
