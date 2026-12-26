BeverlyPhoneScript1:
	gettrainername POKEFANF, BEVERLY1, STRING_BUFFER_3
	farscall PhoneScript_AnswerPhone_Female
	checkflag ENGINE_BEVERLY_HAS_PEARL
	iftruefwd .HasPearl
; On Tuesdays and Saturdays, calling her may turn up a gift,
; most likely a Big Pearl (once per day).
	checkflag ENGINE_BEVERLY_GIFT_DAY_CALL
	iftruefwd .HangUp
	readvar VAR_WEEKDAY
	ifequalfwd TUESDAY, .GiftDay
	ifnotequal SATURDAY, .HangUp
.GiftDay:
	random 2
	ifequalfwd 0, .HangUp
	setflag ENGINE_BEVERLY_GIFT_DAY_CALL
	setflag ENGINE_BEVERLY_HAS_PEARL
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	random 4
	ifequalfwd 0, .FoundPearl
	sjumpfwd BeverlyFoundBigPearl

.FoundPearl:
	farsjump PhoneScript_FoundItem_Female

.HangUp:
	farsjump BeverlyHangUpScript

.HasPearl:
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	checkflag ENGINE_BEVERLY_HAS_BIG_PEARL
	iftruefwd .HasBigPearl
	farsjump BeverlyComePickUpScript

.HasBigPearl:
	farwritetext BeverlyComePickUpBigPearlText
	promptbutton
	farsjump PhoneScript_HangupText_Female

BeverlyPhoneScript2:
	gettrainername POKEFANF, BEVERLY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_BEVERLY_HAS_PEARL
	iftruefwd .HasPearl
	farscall PhoneScript_Random4
	ifequalfwd $0, .FoundPearl

.HasPearl:
	farsjump Phone_GenericCall_Female

.FoundPearl:
	setflag ENGINE_BEVERLY_HAS_PEARL
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	random 10
	ifequalfwd 0, BeverlyFoundBigPearl
	farsjump PhoneScript_FoundItem_Female

BeverlyFoundBigPearl:
	setflag ENGINE_BEVERLY_HAS_BIG_PEARL
	farwritetext BeverlyFoundBigPearlText
	end
