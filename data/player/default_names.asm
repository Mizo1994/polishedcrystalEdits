DefaultPlayerNames:
	table_width NAME_LENGTH
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MALE
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_FEMALE
	rawchar "Crys@@@@", 0, 0, 0 ; PLAYER_ENBY
	rawchar "Krys@@@@", 0, 0, 0 ; PLAYER_BETA
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_TWINTAILS
	rept NUM_PLAYER_MODELS / 2 - 4
		rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY*
		rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL*
	endr
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY7
	rawchar "Serena@@", 0, 0, 0 ; PLAYER_MODEL_GIRL7
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY8
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL8
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL10
	rawchar "Kris@@@@", 0, 0, 0 ; PLAYER_MODEL_GIRL9
	rawchar "Hilbert@", 0, 0, 0 ; PLAYER_MODEL_BOY10
	rawchar "Nate@@@@", 0, 0, 0 ; PLAYER_MODEL_BOY11
	rawchar "Chris@@@", 0, 0, 0 ; PLAYER_MODEL_BOY12
	assert_table_length NUM_PLAYER_GENDERS
