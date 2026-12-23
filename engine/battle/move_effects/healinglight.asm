BattleCommand_healweather:
	farcall CheckFullHP
	jr z, .full

	; same variant as the displayed name and type (see GetHealingLightVariant)
	call GetMoveUserSpeciesForm
	farcall GetHealingLightVariant
	ld [wBattleAnimParam], a
	call AnimateCurrentMove

	call GetWeatherAfterUserUmbrella
	cp WEATHER_SUN
	jr z, .goodheal

	push af
	call GetSolarizedWeather
	jr nz, .not_solarized
	pop af
	farcall BeginAndShowUserAbility
	call .goodheal
	farjp EndAbility

.not_solarized
	pop af
	and a
	jr z, .normalheal
	cp WEATHER_TWILIGHT
	jr nz, .badheal
	; Twilight boosts Moonlight, but not Morning Sun or Synthesis
	call CheckUserHasMoonlight
	jr z, .goodheal
.normalheal
	call GetHalfMaxHP
	jr .amount_ok
.badheal
	call GetQuarterMaxHP
	jr .amount_ok
.goodheal
	call GetThirdMaxHP
	sla c
	rl b
.amount_ok
	farcall RestoreHP
	call UpdateUserInParty

; 'regained health!'
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

.full
	call AnimateFailedMove
	ld hl, HPIsFullText
	jmp StdBattleTextbox

CheckUserHasMoonlight:
; z if the user's HealingLight is Moonlight. Preserves hl.
	push hl
	call GetMoveUserSpeciesForm
	farcall GetHealingLightVariant
	pop hl
	dec a ; 1 = Moonlight
	ret
