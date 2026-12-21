; Growlithe's yip opening into Houndour's (Cyndaquil-style) rasping growl

Cry_Poochyena:
	channel_count 3
	channel 5, Cry_Poochyena_Ch5
	channel 6, Cry_Poochyena_Ch6
	channel 8, Cry_Poochyena_Ch8

Cry_Poochyena_Ch5:
	duty_cycle_pattern 2, 2, 1, 1
	square_note 3, 15, 4, 1601
	square_note 12, 13, 6, 1825
Cry_Poochyena_Ch5_growl:
	square_note 1, 14, 1, 1817
	square_note 1, 6, 1, 1770
	sound_loop 4, Cry_Poochyena_Ch5_growl
	square_note 8, 12, 1, 1810
	sound_ret

Cry_Poochyena_Ch6:
	duty_cycle_pattern 3, 0, 3, 0
	square_note 4, 15, 4, 1408
	square_note 13, 14, 6, 1760
Cry_Poochyena_Ch6_growl:
	square_note 1, 13, 1, 1752
	square_note 1, 5, 1, 1700
	sound_loop 4, Cry_Poochyena_Ch6_growl
	square_note 8, 13, 1, 1748
	sound_ret

Cry_Poochyena_Ch8:
	noise_note 5, 12, 4, 70
	noise_note 12, 10, 5, 68
	noise_note 16, 9, 3, 79
	sound_ret
