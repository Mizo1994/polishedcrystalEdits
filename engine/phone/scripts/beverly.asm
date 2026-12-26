BeverlyPhoneScript1:
	gettrainername POKEFANF, BEVERLY1, STRING_BUFFER_3
	farscall PhoneScript_AnswerPhone_Female
	checkflag ENGINE_BEVERLY_HAS_NUGGET
	iftruefwd .HasNugget
; On Tuesdays and Saturdays, calling her may turn up a gift,
; most likely a Big Nugget (once per day).
	checkflag ENGINE_BEVERLY_GIFT_DAY_CALL
	iftruefwd .HangUp
	readvar VAR_WEEKDAY
	ifequalfwd TUESDAY, .GiftDay
	ifnotequal SATURDAY, .HangUp
.GiftDay:
	random 2
	ifequalfwd 0, .HangUp
	setflag ENGINE_BEVERLY_GIFT_DAY_CALL
	setflag ENGINE_BEVERLY_HAS_NUGGET
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	random 4
	ifequalfwd 0, .FoundNugget
	sjumpfwd BeverlyFoundBigNugget

.FoundNugget:
	farsjump PhoneScript_FoundItem_Female

.HangUp:
	farsjump BeverlyHangUpScript

.HasNugget:
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	checkflag ENGINE_BEVERLY_HAS_BIG_NUGGET
	iftruefwd .HasBigNugget
	farsjump BeverlyComePickUpScript

.HasBigNugget:
	farwritetext BeverlyComePickUpBigNuggetText
	promptbutton
	farsjump PhoneScript_HangupText_Female

BeverlyPhoneScript2:
	gettrainername POKEFANF, BEVERLY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_BEVERLY_HAS_NUGGET
	iftruefwd .HasNugget
	farscall PhoneScript_Random4
	ifequalfwd $0, .FoundNugget

.HasNugget:
	farsjump Phone_GenericCall_Female

.FoundNugget:
	setflag ENGINE_BEVERLY_HAS_NUGGET
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	random 10
	ifequalfwd 0, BeverlyFoundBigNugget
	farsjump PhoneScript_FoundItem_Female

BeverlyFoundBigNugget:
	setflag ENGINE_BEVERLY_HAS_BIG_NUGGET
	farwritetext BeverlyFoundBigNuggetText
	end
