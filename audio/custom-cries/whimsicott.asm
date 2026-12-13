; Ported from Polished Coral

Cry_Whimsicott:
	channel_count 3
	channel 5, Cry_Whimsicott_Ch5
	channel 6, Cry_Whimsicott_Ch6
	channel 8, Cry_Whimsicott_Ch8

Cry_Whimsicott_Ch5:
	duty_cycle_pattern 3, 3, 1, 1
	square_note 3, 15, 4, 1856
	square_note 2, 13, 3, 1830
	square_note 2, 13, 3, 1833
	square_note 3, 13, 1, 1835
	square_note 2, 12, 3, 1928
	square_note 4, 13, 3, 1933
	duty_cycle_pattern 1, 1, 1, 1
	square_note 26, 10, 0, 1939
	pitch_sweep 4, -7
	square_note 66, 9, 7, 1939
	pitch_sweep 8, 8
	sound_ret

Cry_Whimsicott_Ch6:
	duty_cycle_pattern 1, 1, 0, 0
	square_note 3, 11, 4, 1623
	square_note 2, 7, 1, 1756
	square_note 2, 7, 1, 1715
	square_note 4, 12, 0, 2045
	square_note 9, 7, 5, 1805
	square_note 20, 7, 3, 1807
	sound_ret

Cry_Whimsicott_Ch8:
	noise_note 3, 11, 4, $46
	noise_note 3, 10, 1, $43
	noise_note 3, 13, 5, $45
	noise_note 20, 10, 3, $44
	sound_ret
