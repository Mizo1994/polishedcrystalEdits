; Ported from Polished Coral

Cry_Camerupt:
	channel_count 3
	channel 5, Cry_Camerupt_Ch5
	channel 6, Cry_Camerupt_Ch6
	channel 8, Cry_Camerupt_Ch8

Cry_Camerupt_Ch5:
	duty_cycle_pattern 0, 2, 0, 2
	square_note 4, 0, -1, 1429
	square_note 12, 4, 0, 1429
	square_note 6, 4, 4, 1426
	square_note 6, 0, -1, 1429
	square_note 4, 6, 3, 1421
	sound_ret

Cry_Camerupt_Ch6:
	duty_cycle_pattern 1, 2, 0, 0
	square_note 4, 0, -1, 1118
	square_note 12, 4, 0, 1112
	square_note 6, 4, 4, 1123
	square_note 5, 0, -1, 1048
	square_note 3, 6, 3, 1032
	sound_ret

Cry_Camerupt_Ch8:
	noise_note 16, 9, -1, $46
	noise_note 2, 10, 4, $46
	noise_note 12, 10, 4, $45
	noise_note 16, 9, -1, $54
	noise_note 2, 8, 4, $54
	noise_note 3, 12, 0, $46
	noise_note 8, 9, 1, $45
	sound_ret
