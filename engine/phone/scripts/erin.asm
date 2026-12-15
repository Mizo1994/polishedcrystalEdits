ErinPhoneScript1:
	gettrainername PICNICKER, ERIN1, STRING_BUFFER_3
	checkflag ENGINE_ERIN_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Female
	rematchcall RematchPlayerCall, REMATCH_ERIN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ErinWantsBattle

.NotSaturday:
	farsjump ErinWorkingHardScript

.WantsBattle:
	getlandmarkname ROUTE_46, STRING_BUFFER_5
	farsjump ErinComeBattleScript

ErinPhoneScript2:
	gettrainername PICNICKER, ERIN1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_ERIN_READY_FOR_REMATCH
	iftruefwd .GenericCall
	checkflag ENGINE_ERIN_REMATCHED_TODAY
	iftruefwd .GenericCall
	rematchcall RematchIncomingCall, REMATCH_ERIN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ErinWantsBattle

.GenericCall:
	farsjump Phone_GenericCall_Female

ErinWantsBattle:
	getlandmarkname ROUTE_46, STRING_BUFFER_5
	setflag ENGINE_ERIN_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Female
