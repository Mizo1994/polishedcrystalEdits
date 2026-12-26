PlayerOverworldSprites:
; graphics of SPRITE_PLAYER_WALK, SPRITE_PLAYER_RUN, SPRITE_PLAYER_BIKE
; and SPRITE_PLAYER_SURF for each player character
	table_width NUM_PLAYER_GFX_SPRITES * 3
	dba ChrisSpriteGFX, ChrisRunSpriteGFX, ChrisBikeSpriteGFX, ChrisSurfSpriteGFX ; PLAYER_MALE
	dba KrisSpriteGFX, KrisRunSpriteGFX, KrisBikeSpriteGFX, KrisSurfSpriteGFX ; PLAYER_FEMALE
	dba CrysSpriteGFX, CrysRunSpriteGFX, CrysBikeSpriteGFX, CrysSurfSpriteGFX ; PLAYER_ENBY
	dba BetaSpriteGFX, BetaRunSpriteGFX, BetaBikeSpriteGFX, BetaSurfSpriteGFX ; PLAYER_BETA
	dba TwintailsSpriteGFX, TwintailsRunSpriteGFX, TwintailsBikeSpriteGFX, TwintailsSurfSpriteGFX ; PLAYER_TWINTAILS
	dba ModelBoy1SpriteGFX, ModelBoy1RunSpriteGFX, ModelBoy1BikeSpriteGFX, ModelBoy1SurfSpriteGFX ; PLAYER_MODEL_BOY1
	dba ModelGirl1SpriteGFX, ModelGirl1RunSpriteGFX, ModelGirl1BikeSpriteGFX, ModelGirl1SurfSpriteGFX ; PLAYER_MODEL_GIRL1
	dba ModelBoy2SpriteGFX, ModelBoy2RunSpriteGFX, ModelBoy2BikeSpriteGFX, ModelBoy2SurfSpriteGFX ; PLAYER_MODEL_BOY2
	dba ModelGirl2SpriteGFX, ModelGirl2RunSpriteGFX, ModelGirl2BikeSpriteGFX, ModelGirl2SurfSpriteGFX ; PLAYER_MODEL_GIRL2
	dba ModelBoy3SpriteGFX, ModelBoy3RunSpriteGFX, ModelBoy3BikeSpriteGFX, ModelBoy3SurfSpriteGFX ; PLAYER_MODEL_BOY3
	dba ModelGirl3SpriteGFX, ModelGirl3RunSpriteGFX, ModelGirl3BikeSpriteGFX, ModelGirl3SurfSpriteGFX ; PLAYER_MODEL_GIRL3
	dba ModelBoy4SpriteGFX, ModelBoy4RunSpriteGFX, ModelBoy4BikeSpriteGFX, ModelBoy4SurfSpriteGFX ; PLAYER_MODEL_BOY4
	dba ModelGirl4SpriteGFX, ModelGirl4RunSpriteGFX, ModelGirl4BikeSpriteGFX, ModelGirl4SurfSpriteGFX ; PLAYER_MODEL_GIRL4
	dba ModelBoy5SpriteGFX, ModelBoy5RunSpriteGFX, ModelBoy5BikeSpriteGFX, ModelBoy5SurfSpriteGFX ; PLAYER_MODEL_BOY5
	dba ModelGirl5SpriteGFX, ModelGirl5RunSpriteGFX, ModelGirl5BikeSpriteGFX, ModelGirl5SurfSpriteGFX ; PLAYER_MODEL_GIRL5
	dba ModelBoy6SpriteGFX, ModelBoy6RunSpriteGFX, ModelBoy6BikeSpriteGFX, ModelBoy6SurfSpriteGFX ; PLAYER_MODEL_BOY6
	dba ModelGirl6SpriteGFX, ModelGirl6RunSpriteGFX, ModelGirl6BikeSpriteGFX, ModelGirl6SurfSpriteGFX ; PLAYER_MODEL_GIRL6
	dba ModelBoy7SpriteGFX, ModelBoy7RunSpriteGFX, ModelBoy7BikeSpriteGFX, ModelBoy7SurfSpriteGFX ; PLAYER_MODEL_BOY7
	dba ModelGirl7SpriteGFX, ModelGirl7RunSpriteGFX, ModelGirl7BikeSpriteGFX, ModelGirl7SurfSpriteGFX ; PLAYER_MODEL_GIRL7
	dba ModelBoy8SpriteGFX, ModelBoy8RunSpriteGFX, ModelBoy8BikeSpriteGFX, ModelBoy8SurfSpriteGFX ; PLAYER_MODEL_BOY8
	dba ModelGirl8SpriteGFX, ModelGirl8RunSpriteGFX, ModelGirl8BikeSpriteGFX, ModelGirl8SurfSpriteGFX ; PLAYER_MODEL_GIRL8
	dba ModelGirl10SpriteGFX, ModelGirl10RunSpriteGFX, ModelGirl10BikeSpriteGFX, ModelGirl10SurfSpriteGFX ; PLAYER_MODEL_GIRL10
	dba ModelGirl9SpriteGFX, ModelGirl9RunSpriteGFX, ModelGirl9BikeSpriteGFX, ModelGirl9SurfSpriteGFX ; PLAYER_MODEL_GIRL9
	dba ModelBoy10SpriteGFX, ModelBoy10RunSpriteGFX, ModelBoy10BikeSpriteGFX, ModelBoy10SurfSpriteGFX ; PLAYER_MODEL_BOY10
	dba ModelBoy11SpriteGFX, ModelBoy11RunSpriteGFX, ModelBoy11BikeSpriteGFX, ModelBoy11SurfSpriteGFX ; PLAYER_MODEL_BOY11
	dba ModelBoy12SpriteGFX, ModelBoy12RunSpriteGFX, ModelBoy12BikeSpriteGFX, ModelBoy12SurfSpriteGFX ; PLAYER_MODEL_BOY12
	assert_table_length NUM_PLAYER_GENDERS
