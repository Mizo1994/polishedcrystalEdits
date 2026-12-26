PackPals:
	table_width 8 palettes
INCLUDE "gfx/pack/pack.pal"   ; PLAYER_MALE
INCLUDE "gfx/pack/pack_f.pal" ; PLAYER_FEMALE
INCLUDE "gfx/pack/pack_x.pal" ; PLAYER_ENBY
INCLUDE "gfx/pack/pack_b.pal" ; PLAYER_BETA
INCLUDE "gfx/pack/pack.pal"   ; PLAYER_TWINTAILS
	; PLAYER_MODEL_BOY* use PLAYER_MALE's and PLAYER_MODEL_GIRL* use PLAYER_FEMALE's
	; (see _CGB_PackPals)
	assert_table_length FIRST_PLAYER_MODEL
