; Ported from Polished Coral

Cry_Lairon:
	channel_count 3
	channel 5, Cry_Lairon_Ch5
	channel 6, Cry_Lairon_Ch6
	channel 8, Cry_Lairon_Ch8

Cry_Lairon_Ch5:
	duty_cycle_pattern 1, 1, 1, 0
	square_note 16, 11, 0, 1890
	square_note 5, 10, 1, 1890
	square_note 12, 11, 1, 1865
	square_note 14, 12, 2, 1894
	square_note 5, 11, 1, 1894
	square_note 10, 12, 1, 1852
	square_note 10, 11, 1, 1847
	square_note 8, 10, 1, 1843
	square_note 8, 9, 1, 1843
	square_note 8, 9, 1, 1840
	square_note 16, 8, 1, 1837
	sound_ret

Cry_Lairon_Ch6:
	duty_cycle_pattern 0, 0, 1, 0
	square_note 16, 15, 0, 1892
	square_note 5, 14, 1, 1892
	square_note 12, 14, 1, 1868
	square_note 14, 15, 2, 1896
	square_note 5, 14, 1, 1896
	square_note 10, 15, 1, 1855
	square_note 10, 14, 1, 1850
	square_note 8, 13, 1, 1845
	square_note 8, 12, 1, 1845
	square_note 8, 12, 1, 1842
	square_note 16, 12, 1, 1838
	sound_ret

Cry_Lairon_Ch8:
	noise_note 10, 15, 0, 54
	noise_note 8, 13, 4, 55
	noise_note 10, 12, 0, 54
	noise_note 15, 9, 0, 56
	noise_note 8, 9, 1, 56
	sound_ret
