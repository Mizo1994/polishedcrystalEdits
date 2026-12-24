DefaultPlayerNames:
	table_width NAME_LENGTH
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MALE
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_FEMALE
	rawchar "Crys@@@@", 0, 0, 0 ; PLAYER_ENBY
	rawchar "Krys@@@@", 0, 0, 0 ; PLAYER_BETA
	rawchar "Dawn@@@@", 0, 0, 0 ; PLAYER_DAWN
	rept NUM_PLAYER_MODELS / 2 - 3
		rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY*
		rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL*
	endr
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY7
	rawchar "Serena@@", 0, 0, 0 ; PLAYER_MODEL_GIRL7
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY8
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL8
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY9
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL9
	assert_table_length NUM_PLAYER_GENDERS
