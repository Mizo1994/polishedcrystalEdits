MACRO rematch
; phone contact, trainer class, first party, preferred days x2,
; badges needed for rematch teams 1 to 4
	db \1, \2, \3
	db \4, \5
	shift 5
	db \1, \2, \3, \4
ENDM

RematchTrainers:
; entries correspond to REMATCH_* constants
	table_width REMATCH_DATA_SIZE
	rematch PHONE_SCHOOLBOY_JACK,      SCHOOLBOY,     JACK1, MONDAY,    THURSDAY,   4,  5,  6,  8
	rematch PHONE_SAILOR_HUEY,         SAILOR,        HUEY1, WEDNESDAY, SATURDAY,   6,  8,  9, 10
	rematch PHONE_COOLTRAINERM_GAVEN,  COOLTRAINERM,  GAVEN1, THURSDAY,  SUNDAY,     8, 10, 11, 12
	rematch PHONE_COOLTRAINERF_BETH,   COOLTRAINERF,  BETH1, FRIDAY,    MONDAY,     8, 10, 11, 12
	rematch PHONE_BIRDKEEPER_JOSE,     BIRD_KEEPER,   JOSE1, SATURDAY,  TUESDAY,    8, 10, 11, 12
	rematch PHONE_COOLTRAINERF_REENA,  COOLTRAINERF,  REENA1, SUNDAY,    WEDNESDAY,  8, 10, 11, 12
	rematch PHONE_YOUNGSTER_JOEY,      YOUNGSTER,     JOEY1, MONDAY,    THURSDAY,   1,  3,  5,  7
	rematch PHONE_BUG_CATCHER_WADE,    BUG_CATCHER,   WADE1, TUESDAY,   FRIDAY,     1,  3,  5,  7
	rematch PHONE_FISHER_RALPH,        FISHER,        RALPH1, WEDNESDAY, SATURDAY,   1,  3,  5,  7
	rematch PHONE_PICNICKER_LIZ,       PICNICKER,     LIZ1, THURSDAY,  SUNDAY,     1,  3,  5,  7
	rematch PHONE_HIKER_ANTHONY,       HIKER,         ANTHONY1, FRIDAY,    MONDAY,     4,  5,  6,  8
	rematch PHONE_CAMPER_TODD,         CAMPER,        TODD1, SATURDAY,  TUESDAY,    4,  5,  6,  8
	rematch PHONE_PICNICKER_GINA,      PICNICKER,     GINA1, SUNDAY,    WEDNESDAY,  4,  5,  6,  8
	rematch PHONE_BUG_CATCHER_ARNIE,   BUG_CATCHER,   ARNIE1, TUESDAY,   FRIDAY,     4,  5,  6,  8
	rematch PHONE_SCHOOLBOY_ALAN,      SCHOOLBOY,     ALAN1, WEDNESDAY, SATURDAY,   4,  5,  6,  8
	rematch PHONE_LASS_DANA,           LASS,          DANA1, THURSDAY,  SUNDAY,     4,  5,  6,  8
	rematch PHONE_SCHOOLBOY_CHAD,      SCHOOLBOY,     CHAD1, FRIDAY,    MONDAY,     4,  5,  6,  8
	rematch PHONE_FISHER_TULLY,        FISHER,        TULLY1, SUNDAY,    WEDNESDAY,  6,  8,  9, 10
	rematch PHONE_POKEMANIAC_BRENT,    POKEMANIAC,    BRENT1, MONDAY,    THURSDAY,   6,  8,  9, 10
	rematch PHONE_PICNICKER_TIFFANY,   PICNICKER,     TIFFANY1, TUESDAY,   FRIDAY,     6,  8,  9, 10
	rematch PHONE_BIRDKEEPER_VANCE,    BIRD_KEEPER,   VANCE1, WEDNESDAY, SATURDAY,   8, 10, 11, 12
	rematch PHONE_FISHER_WILTON,       FISHER,        WILTON1, THURSDAY,  SUNDAY,     8, 10, 11, 12
	rematch PHONE_HIKER_PARRY,         HIKER,         PARRY1, FRIDAY,    MONDAY,     8, 10, 11, 12
	rematch PHONE_PICNICKER_ERIN,      PICNICKER,     ERIN1, SATURDAY,  TUESDAY,    8, 10, 11, 12
	rematch PHONE_JUGGLER_IRWIN,       JUGGLER,       IRWIN1, WEDNESDAY, SATURDAY,   4,  5,  6,  8
	assert_table_length NUM_REMATCH_TRAINERS
