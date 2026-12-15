ChadPhoneScript1:
	gettrainername SCHOOLBOY, CHAD1, STRING_BUFFER_3
	checkflag ENGINE_CHAD_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_CHAD
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ChadWantsBattle

.NotFriday:
	farsjump ChadHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	farsjump ChadReminderScript

ChadPhoneScript2:
	gettrainername SCHOOLBOY, CHAD1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	farscall PhoneScript_Random2
	ifequalfwd $0, ChadOakGossip
	checkflag ENGINE_CHAD_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_CHAD_REMATCHED_TODAY
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_CHAD
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ChadWantsBattle

.Generic:
	farscall PhoneScript_Random3
	ifequalfwd $0, ChadFoundRare
	farsjump Phone_GenericCall_Male

ChadWantsBattle:
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	setflag ENGINE_CHAD_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

ChadFoundRare:
	farsjump Phone_CheckIfUnseenRare_Male

ChadOakGossip:
	farsjump ChadOakGossipScript
