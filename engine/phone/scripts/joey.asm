JoeyPhoneScript1:
	gettrainername YOUNGSTER, JOEY1, STRING_BUFFER_3
	checkflag ENGINE_JOEY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_JOEY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JoeyWantsBattle

.NotMonday:
	special RandomPhoneMon
	farwritetext JoeyDevisingStrategiesText
	promptbutton
	farsjump PhoneScript_HangupText_Male

.WantsBattle:
	getlandmarkname ROUTE_30, STRING_BUFFER_5
	farsjump JoeyReminderScript

JoeyPhoneScript2:
	gettrainername YOUNGSTER, JOEY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_JOEY_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_JOEY_REMATCHED_TODAY
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_JOEY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JoeyWantsBattle

.Generic:
	farsjump Phone_GenericCall_Male

JoeyWantsBattle:
	getlandmarkname ROUTE_30, STRING_BUFFER_5
	setflag ENGINE_JOEY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male
