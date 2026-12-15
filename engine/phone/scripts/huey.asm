HueyPhoneScript1:
	gettrainername SAILOR, HUEY1, STRING_BUFFER_3
	checkflag ENGINE_HUEY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_HUEY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, HueyWantsBattle

.NotWednesday:
	special RandomPhoneMon
	farsjump HueyHangUpScript

.WantsBattle:
	getlandmarkname LIGHTHOUSE, STRING_BUFFER_5
	farsjump HueyWantsBattleScript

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
	farsjump PhoneScript_MonFlavorText

HueyWantsBattle:
	getlandmarkname LIGHTHOUSE, STRING_BUFFER_5
	setflag ENGINE_HUEY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male
