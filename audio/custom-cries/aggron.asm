; Ported from Polished Coral

Cry_Aggron:
	channel_count 3
	channel 5, Cry_Aggron_Ch5
	channel 6, Cry_Aggron_Ch6
	channel 8, Cry_Aggron_Ch8

Cry_Aggron_Ch5:
	duty_cycle_pattern 0, 0, 1, 0
	square_note 14, 15, 0, 1877
	square_note 3, 14, 5, 1849
	square_note 3, 14, 5, 1845
	square_note 16, 15, 0, 1877
	square_note 6, 15, 5, 1879
	square_note 16, 15, 2, 1877
	sound_ret

Cry_Aggron_Ch6:
	duty_cycle_pattern 1, 1, 1, 0
	square_note 7, 10, 0, 1851
	square_note 7, 8, 0, 1849
	square_note 3, 8, 5, 1822
	square_note 3, 9, 5, 1818
	square_note 16, 9, 0, 1851
	square_note 4, 8, 5, 1854
	square_note 16, 7, 5, 1851
	square_note 5, 9, 1, 1834
	sound_ret

Cry_Aggron_Ch8:
	noise_note 10, 12, 0, 55
	noise_note 8, 11, 4, 54
	noise_note 15, 12, 0, 55
	noise_note 15, 11, 0, 55
	noise_note 15, 10, 3, 71
	sound_ret
