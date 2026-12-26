PokegearInterfacePals:
	table_width 1 palettes
INCLUDE "gfx/pokegear/pokegear_m.pal" ; PLAYER_MALE
INCLUDE "gfx/pokegear/pokegear_f.pal" ; PLAYER_FEMALE
INCLUDE "gfx/pokegear/pokegear_x.pal" ; PLAYER_ENBY
INCLUDE "gfx/pokegear/pokegear_b.pal" ; PLAYER_BETA
INCLUDE "gfx/pokegear/pokegear_f.pal" ; PLAYER_TWINTAILS
rept 8
INCLUDE "gfx/pokegear/pokegear_m.pal" ; PLAYER_MODEL_BOY*
INCLUDE "gfx/pokegear/pokegear_f.pal" ; PLAYER_MODEL_GIRL*
endr
INCLUDE "gfx/pokegear/pokegear_f.pal" ; PLAYER_MODEL_GIRL10
INCLUDE "gfx/pokegear/pokegear_f.pal" ; PLAYER_MODEL_GIRL9
INCLUDE "gfx/pokegear/pokegear_m.pal" ; PLAYER_MODEL_BOY10
INCLUDE "gfx/pokegear/pokegear_m.pal" ; PLAYER_MODEL_BOY11
INCLUDE "gfx/pokegear/pokegear_m.pal" ; PLAYER_MODEL_BOY12
	assert_table_length NUM_PLAYER_GENDERS
