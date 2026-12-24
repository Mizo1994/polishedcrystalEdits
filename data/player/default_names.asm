DefaultPlayerNames:
	table_width NAME_LENGTH
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MALE
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_FEMALE
	rawchar "Crys@@@@", 0, 0, 0 ; PLAYER_ENBY
	rawchar "Krys@@@@", 0, 0, 0 ; PLAYER_BETA
	rawchar "Dawn@@@@", 0, 0, 0 ; PLAYER_DAWN
	rept NUM_PLAYER_MODELS / 2 - 1
		rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY*
		rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL*
	endr
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY7
	rawchar "Serena@@", 0, 0, 0 ; PLAYER_MODEL_GIRL7
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL8
	assert_table_length NUM_PLAYER_GENDERS
