; These are here rather than with the other move effects because the Effect
; Commands bank is full.

PartnerHitEffect:
; The extra effects of Eevee's partner moves and Sparkling Aria, after the hit. They aren't added
; effects by chance, so Shield Dust and Sheer Force don't matter.
	ld a, [wAttackMissed]
	and a
	ret nz
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_GLITZY_GLOW
	jr z, .GlitzyGlow
	cp EFFECT_BADDY_BAD
	jr z, .BaddyBad
	cp EFFECT_SAPPY_SEED
	jr z, .SappySeed
	cp EFFECT_FREEZY_FROST
	jr z, .FreezyFrost

; Sparkly Swirl and Sparkling Aria: cure the status of the user's team.
	call CureTeamStatus
	ret z
	call UpdateBattleHuds
	ld hl, TeamStatusCuredText
	jmp StdBattleTextbox

.GlitzyGlow:
; Set up Light Screen, unless it's already up.
	call .GetScreens
	ld a, [hl]
	and SCREENS_LIGHT_SCREEN
	ret nz
	ld a, b
	swap a
	or [hl]
	ld [hl], a
	ld hl, LightScreenEffectText
	jmp StdBattleTextbox

.BaddyBad:
; Set up Reflect, unless it's already up.
	call .GetScreens
	ld a, [hl]
	and SCREENS_REFLECT
	ret nz
	ld a, b
	or [hl]
	ld [hl], a
	ld hl, ReflectEffectText
	jmp StdBattleTextbox

.GetScreens:
; hl = the screens on the user's side, b = how many turns a new one lasts
	ld a, HELD_PROLONG_SCREENS
	farcall GetItemBoostedDuration
	ld b, a
	ld hl, wPlayerScreens
	ldh a, [hBattleTurn]
	and a
	ret z
	ld hl, wEnemyScreens
	ret

.SappySeed:
; Seed the target, unless it can't be or already is.
	call HasOpponentFainted
	ret z
	farcall CheckSubHit
	ret nz
	call CheckIfTargetIsGrassType
	ret z
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVarAddr
	bit SUBSTATUS_LEECH_SEED, [hl]
	ret nz
	set SUBSTATUS_LEECH_SEED, [hl]
	ld hl, WasSeededText
	jmp StdBattleTextbox

.FreezyFrost:
; Reset everyone's stat changes, if there are any.
	ld d, 0
	ld hl, wPlayerStatLevels
	call .ResetStatLevels
	ld hl, wEnemyStatLevels
	call .ResetStatLevels
	ld a, d
	and a
	ret z
	ld hl, EliminatedStatsText
	jmp StdBattleTextbox

.ResetStatLevels:
; Sets d to nonzero if any stat was changed.
	ld b, NUM_LEVEL_STATS
.stat_loop
	ld a, [hl]
	xor BASE_STAT_LEVEL
	or d
	ld d, a
	ld a, BASE_STAT_LEVEL
	ld [hli], a
	dec b
	jr nz, .stat_loop
	ret

HealBellEffect:
	call CureTeamStatus
	farcall AnimateCurrentMove
	farcall CheckUserIsAromatherapyUser
	ld hl, SoothingAromaText
	jr c, .got_text
	ld hl, BellChimedText
.got_text
	jmp StdBattleTextbox

CureTeamStatus:
; Cures the status of the user's whole team. Returns nz if anyone had one.
	ld hl, wPartyMon1Status
	ldh a, [hBattleTurn]
	and a
	jr z, .got_status
	ld hl, wOTPartyMon1Status
.got_status
	push hl
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld e, [hl]
	ld [hl], 0
	pop hl
	ld bc, PARTYMON_STRUCT_LENGTH
	ld d, PARTY_LENGTH
.loop
	ld a, [hl]
	or e
	ld e, a
	ld [hl], 0
	add hl, bc
	dec d
	jr nz, .loop
	ld a, e
	and a
	ret
