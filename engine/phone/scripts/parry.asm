ParryPhoneScript1:
	gettrainername HIKER, PARRY1, STRING_BUFFER_3
	checkflag ENGINE_PARRY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_PARRY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ParryWantsBattle

.WantsRematch:
	farsjump ParryBattleWithMeScript

.WantsBattle:
	getlandmarkname ROUTE_45, STRING_BUFFER_5
	farsjump ParryHaventYouGottenToScript

ParryPhoneScript2:
	gettrainername HIKER, PARRY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_PARRY_READY_FOR_REMATCH
	iftruefwd .GenericCall
	checkflag ENGINE_PARRY_REMATCHED_TODAY
	iftruefwd .GenericCall
	rematchcall RematchIncomingCall, REMATCH_PARRY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ParryWantsBattle

.GenericCall:
	farsjump Phone_GenericCall_Male

ParryWantsBattle:
	getlandmarkname ROUTE_45, STRING_BUFFER_5
	setflag ENGINE_PARRY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male
