JackPhoneScript1:
	gettrainername SCHOOLBOY, JACK1, STRING_BUFFER_3
	checkflag ENGINE_JACK_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_JACK
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JackWantsToBattle

.NotMonday:
	farsjump JackPhoneTipsScript

.WantsBattle:
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	farsjump JackWantsBattleScript

JackPhoneScript2:
	gettrainername SCHOOLBOY, JACK1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	farscall PhoneScript_Random2
	ifequalfwd $0, JackBattleTrivia
	checkflag ENGINE_JACK_READY_FOR_REMATCH
	iftruefwd .WaitingForBattle
	checkflag ENGINE_JACK_REMATCHED_TODAY
	iftruefwd .WaitingForBattle
	rematchcall RematchIncomingCall, REMATCH_JACK
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JackWantsToBattle

.WaitingForBattle:
	farscall PhoneScript_Random3
	ifequalfwd $0, JackFindsRare
	farsjump Phone_GenericCall_Male

JackWantsToBattle:
	getlandmarkname NATIONAL_PARK, STRING_BUFFER_5
	setflag ENGINE_JACK_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

JackFindsRare:
	farsjump Phone_CheckIfUnseenRare_Male

JackBattleTrivia:
	farsjump JackTriviaScript
