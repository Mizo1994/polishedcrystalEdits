GavenPhoneScript1:
	gettrainername COOLTRAINERM, GAVEN1, STRING_BUFFER_3
	checkflag ENGINE_GAVEN_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_GAVEN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, GavenWantsRematch

.NotThursday:
	farsjump GavenHangUpNotThursdayScript

.WantsBattle:
	getlandmarkname ROUTE_26, STRING_BUFFER_5
	farsjump GavenReminderScript

GavenPhoneScript2:
	gettrainername COOLTRAINERM, GAVEN1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_GAVEN_READY_FOR_REMATCH
	iftruefwd .WaitingForBattle
	checkflag ENGINE_GAVEN_REMATCHED_TODAY
	iftruefwd .WaitingForBattle
	rematchcall RematchIncomingCall, REMATCH_GAVEN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, GavenWantsRematch

.WaitingForBattle:
	farscall PhoneScript_Random3
	ifequalfwd $0, GavenFoundRare
	farsjump Phone_GenericCall_Male

GavenWantsRematch:
	getlandmarkname ROUTE_26, STRING_BUFFER_5
	setflag ENGINE_GAVEN_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

GavenFoundRare:
	farsjump Phone_CheckIfUnseenRare_Male
