JosePhoneScript1:
	gettrainername BIRD_KEEPER, JOSE2, STRING_BUFFER_3
	checkflag ENGINE_JOSE_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	checkflag ENGINE_JOSE_HAS_STAR_PIECE
	iftruefwd .HasItem
	rematchcall RematchPlayerCall, REMATCH_JOSE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JoseWantsBattle

.NotSaturday:
	farsjump JoseHangUpScript

.WantsBattle:
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	farsjump JoseReminderScript

.HasItem:
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	farsjump JoseReminderScript

JosePhoneScript2:
	gettrainername BIRD_KEEPER, JOSE2, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_JOSE_READY_FOR_REMATCH
	iftruefwd .Generic
	checkflag ENGINE_JOSE_REMATCHED_TODAY
	iftruefwd .Generic
	checkflag ENGINE_JOSE_HAS_STAR_PIECE
	iftruefwd .Generic
	rematchcall RematchIncomingCall, REMATCH_JOSE
	ifequalfwd REMATCHCALL_WANTS_BATTLE, JoseWantsBattle
	farscall PhoneScript_Random3
	ifequalfwd $0, JoseHasStarPiece

.Generic:
	farscall PhoneScript_Random3
	ifequalfwd $0, JoseFoundRare
	farsjump Phone_GenericCall_Male

JoseWantsBattle:
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	setflag ENGINE_JOSE_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

JoseFoundRare:
	farsjump Phone_CheckIfUnseenRare_Male

JoseHasStarPiece:
	setflag ENGINE_JOSE_HAS_STAR_PIECE
	getlandmarkname ROUTE_27, STRING_BUFFER_5
	farsjump PhoneScript_FoundItem_Male
