; These are here rather than with the other move effects because the Effect
; Commands bank is full.

PartnerHitEffect:
; The extra effects of Eevee's partner moves and Sparkling Aria, after the hit. They aren't added
; effects by chance, so Shield Dust and Sheer Force don't matter. Terrain Pulse's is, and
; effectchance has already rolled for it.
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
	cp EFFECT_TERRAIN_PULSE
	jr z, .TerrainPulse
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

.TerrainPulse:
	ld a, [wEffectFailed]
	and a
	ret nz
	; fallthrough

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
	ld b, NUM_ACTUAL_LEVEL_STATS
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
; Heal Bell, Aromatherapy and Magus Robe: cure the status of the user's team, and
; heal 1/4 (Magus Robe: 1/3) of everyone's max HP.
	call CureTeamStatus
	farcall AnimateCurrentMove
	farcall CheckUserIsAromatherapyUser
	ld hl, SoothingAromaText
	jr c, .got_text
	farcall CheckUserIsMagusRobeUser
	ld hl, MagusRobeText
	jr c, .got_text
	ld hl, BellChimedText
.got_text
	call StdBattleTextbox
	call HealTeam
	ret z
	ld hl, TeamRegainedHealthText
	jmp StdBattleTextbox

HealTeam:
; Heals 1/4 (Magus Robe: 1/3) of the max HP of everyone on the user's team who hasn't
; fainted.
; Returns nz if anyone was healed.
	ld e, 0
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy
	ld hl, wPartyMon1HP
	ld a, [wPartyCount]
	ld b, a
	ld a, [wCurBattleMon]
	jr .got_team
.enemy
	; wild Pokemon have no team
	ld a, [wBattleMode]
	dec a
	jr z, .user
	ld hl, wOTPartyMon1HP
	ld a, [wOTPartyCount]
	ld b, a
	ld a, [wCurOTMon]
.got_team
	ld c, a
.loop
	; skip the user, who is healed below with its HP bar
	ld a, c
	dec c
	and a
	jr z, .next
	push hl
	push de
	push bc
	call .HealPartyMon
	pop bc
	pop de
	pop hl
	jr z, .next
	ld e, 1
.next
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	dec b
	jr nz, .loop
.user
	push de
	farcall CheckFullHP
	pop de
	jr z, .user_done
	call GetMaxHP
	call .GetHealAmount
	farcall RestoreHP
	call UpdateUserInParty
	or 1
	ret
.user_done
	ld a, e
	and a
	ret

.GetHealAmount:
; bc = max HP. Returns how much of it is healed in bc. Preserves de and hl.
	farcall CheckUserIsMagusRobeUser
	jmp c, GetThirdBC
	call HalveBC
	jmp HalveBC

.HealPartyMon:
; hl = the HP of a party Pokemon. Returns z if it's fainted or at full HP.
	ld a, [hli]
	ld d, a
	or [hl]
	ret z
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld a, d
	cp b
	jr nz, .hurt
	ld a, e
	cp c
	ret z
.hurt
	push bc
	call .GetHealAmount
	ld a, e
	add c
	ld e, a
	ld a, d
	adc b
	ld d, a
	pop bc
	; cap it at max HP
	ld a, c
	sub e
	ld a, b
	sbc d
	jr nc, .got_hp
	ld d, b
	ld e, c
.got_hp
	dec hl
	dec hl
	ld a, e
	ld [hld], a
	ld [hl], d
	or 1
	ret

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
