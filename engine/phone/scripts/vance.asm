VancePhoneScript1:
	gettrainername BIRD_KEEPER, VANCE1, STRING_BUFFER_3
	checkflag ENGINE_VANCE_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_VANCE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, VanceWantsRematch

.NotWednesday:
	farsjump VanceLookingForwardScript

.WantsBattle:
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	farsjump VanceHurryHurryScript

VancePhoneScript2:
	gettrainername BIRD_KEEPER, VANCE1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_VANCE_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	checkflag ENGINE_VANCE_REMATCHED_TODAY
	iftruefwd .WantsBattle
	rematchcall RematchIncomingCall, REMATCH_VANCE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, VanceWantsRematch

.WantsBattle:
	farsjump Phone_GenericCall_Male

VanceWantsRematch:
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	setflag ENGINE_VANCE_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male
