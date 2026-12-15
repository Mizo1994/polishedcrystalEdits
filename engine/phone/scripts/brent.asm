BrentPhoneScript1:
	gettrainername POKEMANIAC, BRENT1, STRING_BUFFER_3
	checkflag ENGINE_BRENT_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_BRENT
	ifequalfwd REMATCHCALL_WANTS_BATTLE, BrentWantsBattle

.NotMonday:
	farsjump BrentHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_43, STRING_BUFFER_5
	farsjump BrentReminderScript

BrentPhoneScript2:
	gettrainername POKEMANIAC, BRENT1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	farscall PhoneScript_Random2
	ifequalfwd $0, BrentBillTrivia
	checkflag ENGINE_BRENT_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_BRENT_REMATCHED_TODAY
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_BRENT
	ifequalfwd REMATCHCALL_WANTS_BATTLE, BrentWantsBattle

.Generic:
	farsjump Phone_GenericCall_Male

BrentWantsBattle:
	getlandmarkname ROUTE_43, STRING_BUFFER_5
	setflag ENGINE_BRENT_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

BrentBillTrivia:
	farsjump BrentBillTriviaScript
