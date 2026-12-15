DanaPhoneScript1:
	gettrainername LASS, DANA1, STRING_BUFFER_3
	checkflag ENGINE_DANA_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Female
	checkflag ENGINE_DANA_HAS_THUNDERSTONE
	iftruefwd .HasThunderstone
	rematchcall RematchPlayerCall, REMATCH_DANA
	ifequalfwd REMATCHCALL_WANTS_BATTLE, DanaWantsBattle

.NotThursday:
	farsjump DanaHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	farsjump DanaReminderScript

.HasThunderstone:
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	farsjump DanaComePickUpScript

DanaPhoneScript2:
	gettrainername LASS, DANA1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Female
	checkflag ENGINE_DANA_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_DANA_REMATCHED_TODAY
	iftruefwd .Generic
	checkflag ENGINE_DANA_HAS_THUNDERSTONE
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_DANA
	ifequalfwd REMATCHCALL_WANTS_BATTLE, DanaWantsBattle
	checkevent EVENT_DANA_GAVE_THUNDERSTONE
	iftruefwd .Thunderstone
	farscall PhoneScript_Random2
	ifequalfwd $0, DanaHasThunderstone

.Thunderstone:
	farscall PhoneScript_Random11
	ifequalfwd $0, DanaHasThunderstone

.Generic:
	farscall PhoneScript_Random3
	ifequalfwd $0, DanaFoundRare
	farsjump Phone_GenericCall_Female

DanaWantsBattle:
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	setflag ENGINE_DANA_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Female

DanaFoundRare:
	farsjump Phone_CheckIfUnseenRare_Female

DanaHasThunderstone:
	setflag ENGINE_DANA_HAS_THUNDERSTONE
	getlandmarkname ROUTE_38, STRING_BUFFER_5
	farsjump PhoneScript_FoundItem_Female
