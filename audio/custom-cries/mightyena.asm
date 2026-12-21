; Growlithe's bark opening into Houndoom's (Totodile-style) long howl

Cry_Mightyena:
	channel_count 3
	channel 5, Cry_Mightyena_Ch5
	channel 6, Cry_Mightyena_Ch6
	channel 8, Cry_Mightyena_Ch8

Cry_Mightyena_Ch5:
	duty_cycle_pattern 0, 3, 0, 2
	square_note 4, 15, 4, 1601
	square_note 10, 14, 6, 1825
	square_note 8, 12, 8, 1970
	square_note 8, 11, 8, 1971
	square_note 32, 11, 2, 1972
	sound_ret

Cry_Mightyena_Ch6:
	duty_cycle_pattern 0, 1, 0, 2
	square_note 4, 14, 4, 1408
	square_note 10, 13, 6, 1760
	square_note 8, 9, 8, 1920
	square_note 8, 8, 8, 1922
	square_note 32, 7, 2, 1924
	sound_ret

Cry_Mightyena_Ch8:
	noise_note 5, 12, 4, 70
	noise_note 10, 10, 5, 68
	noise_note 2, 11, -6, 41
	noise_note 40, 13, 3, 110
	sound_ret
