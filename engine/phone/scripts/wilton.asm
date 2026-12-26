WiltonPhoneScript1:
	gettrainername FISHER, WILTON1, STRING_BUFFER_3
	checkflag ENGINE_WILTON_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	checkflag ENGINE_WILTON_HAS_ITEM
	iftruefwd .HasItem
	rematchcall RematchPlayerCall, REMATCH_WILTON
	ifequalfwd REMATCHCALL_WANTS_BATTLE, WiltonWantsBattle

.NotThursday:
	farsjump WiltonHaventFoundAnythingScript

.WantsBattle:
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	farsjump WiltonNotBitingScript

.HasItem:
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	farsjump WiltonWantThisScript

WiltonPhoneScript2:
	gettrainername FISHER, WILTON1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_WILTON_READY_FOR_REMATCH
	iftruefwd .GenericCall
	checkflag ENGINE_WILTON_REMATCHED_TODAY
	iftruefwd .GenericCall
	checkflag ENGINE_WILTON_HAS_ITEM
	iftruefwd .GenericCall
	rematchcall RematchIncomingCall, REMATCH_WILTON
	ifequalfwd REMATCHCALL_WANTS_BATTLE, WiltonWantsBattle
	farscall PhoneScript_Random2
	ifequalfwd $0, WiltonHasItem

.GenericCall:
	farsjump Phone_GenericCall_Male

WiltonWantsBattle:
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	setflag ENGINE_WILTON_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

WiltonHasItem:
	setflag ENGINE_WILTON_HAS_ITEM
	getlandmarkname ROUTE_44, STRING_BUFFER_5
	clearevent EVENT_WILTON_HAS_ULTRA_BALL
	clearevent EVENT_WILTON_HAS_QUICK_BALL
	clearevent EVENT_WILTON_HAS_DREAM_BALL
	random $3
	ifequalfwd $0, .UltraBall
	ifequalfwd $1, .QuickBall
	sjumpfwd .DreamBall

.UltraBall:
	setevent EVENT_WILTON_HAS_ULTRA_BALL
	sjumpfwd .FoundItem

.QuickBall:
	setevent EVENT_WILTON_HAS_QUICK_BALL
	sjumpfwd .FoundItem

.DreamBall:
	setevent EVENT_WILTON_HAS_DREAM_BALL

.FoundItem:
	farsjump PhoneScript_FoundItem_Male
