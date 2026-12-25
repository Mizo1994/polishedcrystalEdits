TullyPhoneScript1:
	gettrainername FISHER, TULLY1, STRING_BUFFER_3
	checkflag ENGINE_TULLY_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	checkflag ENGINE_TULLY_HAS_WATER_STONE
	iftruefwd .WaterStone
	rematchcall RematchPlayerCall, REMATCH_TULLY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, TullyWantsBattle

.NotSunday:
	checkflag ENGINE_DEWPIDER_SWARM
	iftruefwd .AlreadySwarming
	farsjump TullyNoItemScript

.WantsBattle:
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	farsjump TullyForwardScript

.WaterStone:
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	farsjump TullyHurryScript

.AlreadySwarming:
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	farsjump TullySwarmHurryScript

TullyPhoneScript2:
	gettrainername FISHER, TULLY1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_TULLY_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_TULLY_REMATCHED_TODAY
	iftruefwd .Generic
	checkflag ENGINE_TULLY_HAS_WATER_STONE
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_TULLY
	ifequalfwd REMATCHCALL_WANTS_BATTLE, TullyWantsBattle
	checkevent EVENT_TULLY_GAVE_WATER_STONE
	iftruefwd .WaterStone
	farscall PhoneScript_Random2
	ifequalfwd $0, TullyFoundWaterStone

.WaterStone:
	farscall PhoneScript_Random11
	ifequalfwd $0, TullyFoundWaterStone

.Generic:
	farscall PhoneScript_Random5
	ifequalfwd $0, TullyDewpiderSwarm
	farsjump Phone_GenericCall_Male

TullyDewpiderSwarm:
	checkflag ENGINE_DEWPIDER_SWARM
	iftruefwd .AlreadySwarming
	setflag ENGINE_DEWPIDER_SWARM
	getmonname DEWPIDER, STRING_BUFFER_4
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	farsjump TullySwarmScript

.AlreadySwarming:
	farsjump Phone_GenericCall_Male

TullyWantsBattle:
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	setflag ENGINE_TULLY_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

TullyFoundWaterStone:
	setflag ENGINE_TULLY_HAS_WATER_STONE
	getlandmarkname ROUTE_42, STRING_BUFFER_5
	farsjump PhoneScript_FoundItem_Male
