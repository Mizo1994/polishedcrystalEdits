PlayerSpritePointers:
	table_width 3
	dba ChrisSpriteGFX ; PLAYER_MALE
	dba KrisSpriteGFX  ; PLAYER_FEMALE
	dba CrysSpriteGFX  ; PLAYER_ENBY
	dba BetaSpriteGFX  ; PLAYER_BETA
	dba DawnSpriteGFX  ; PLAYER_DAWN
	assert_table_length NUM_PLAYER_GENDERS

PlayerCardPicPointers:
	table_width 3
	dba CalPic    ; PLAYER_MALE
	dba CarriePic ; PLAYER_FEMALE
	dba JackyPic  ; PLAYER_ENBY
	dba EunaPic   ; PLAYER_BETA
	dba HikariPic ; PLAYER_DAWN
	assert_table_length NUM_PLAYER_GENDERS

PlayerBackpicPointers:
	table_width 2
	farbank "Trainer Backpics"
	fardw ChrisBackpic ; PLAYER_MALE
	fardw KrisBackpic  ; PLAYER_FEMALE
	fardw CrysBackpic  ; PLAYER_ENBY
	fardw BetaBackpic  ; PLAYER_BETA
	fardw DawnBackpic  ; PLAYER_DAWN
	assert_table_length NUM_PLAYER_GENDERS
