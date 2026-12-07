GrassMonProbTable:
	table_width 1
	db 30  ; 30% chance
	db 50  ; 20% chance
	db 65  ; 15% chance
	db 75  ; 10% chance
	db 85  ; 10% chance
	db 95  ; 10% chance
	db 100 ;  5% chance
	assert_table_length NUM_GRASSMON

WaterMonProbTable:
	table_width 1
	db 60  ; 60% chance
	db 90  ; 30% chance
	db 97  ;  7% chance
	db 100 ;  3% chance
	assert_table_length NUM_WATERMON
