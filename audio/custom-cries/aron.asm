; Ported from Polished Coral

Cry_Aron:
	channel_count 3
	channel 5, Cry_Aron_Ch5
	channel 6, Cry_Aron_Ch6
	channel 8, Cry_Aron_Ch8

Cry_Aron_Ch5:
	duty_cycle_pattern 0, 1, 2, 3
	square_note 8, 15, 1, 1892
	square_note 8, 14, 1, 1892
	square_note 8, 14, 1, 1888
	square_note 16, 14, 0, 1883
	square_note 3, 14, 7, 1881
	square_note 8, 0, 1, 1881
	sound_ret

Cry_Aron_Ch6:
	duty_cycle_pattern 2, 2, 2, 2
	square_note 16, 12, 3, 1890
	square_note 8, 12, 1, 1886
	square_note 16, 11, 0, 1881
	square_note 3, 8, 7, 1885
	square_note 8, 0, 1, 1885
	sound_ret

Cry_Aron_Ch8:
	noise_note 10, 10, 0, 10
	noise_note 16, 8, 2, 48
	sound_ret
