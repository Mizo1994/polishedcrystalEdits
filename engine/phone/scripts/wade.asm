WadePhoneScript1:
	gettrainername BUG_CATCHER, WADE1, STRING_BUFFER_3
	checkflag ENGINE_WADE_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	checkflag ENGINE_WADE_HAS_ITEM
	iftruefwd .HasItem
	rematchcall RematchPlayerCall, REMATCH_WADE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, WadeWantsBattle2

.NotTuesday:
	farscall PhoneScript_Random2
	ifequalfwd $0, .NoContest
	checkflag ENGINE_DAILY_BUG_CONTEST
	iftruefwd .NoContest
	sjumpfwd .ContestToday

.NoContest:
	farsjump WadeNoBerriesScript

.ContestToday:
	farsjump PhoneScript_BugCatchingContest

.WantsBattle:
	getlandmarkname ROUTE_31, STRING_BUFFER_5
	farsjump WadeQuickBattleScript

.HasItem:
	getlandmarkname ROUTE_31, STRING_BUFFER_5
	farsjump WadeComeQuickScript

WadePhoneScript2:
	gettrainername BUG_CATCHER, WADE1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	farscall PhoneScript_Random2
	ifequalfwd $0, .NoContest
	checkflag ENGINE_DAILY_BUG_CONTEST
	iftruefwd .NoContest
	sjumpfwd .ContestToday

.NoContest:
	checkflag ENGINE_WADE_READY_FOR_REMATCH
	iftruefwd .next
	checkflag ENGINE_WADE_REMATCHED_TODAY
	iftruefwd .next
	checkflag ENGINE_WADE_HAS_ITEM
	iftruefwd .next
	farscall PhoneScript_Random2
	ifequalfwd $0, WadeHasItem2
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iffalsefwd .next
	rematchcall RematchIncomingCall, REMATCH_WADE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, WadeWantsBattle2

.next:
	farscall PhoneScript_Random3
	ifequalfwd $0, WadeFoundRare
	farsjump Phone_GenericCall_Male

.ContestToday:
	farsjump PhoneScript_BugCatchingContest

WadeWantsBattle2:
	getlandmarkname ROUTE_31, STRING_BUFFER_5
	setflag ENGINE_WADE_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

WadeFoundRare:
	farsjump Phone_CheckIfUnseenRare_Male

WadeHasItem2:
	setflag ENGINE_WADE_HAS_ITEM
	getlandmarkname ROUTE_31, STRING_BUFFER_5
	clearevent EVENT_WADE_HAS_ORAN_BERRY
	clearevent EVENT_WADE_HAS_PECHA_BERRY
	clearevent EVENT_WADE_HAS_CHERI_BERRY
	clearevent EVENT_WADE_HAS_PERSIM_BERRY
	clearevent EVENT_WADE_HAS_SITRUS_BERRY
	clearevent EVENT_WADE_HAS_BERRY_JUICE
	random $6
	ifequalfwd $0, .Berry
	ifequalfwd $1, .PsnCureBerry
	ifequalfwd $2, .PrzCureBerry
	ifequalfwd $3, .Bitterberry
	ifequalfwd $4, .SitrusBerry
	ifequalfwd $5, .BerryJuice

.Berry:
	setevent EVENT_WADE_HAS_ORAN_BERRY
	sjumpfwd .FoundBerry

.PsnCureBerry:
	setevent EVENT_WADE_HAS_PECHA_BERRY
	sjumpfwd .FoundBerry

.PrzCureBerry:
	setevent EVENT_WADE_HAS_CHERI_BERRY
	sjumpfwd .FoundBerry

.Bitterberry:
	setevent EVENT_WADE_HAS_PERSIM_BERRY
	sjumpfwd .FoundBerry

.SitrusBerry:
	setevent EVENT_WADE_HAS_SITRUS_BERRY
	sjumpfwd .FoundBerry

.BerryJuice:
	setevent EVENT_WADE_HAS_BERRY_JUICE

.FoundBerry:
	farsjump PhoneScript_FoundItem_Male
