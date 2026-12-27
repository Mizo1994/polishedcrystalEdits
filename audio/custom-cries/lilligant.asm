; A slower, more graceful Bellossom that ends on a rising twirl

Cry_Lilligant:
	channel_count 3
	channel 5, Cry_Lilligant_Ch5
	channel 6, Cry_Lilligant_Ch6
	channel 8, Cry_Lilligant_Ch8

Cry_Lilligant_Ch5:
	duty_cycle_pattern 0, 3, 2, 1
	pitch_sweep 15, -7
	square_note 3, 14, 8, 1942
	square_note 4, 15, 8, 1949
	pitch_sweep 8, 8
	square_note 4, 0, 1, 1949
	square_note 5, 15, 8, 1978
	square_note 5, 14, 8, 1974
	square_note 6, 13, 8, 1969
	square_note 3, 13, 8, 1974
	square_note 14, 13, 2, 1980
	sound_ret

Cry_Lilligant_Ch6:
	duty_cycle_pattern 0, 2, 0, 2
	square_note 8, 11, 3, 1940
	square_note 4, 0, 1, 1940
	square_note 11, 9, 5, 1976
	square_note 6, 9, 4, 1967
	square_note 18, 10, 2, 1978
	sound_ret

Cry_Lilligant_Ch8:
	noise_note 3, 6, 4, $03
	noise_note 4, 8, 4, $01
	noise_note 4, 0, 1, $01
	noise_note 11, 5, 3, $01
	noise_note 10, 4, 2, $03
	sound_ret
