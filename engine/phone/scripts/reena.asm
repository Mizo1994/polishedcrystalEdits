ReenaPhoneScript1:
	gettrainername COOLTRAINERF, REENA1, STRING_BUFFER_3
	checkflag ENGINE_REENA_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Female
	rematchcall RematchPlayerCall, REMATCH_REENA
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ReenaWantsBattle

.NotSunday:
	farsjump ReenaForwardScript

.WantsBattle:
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	farsjump ReenaHurryScript

ReenaPhoneScript2:
	gettrainername COOLTRAINERF, REENA1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_REENA_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_REENA_REMATCHED_TODAY
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_REENA
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ReenaWantsBattle

.Generic:
	farsjump Phone_GenericCall_Female

ReenaWantsBattle:
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	setflag ENGINE_REENA_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Female
