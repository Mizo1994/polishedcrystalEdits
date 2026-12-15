AnthonyPhoneScript1:
	gettrainername HIKER, ANTHONY1, STRING_BUFFER_3
	checkflag ENGINE_ANTHONY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_ANTHONY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, AnthonyWantsBattle

.NotFriday:
	checkflag ENGINE_DUNSPARCE_SWARM
	iftruefwd .AlreadySwarming
	farsjump AnthonyHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_33, STRING_BUFFER_5
	farsjump AnthonyReminderScript

.AlreadySwarming:
	getlandmarkname ROUTE_33, STRING_BUFFER_5
	farsjump AnthonyHurryScript

AnthonyPhoneScript2:
	gettrainername HIKER, ANTHONY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iffalsefwd .TriesSwarm
	checkflag ENGINE_ANTHONY_READY_FOR_REMATCH
	iftruefwd .TriesSwarm
	checkflag ENGINE_ANTHONY_REMATCHED_TODAY
	iftruefwd .TriesSwarm
	rematchcall RematchIncomingCall, REMATCH_ANTHONY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, AnthonyWantsBattle

.TriesSwarm:
	farscall PhoneScript_Random5
	ifequalfwd $0, AnthonyTriesDunsparceSwarm
	farsjump Phone_GenericCall_Male

AnthonyWantsBattle:
	getlandmarkname ROUTE_33, STRING_BUFFER_5
	setflag ENGINE_ANTHONY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

AnthonyTriesDunsparceSwarm:
	checkflag ENGINE_DUNSPARCE_SWARM
	iftruefwd .Generic
	setflag ENGINE_DUNSPARCE_SWARM
	getmonname DUNSPARCE, STRING_BUFFER_4
	swarm SWARM_DUNSPARCE, DARK_CAVE_VIOLET_ENTRANCE
	getlandmarkname DARK_CAVE, STRING_BUFFER_5
	farsjump AnthonySwarmScript

.Generic:
	farsjump Phone_GenericCall_Male
