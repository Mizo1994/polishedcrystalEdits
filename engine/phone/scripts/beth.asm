BethPhoneScript1:
	gettrainername COOLTRAINERF, BETH1, STRING_BUFFER_3
	checkflag ENGINE_BETH_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Female
	rematchcall RematchPlayerCall, REMATCH_BETH
	ifequalfwd REMATCHCALL_WANTS_BATTLE, BethWantsBattle

.NotFriday:
	farsjump BethHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_26, STRING_BUFFER_5
	farsjump BethBattleReminderScript

BethPhoneScript2:
	gettrainername COOLTRAINERF, BETH1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_BETH_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_BETH_REMATCHED_TODAY
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_BETH
	ifequalfwd REMATCHCALL_WANTS_BATTLE, BethWantsBattle

.Generic:
	farsjump Phone_GenericCall_Female

BethWantsBattle:
	getlandmarkname ROUTE_26, STRING_BUFFER_5
	setflag ENGINE_BETH_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Female
