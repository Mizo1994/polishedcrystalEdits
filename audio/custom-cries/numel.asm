; Ported from Polished Coral

Cry_Numel:
	channel_count 3
	channel 5, Cry_Numel_Ch5
	channel 6, Cry_Numel_Ch6
	channel 8, Cry_Numel_Ch8

Cry_Numel_Ch5:
	duty_cycle_pattern 0, 1, 3, 0
	square_note 16, 0, -1, 1503
	square_note 16, 0, -1, 1300
	square_note 16, 0, -1, 1500
	square_note 4, 0, 1, 1500
	sound_ret

Cry_Numel_Ch6:
	duty_cycle_pattern 0, 1, 3, 0
	square_note 16, 0, -1, 1813
	square_note 16, 0, -1, 1730
	square_note 16, 0, -1, 1809
	square_note 4, 0, 1, 1808
	sound_ret

Cry_Numel_Ch8:
	noise_note 8, 5, -1, $79
	noise_note 8, 5, -1, $46
	noise_note 8, 5, -1, $79
	noise_note 4, 0, 1, $79
	sound_ret
