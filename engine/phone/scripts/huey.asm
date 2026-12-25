HueyPhoneScript1:
	gettrainername SAILOR, HUEY1, STRING_BUFFER_3
	checkflag ENGINE_HUEY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_HUEY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, HueyWantsBattle

.NotWednesday:
	checkflag ENGINE_WIMPOD_SWARM
	iftruefwd .AlreadySwarming
	special RandomPhoneMon
	farsjump HueyHangUpScript

.WantsBattle:
	getlandmarkname LIGHTHOUSE, STRING_BUFFER_5
	farsjump HueyWantsBattleScript

.AlreadySwarming:
	getlandmarkname ROUTE_40, STRING_BUFFER_5
	farsjump HueyHurryScript

HueyPhoneScript2:
	gettrainername SAILOR, HUEY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_HUEY_READY_FOR_REMATCH
	iftruefwd .Flavor
	checkflag ENGINE_HUEY_REMATCHED_TODAY
	iftruefwd .Flavor
	rematchcall RematchIncomingCall, REMATCH_HUEY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, HueyWantsBattle

.Flavor:
	farscall PhoneScript_Random5
	ifequalfwd $0, HueyWimpodSwarm
	farsjump PhoneScript_MonFlavorText

HueyWimpodSwarm:
	checkflag ENGINE_WIMPOD_SWARM
	iftruefwd .AlreadySwarming
	setflag ENGINE_WIMPOD_SWARM
	getmonname WIMPOD, STRING_BUFFER_4
	getlandmarkname ROUTE_40, STRING_BUFFER_5
	farsjump HueySwarmScript

.AlreadySwarming:
	farsjump PhoneScript_MonFlavorText

HueyWantsBattle:
	getlandmarkname LIGHTHOUSE, STRING_BUFFER_5
	setflag ENGINE_HUEY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male
