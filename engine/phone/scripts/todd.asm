ToddPhoneScript1:
	gettrainername CAMPER, TODD1, STRING_BUFFER_3
	checkflag ENGINE_TODD_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_TODD
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ToddWantsBattle

.NotSaturday:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftruefwd .SaleOn
	farsjump ToddNoItemScript

.WantsBattle:
	getlandmarkname ROUTE_34, STRING_BUFFER_5
	farsjump ToddForwardScript

.SaleOn:
	farsjump ToddHurryScript

ToddPhoneScript2:
	gettrainername CAMPER, TODD1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_TODD_READY_FOR_REMATCH
	iftruefwd .TryForSale
	checkflag ENGINE_TODD_REMATCHED_TODAY
	iftruefwd .TryForSale
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iffalsefwd .NoGoldenrod
	rematchcall RematchIncomingCall, REMATCH_TODD
	ifequalfwd REMATCHCALL_WANTS_BATTLE, ToddWantsBattle

.TryForSale:
	farscall PhoneScript_Random2
	ifequalfwd $0, ToddDeptStoreSale

.NoGoldenrod:
	farscall PhoneScript_Random3
	ifequalfwd $0, ToddFoundRare
	farsjump Phone_GenericCall_Male

ToddWantsBattle:
	getlandmarkname ROUTE_34, STRING_BUFFER_5
	setflag ENGINE_TODD_READY_FOR_REMATCH
	farsjump PhoneScript_WantsToBattle_Male

ToddFoundRare:
	farsjump Phone_CheckIfUnseenRare_Male

ToddDeptStoreSale:
	setflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	farsjump ToddItemScript
