; A lighter Oddish: same melody, higher, quicker and softer

Cry_Petilil:
	channel_count 3
	channel 5, Cry_Petilil_Ch5
	channel 6, Cry_Petilil_Ch6
	channel 8, Cry_Petilil_Ch8

Cry_Petilil_Ch5:
	duty_cycle_pattern 3, 3, 0, 0
	square_note 6, 13, 6, 1751
	square_note 4, 12, 4, 1768
	square_note 1, 10, 2, 1745
	square_note 7, 10, 1, 1723
	sound_ret

Cry_Petilil_Ch6:
	duty_cycle_pattern 1, 1, 2, 2
	square_note 6, 9, 6, 1685
	square_note 4, 8, 4, 1701
	square_note 1, 6, 2, 1679
	square_note 7, 7, 1, 1658
	sound_ret

Cry_Petilil_Ch8:
	noise_note 5, 6, 4, $19
	noise_note 5, 5, 4, $29
	noise_note 7, 5, 1, $19
	sound_ret
