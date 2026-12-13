; Hydreigon cry (ported from BW3G's Hydreigon cry)

Cry_Hydreigon:
	channel_count 3
	channel 5, Cry_Hydreigon_Ch5
	channel 6, Cry_Hydreigon_Ch6
	channel 8, Cry_Hydreigon_Ch8

Cry_Hydreigon_Ch5:
	duty_cycle_pattern 1, 3, 1, 3
	square_note 6, 15, 8, 1664
	square_note 2, 12, 1, 1400
	square_note 15, 15, 7, 1664
	square_note 10, 14, 6, 1648
	square_note 15, 13, 7, 1680
	square_note 8, 13, 5, 1680
	square_note 6, 12, 4, 1672
	square_note 5, 13, 3, 1648
	square_note 4, 13, 3, 1632
	square_note 8, 12, 1, 1600
	sound_ret

Cry_Hydreigon_Ch6:
	duty_cycle_pattern 1, 0, 3, 3
	square_note 6, 11, 7, 1601
	square_note 2, 9, 6, 1602
	square_note 15, 11, 7, 1601
	square_note 15, 10, 7, 1617
	square_note 8, 10, 5, 1617
	square_note 6, 9, 4, 1607
	square_note 5, 10, 3, 1585
	square_note 4, 9, 3, 1570
	square_note 8, 7, 1, 1537
	sound_ret

Cry_Hydreigon_Ch8:
	noise_note 11, 14, 1, 60
	noise_note 11, 14, 4, 60
	noise_note 10, 12, 7, 76
	noise_note 10, 12, 7, 60
	noise_note 12, 11, 7, 76
	noise_note 15, 10, 2, 92
	sound_ret
