; A lower, sharper Bellossom with a quick two-step opening

Cry_Lilligant_Hisuian:
	channel_count 3
	channel 5, Cry_Lilligant_Hisuian_Ch5
	channel 6, Cry_Lilligant_Hisuian_Ch6
	channel 8, Cry_Lilligant_Hisuian_Ch8

Cry_Lilligant_Hisuian_Ch5:
	duty_cycle_pattern 0, 3, 2, 1
	square_note 1, 15, 8, 1929
	square_note 2, 15, 8, 1939
	square_note 1, 0, 1, 1939
	square_note 1, 15, 8, 1929
	square_note 2, 15, 8, 1939
	square_note 2, 0, 1, 1939
	square_note 3, 15, 8, 1964
	square_note 3, 15, 8, 1954
	pitch_sweep 15, -7
	square_note 12, 15, 2, 1943
	pitch_sweep 8, 8
	sound_ret

Cry_Lilligant_Hisuian_Ch6:
	duty_cycle_pattern 0, 2, 0, 2
	square_note 4, 12, 2, 1927
	square_note 1, 0, 1, 1927
	square_note 4, 12, 2, 1927
	square_note 2, 0, 1, 1927
	square_note 7, 11, 5, 1951
	square_note 12, 11, 2, 1940
	sound_ret

Cry_Lilligant_Hisuian_Ch8:
	noise_note 4, 10, 1, $22
	noise_note 1, 0, 1, $22
	noise_note 4, 10, 1, $22
	noise_note 2, 0, 1, $22
	noise_note 7, 8, 3, $13
	noise_note 12, 7, 2, $23
	sound_ret
