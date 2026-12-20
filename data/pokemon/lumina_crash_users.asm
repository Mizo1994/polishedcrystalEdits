; Fiery Dance is a shared move slot: Lumina Crash (Psychic, special) for these
; Pokemon. Same power, accuracy and PP as Fiery Dance, but instead of a 50%
; chance to raise the user's Special Attack it has a 30% chance to sharply
; lower the target's Special Defense (see AdjustBattleMoveType). Only Bloodmoon
; Ursaluna uses it; plain Ursaluna does not.

LuminaCrashUsers:
	dp FLITTLE
	dp ESPATHRA
	dp ESPEON
	dp URSALUNA, URSALUNA_BLOODMOON_FORM
	dw 0
