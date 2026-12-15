DerekPhoneScript1:
	gettrainername POKEFANM, DEREK1, STRING_BUFFER_3
	farscall PhoneScript_AnswerPhone_Male
	checkflag ENGINE_DEREK_HAS_NUGGET
	iftruefwd .Nugget
; On Mondays and Thursdays, calling him may turn up a gift,
; most likely a Big Nugget (once per day).
	checkflag ENGINE_DEREK_GIFT_DAY_CALL
	iftruefwd .NoGift
	readvar VAR_WEEKDAY
	ifequalfwd MONDAY, .GiftDay
	ifnotequal THURSDAY, .NoGift
.GiftDay:
	random 2
	ifequalfwd 0, .NoGift
	setflag ENGINE_DEREK_GIFT_DAY_CALL
	setflag ENGINE_DEREK_HAS_NUGGET
	getlandmarkname ROUTE_39, STRING_BUFFER_5
	random 4
	ifequalfwd 0, .FoundNugget
	sjumpfwd DerekFoundBigNugget

.FoundNugget:
	farsjump PhoneScript_FoundItem_Male

.NoGift:
	farscall PhoneScript_Random2
	ifequalfwd $0, .NoContest
	checkflag ENGINE_DAILY_BUG_CONTEST
	iftruefwd .NoContest
	sjumpfwd .ContestToday

.NoContest:
	farsjump DerekHangUpScript

.ContestToday:
	farsjump PhoneScript_BugCatchingContest

.Nugget:
	getlandmarkname ROUTE_39, STRING_BUFFER_5
	farsjump DerekComePickUpScript
DerekPhoneScript2:
	gettrainername POKEFANM, DEREK1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	farscall PhoneScript_Random2
	ifequalfwd $0, .NoContest
	checkflag ENGINE_DAILY_BUG_CONTEST
	iftruefwd .NoContest
	sjumpfwd .ContestToday

.NoContest:
	farscall PhoneScript_Random4
	ifequalfwd $0, .Nugget
	farsjump Phone_GenericCall_Male

.ContestToday:
	farsjump PhoneScript_BugCatchingContest

.Nugget:
	setflag ENGINE_DEREK_HAS_NUGGET
	getlandmarkname ROUTE_39, STRING_BUFFER_5
	random 10
	ifequalfwd 0, DerekFoundBigNugget
	farsjump PhoneScript_FoundItem_Male

DerekFoundBigNugget:
	setflag ENGINE_DEREK_HAS_BIG_NUGGET
	farwritetext DerekFoundBigNuggetText
	end
