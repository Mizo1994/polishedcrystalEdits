MACRO traveler_reward
; weight, item, minimum quantity, maximum quantity
	db \1, \2, \3, \4 - \3 + 1
	DEF TRAVELER_REWARDS_TOTAL += \1
ENDM

DEF TRAVELER_REWARD_LENGTH EQU 4
DEF TRAVELER_REWARDS_TOTAL = 0

TravelerRewards:
; An entry's chance is its weight out of TRAVELER_REWARDS_TOTAL,
; so the weights don't have to add up to 100.
	traveler_reward 20, ULTRA_BALL,   3, 5
	traveler_reward 15, MAX_POTION,   4, 5
	traveler_reward 15, MAX_REPEL,    4, 6
	traveler_reward  4, PROTEIN,      1, 3
	traveler_reward  4, CALCIUM,      1, 3
	traveler_reward  4, ZINC,         1, 3
	traveler_reward  4, CARBOS,       1, 3
	traveler_reward  4, IRON,         1, 3
	traveler_reward  4, HP_UP,        1, 3
	traveler_reward  4, PP_UP,        1, 3
	traveler_reward 10, NUGGET,       2, 3
	traveler_reward  5, ABILITY_CAP,  1, 1
	traveler_reward  5, ABILITYPATCH, 1, 1
	traveler_reward  2, RARE_CANDY,   1, 2
	traveler_reward  2, SACRED_ASH,   1, 1
	traveler_reward  2, PEARL_STRING, 1, 2
	traveler_reward  1, OLD_AMBER,    1, 1
	traveler_reward  1, DOME_FOSSIL,  1, 1
	traveler_reward  1, HELIX_FOSSIL, 1, 1
	traveler_reward  1, FIRE_STONE,   1, 1
	traveler_reward  1, ICE_STONE,    1, 1
	traveler_reward  1, WATER_STONE,  1, 1
	traveler_reward  1, LEAF_STONE,   1, 1
	traveler_reward  1, THUNDERSTONE, 1, 1
	traveler_reward  1, DUSK_STONE,   1, 1
	traveler_reward  1, MOON_STONE,   1, 1
	traveler_reward  1, SUN_STONE,    1, 1
	traveler_reward  1, SHINY_STONE,  1, 1
	traveler_reward  1, ODD_SOUVENIR, 1, 1
	assert TRAVELER_REWARDS_TOTAL <= 255, "TravelerRewards weights must fit in one byte"
