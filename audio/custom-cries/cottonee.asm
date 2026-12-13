; Ported from Polished Coral

Cry_Cottonee:
	channel_count 3
	channel 5, Cry_Cottonee_Ch5
	channel 6, Cry_Cottonee_Ch6
	channel 8, Cry_Cottonee_Ch8

Cry_Cottonee_Ch5:
	duty_cycle_pattern 1, 0, 2, 2
	pitch_sweep 7, 7
	square_note 6, 13, 2, 1505
	pitch_sweep 8, 8
	square_note 2, 15, 0, 1800
	square_note 9, 15, 1, 1800
	square_note 4, 11, 1, 1874
	square_note 5, 13, 0, 1623
	pitch_sweep 3, -7
	square_note 8, 8, 1, 1623
	pitch_sweep 8, 8
	sound_ret

Cry_Cottonee_Ch6:
	duty_cycle_pattern 0, 1, 2, 3
	square_note 6, 0, 2, 1505
	square_note 2, 10, 2, 1850
	square_note 2, 10, 2, 1852
	square_note 2, 10, 2, 1854
	square_note 6, 10, 1, 1856
	square_note 5, 0, 5, 1888
	square_note 16, 11, 2, 436
	sound_ret

Cry_Cottonee_Ch8:
	noise_note 5, 10, -2, 7
	noise_note 18, 12, 1, 205
	noise_note 10, 10, 2, 196
	sound_ret
