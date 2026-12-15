; Trainers you can rematch by phone.
; Order matches data/phone/rematches.asm and the bits of
; wDailyRematchFlags and wDailyRematchDoneFlags.
	const_def
	const REMATCH_JACK
	const REMATCH_HUEY
	const REMATCH_GAVEN
	const REMATCH_BETH
	const REMATCH_JOSE
	const REMATCH_REENA
	const REMATCH_JOEY
	const REMATCH_WADE
	const REMATCH_RALPH
	const REMATCH_LIZ
	const REMATCH_ANTHONY
	const REMATCH_TODD
	const REMATCH_GINA
	const REMATCH_ARNIE
	const REMATCH_ALAN
	const REMATCH_DANA
	const REMATCH_CHAD
	const REMATCH_TULLY
	const REMATCH_BRENT
	const REMATCH_TIFFANY
	const REMATCH_VANCE
	const REMATCH_WILTON
	const REMATCH_PARRY
	const REMATCH_ERIN
	const REMATCH_IRWIN
DEF NUM_REMATCH_TRAINERS EQU const_value

; Each trainer has a first team plus this many rematch teams,
; stored as consecutive party IDs (e.g. JOEY1 to JOEY5).
DEF NUM_REMATCH_TIERS EQU 4

; data/phone/rematches.asm fields
rsreset
DEF REMATCH_PHONE_CONTACT rb
DEF REMATCH_TRAINER_CLASS rb
DEF REMATCH_FIRST_PARTY rb
DEF REMATCH_PREFERRED_DAYS rb 2
DEF REMATCH_TIER_BADGES rb NUM_REMATCH_TIERS
DEF REMATCH_DATA_SIZE EQU _RS

; RematchPlayerCall / RematchIncomingCall results
	const_def
	const REMATCHCALL_NONE         ; no rematch on this call
	const REMATCHCALL_READY        ; a rematch was already set up today
	const REMATCHCALL_WANTS_BATTLE ; a rematch was set up on this call

; Chance that a call sets up a rematch
DEF REMATCH_PREFERRED_DAY_CHANCE EQU 50 percent ; you call on one of their two days
DEF REMATCH_OTHER_DAY_CHANCE     EQU 15 percent ; you call on another day
DEF REMATCH_INCOMING_CHANCE      EQU 33 percent ; they call you, any day
