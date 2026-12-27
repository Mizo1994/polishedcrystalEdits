; The Pokemon sold for coins in the Game Corners, NUM_PRIZE_MONS per shop, in
; the order of the PRIZES_* constants. The vendors' scripts use the same order.
; This must directly follow BonusFireStarterMon, since the prize menu shares
; its index with the starters.

PrizeMons:
	; PRIZES_GOLDENROD
	dp DREEPY, PLAIN_FORM
	dp GIBLE, PLAIN_FORM
	dp PORYGON, PLAIN_FORM
	dp AXEW, PLAIN_FORM
	dp ZORUA, PLAIN_FORM
	dp GOOMY, PLAIN_FORM
	; PRIZES_CELADON
	dp ABSOL, PLAIN_FORM
	dp LARVESTA, PLAIN_FORM
	dp BELDUM, PLAIN_FORM
	dp DEINO, PLAIN_FORM
	dp JANGMO_O, PLAIN_FORM
	dp DRAMPA, PLAIN_FORM
.End:
	assert PrizeMons == BonusFireStarterMon.End
	assert PrizeMons.End - PrizeMons == 2 * NUM_PRIZE_MONS * NUM_PRIZE_SHOPS
	; menu items are index + 1, and -1 ends the list
	assert (PrizeMons.End - ExtraStarterMons) / 2 < 255

PrizeMonCosts:
	table_width 2
	; big-endian, for PrintNum
	bigdw GOLDENRODGAMECORNER_DREEPY_COINS
	bigdw GOLDENRODGAMECORNER_GIBLE_COINS
	bigdw GOLDENRODGAMECORNER_PORYGON_COINS
	bigdw GOLDENRODGAMECORNER_AXEW_COINS
	bigdw GOLDENRODGAMECORNER_ZORUA_COINS
	bigdw GOLDENRODGAMECORNER_GOOMY_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_ABSOL_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_LARVESTA_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_BELDUM_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_DEINO_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_JANGMO_O_COINS
	bigdw CELADONGAMECORNERPRIZEROOM_DRAMPA_COINS
	assert_table_length NUM_PRIZE_MONS * NUM_PRIZE_SHOPS

PrizeMonLevels:
	table_width 1
	db GOLDENRODGAMECORNER_PRIZE_LEVEL
	db CELADONGAMECORNERPRIZEROOM_PRIZE_LEVEL
	assert_table_length NUM_PRIZE_SHOPS
