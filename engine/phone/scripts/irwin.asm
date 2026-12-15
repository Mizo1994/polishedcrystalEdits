IrwinPhoneScript1:
	gettrainername JUGGLER, IRWIN1, STRING_BUFFER_3
	checkflag ENGINE_IRWIN_READY_FOR_REMATCH
	iftruefwd .WantsBattle
	farscall PhoneScript_AnswerPhone_Male
	rematchcall RematchPlayerCall, REMATCH_IRWIN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, IrwinWantsBattle
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftruefwd .Rockets
	farsjump IrwinRandomTextScript

.Rockets:
	farsjump IrwinRocketRumorScript

.WantsBattle:
	getlandmarkname ROUTE_35, STRING_BUFFER_5
	farwritetext IrwinReminderText
	end

IrwinPhoneScript2:
	gettrainername JUGGLER, IRWIN1, STRING_BUFFER_3
	farscall PhoneScript_GreetPhone_Male
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftruefwd .Rockets
	checkflag ENGINE_IRWIN_READY_FOR_REMATCH
	iftruefwd .Rumor
	checkflag ENGINE_IRWIN_REMATCHED_TODAY
	iftruefwd .Rumor
	rematchcall RematchIncomingCall, REMATCH_IRWIN
	ifequalfwd REMATCHCALL_WANTS_BATTLE, IrwinWantsBattle
.Rumor:
	farsjump IrwinRumorScript

.Rockets:
	farsjump IrwinRocketRumorScript

IrwinWantsBattle:
	getlandmarkname ROUTE_35, STRING_BUFFER_5
	setflag ENGINE_IRWIN_READY_FOR_REMATCH
	farwritetext IrwinBattleRematchText
	promptbutton
	farsjump PhoneScript_HangupText_Male
