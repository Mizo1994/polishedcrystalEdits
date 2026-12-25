AI_Redundant:
; Check if move effect c will fail because it's already been used.
; Return z if the move is a good choice.
; Return nz if the move is a bad choice.
	ld a, c
	ld hl, .Moves
	ld de, 3
	call IsInArray
	jmp nc, .NotRedundant
	inc hl
	jmp IndirectHL

.Moves:
	dbw EFFECT_DREAM_EATER,   .DreamEater
	dbw EFFECT_HEAL,          .Heal
	dbw EFFECT_ROAR,          .Roar
	dbw EFFECT_LIGHT_SCREEN,  .LightScreen
	dbw EFFECT_FOCUS_ENERGY,  .FocusEnergy
	dbw EFFECT_CONFUSE,       .Confuse
	dbw EFFECT_DAZZLE,        .Confuse
	dbw EFFECT_TRANSFORM,     .Transform
	dbw EFFECT_METRONOME,     .Metronome
	dbw EFFECT_REFLECT,       .Reflect
	dbw EFFECT_SUBSTITUTE,    .Substitute
	dbw EFFECT_LEECH_SEED,    .LeechSeed
	dbw EFFECT_DISABLE,       .Disable
	dbw EFFECT_ENCORE,        .Encore
	dbw EFFECT_TAUNT,         .Taunt
	dbw EFFECT_SPELLBIND,     .Spellbind
	dbw EFFECT_FAIRY_DUST,    .Spellbind
	dbw EFFECT_SLEEP_TALK,    .SleepTalk
	dbw EFFECT_MEAN_LOOK,     .MeanLook
	dbw EFFECT_QUIVER_DANCE,  .QuiverDance
	dbw EFFECT_CURSE,         .Curse
	dbw EFFECT_GRUDGE,        .Grudge
	dbw EFFECT_SEANCE,        .Seance
	dbw EFFECT_MYCELIUM_TRAP, .MyceliumTrap
	dbw EFFECT_SPIKES,        .Spikes
	dbw EFFECT_TOXIC_SPIKES,  .ToxicSpikes
	dbw EFFECT_STICKY_WEB,    .StickyWeb
	dbw EFFECT_WISH,          .Wish
	dbw EFFECT_FORESIGHT,     .Foresight
	dbw EFFECT_PERISH_SONG,   .PerishSong
	dbw EFFECT_SANDSTORM,     .Sandstorm
	dbw EFFECT_HAIL,          .Hail
	dbw EFFECT_ATTRACT,       .Attract
	dbw EFFECT_SAFEGUARD,     .Safeguard
	dbw EFFECT_RAIN_DANCE,    .RainDance
	dbw EFFECT_SUNNY_DAY,     .SunnyDay
	dbw EFFECT_TWILIGHT_NIGHT, .TwilightNight
	dbw EFFECT_TELEPORT,      .Teleport
	dbw EFFECT_COACHING,      .Coaching
	dbw EFFECT_CHILLY_RECEPTION, .ChillyReception
	dbw EFFECT_HEAL_BELL,     .HealBell
	dbw EFFECT_HEALING_LIGHT, .HealingLight
	dbw EFFECT_SWAGGER,       .Swagger
	dbw EFFECT_FLATTER,       .Swagger
	dbw EFFECT_FUTURE_SIGHT,  .FutureSight
	dbw EFFECT_BATON_PASS,    .BatonPass
	dbw EFFECT_ROOST,         .Roost
	dbw EFFECT_TRICK_ROOM,    .TrickRoom
	dbw EFFECT_TAILWIND,      .Tailwind
	dbw EFFECT_MAGNET_RISE,   .MagnetRise
	dbw EFFECT_SPELL_WARD,    .SpellWard
	dbw EFFECT_AURORA_VEIL,   .AuroraVeil
	dbw EFFECT_DESTINY_BOND,  .DestinyBond
	dbw EFFECT_FAKE_OUT,      .FakeOut
	dbw EFFECT_FIRST_IMPRESSION, .FakeOut
	dbw EFFECT_STRENGTH_SAP,  .StrengthSap
	dbw EFFECT_ARCANE_BLOOM,  .ArcaneBloom
	dbw EFFECT_POWER_TRICK,   .PowerTrick
	db -1

.Confuse:
	ld a, [wPlayerSubStatus3]
	bit SUBSTATUS_CONFUSED, a
	ret nz
	ld a, [wPlayerGuards]
	and GUARD_SAFEGUARD
	ret

.Disable:
	ld a, [wPlayerDisableCount]
	and a
	ret

.Encore:
	ld a, [wPlayerEncoreCount]
	and a
	ret

.Taunt:
	ld a, [wPlayerTauntCount]
	and TAUNT_COUNT_MASK
	ret

.Spellbind:
	; fails if already statused, or behind a Substitute or Safeguard
	ld a, [wBattleMonStatus]
	and a
	ret nz
	ld a, [wPlayerSubStatus4]
	bit SUBSTATUS_SUBSTITUTE, a
	ret nz
	ld a, [wPlayerGuards]
	and GUARD_SAFEGUARD
	ret

.FocusEnergy:
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_FOCUS_ENERGY, a
	ret

.Foresight:
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IDENTIFIED, a
	ret

.FutureSight:
	ld a, [wEnemyFutureSightCount]
	and a
	ret

.LeechSeed:
	ld a, [wPlayerSubStatus4]
	bit SUBSTATUS_LEECH_SEED, a
	ret

.LightScreen:
	ld a, [wEnemyScreens]
	and SCREENS_LIGHT_SCREEN
	ret

.MeanLook:
	ld a, [wEnemySubStatus2]
	bit SUBSTATUS_CANT_RUN, a
	ret

.QuiverDance:
	; As Clangorous Soul, it fails if the user can't pay for it or is maxed out.
	farcall CheckUserIsClangorousSoulUser
	jr nc, .not_clangorous_soul
	farcall CheckClangorousSoulFails
	jr c, .quiver_dance_fails
	jr .quiver_dance_ok
.not_clangorous_soul
	; As Dragon Cheer, it fails while it's still cheering on the user's side.
	farcall CheckUserIsDragonCheerUser
	jr nc, .not_dragon_cheer
	ld a, [wEnemyHazards]
	and HAZARDS_DRAGON_CHEER
	ret nz
	; It also fails if the user can't pay 1/4 of its max HP.
	call GetQuarterMaxHP
	call CompareHP
	jr c, .quiver_dance_fails
	jr z, .quiver_dance_fails
	jr .quiver_dance_ok
.not_dragon_cheer
	; As No Retreat, it fails if the user already used it.
	ld a, [wEnemySubStatus2]
	bit SUBSTATUS_NO_RETREAT, a
	ret nz
.quiver_dance_ok
	xor a
	ret
.quiver_dance_fails
	or 1
	ret

.PerishSong:
	ld a, [wPlayerPerishCount]
	and a
	ret

.Reflect:
	ld a, [wEnemyScreens]
	and SCREENS_REFLECT
	ret

.BatonPass:
.ChillyReception:
	; useful if it can start hail, or else if it can switch
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	jmp nz, .NotRedundant
	; fallthrough
.Teleport:
.Coaching:
.HealBell:
	; only useful if the enemy has another Pokemon to send in (or to heal)
	call StackCallOpponentTurn
	jr .check_others
.Roar:
	; it also raises Attack and Sp. Atk, so it's useful against the last Pokemon
	ld a, [wEnemyAtkLevel]
	cp MAX_STAT_LEVEL
	jr c, .roar_ok
	ld a, [wEnemySAtkLevel]
	cp MAX_STAT_LEVEL
	jr c, .roar_ok
.check_others
	push hl
	push de
	push bc
	farcall CheckAnyOtherAliveOpponentMons
	pop bc
	pop de
	pop hl
	jmp .InvertZero
.roar_ok
	xor a
	ret

.Tailwind:
	ld a, [wEnemyTailwindCount]
	and SIDE_TAILWIND
	ret

.MagnetRise:
	ld a, [wEnemySideStatus]
	and SIDE_MAGNET_RISE
	ret

.SpellWard:
	ld a, [wEnemyWards]
	and WARDS_SPELL_WARD
	ret

.AuroraVeil:
	; only works in hail
	call GetWeatherAfterCloudNine
	cp WEATHER_HAIL
	ret nz
	ld a, [wEnemyWards]
	and WARDS_AURORA_VEIL
	ret

.Safeguard:
	ld a, [wEnemyGuards]
	and GUARD_SAFEGUARD
	ret

.Substitute:
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_SUBSTITUTE, a
	ret

.Swagger:
	ld a, [wPlayerSubStatus3]
	bit SUBSTATUS_CONFUSED, a
	ret

.Metronome:
	; Only redundant for a transformed Ditto (who uses this slot as Transform).
	ld a, [wEnemyMonSpecies]
	cp DITTO
	jr nz, .metronome_ok
	ld a, [wEnemySubStatus2]
	bit SUBSTATUS_TRANSFORMED, a
	ret
.metronome_ok
	xor a
	ret

.Transform:
	ld a, [wEnemySubStatus2]
	bit SUBSTATUS_TRANSFORMED, a
	ret

.SleepTalk:
	ld a, [wEnemyMonStatus]
	and SLP_MASK
	jr .InvertZero

.Spikes:
	ld a, [wPlayerHazards]
	or ~HAZARDS_SPIKES
	inc a
	jr .InvertZero

.ToxicSpikes:
	ld a, [wPlayerHazards]
	and HAZARDS_TOXIC_SPIKES
	cp (HAZARDS_TOXIC_SPIKES / 3) * 2
	jr .InvertZero

.Wish:
	ld a, [wEnemyWishCount]
	and WISH_TURNS
	jr z, .NotRedundant
	jr .Redundant

.StickyWeb:
	ld a, [wPlayerHazards]
	and HAZARDS_STICKY_WEB
	xor HAZARDS_STICKY_WEB
	jr .InvertZero

.Sandstorm:
	ld a, [wBattleWeather]
	cp WEATHER_SANDSTORM
	jr .InvertZero

.Hail:
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	jr .InvertZero

.Attract:
	farcall CheckOppositeGender
	jr c, .Redundant
	jr z, .Redundant
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IN_LOVE, a
	ret

.Curse:
	call CheckIfUserIsGhostType
	jr nz, .NotRedundant
	ld a, [wPlayerSideStatus]
	and SIDE_CURSE
	ret

.Grudge:
	ld a, [wPlayerWishCount]
	and WISH_GRUDGE
	ret

.Seance:
	ld a, [wPlayerSeanceCount]
	and SIDE_SEANCE
	ret

.MyceliumTrap:
	; it still absorbs HP then, but that alone isn't worth a turn
	ld a, [wPlayerSeanceCount]
	and SIDE_MYCELIUM_TRAP
	ret

.RainDance:
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	jr .InvertZero

.SunnyDay:
	ld a, [wBattleWeather]
	cp WEATHER_SUN
	jr .InvertZero

.TwilightNight:
	ld a, [wBattleWeather]
	cp WEATHER_TWILIGHT
	jr .InvertZero

.DreamEater:
	ld a, [wBattleMonStatus]
	and SLP_MASK
	; fallthrough
.InvertZero:
	jr z, .Redundant
.NotRedundant:
	xor a
	ret

.TrickRoom:
	; normally this kind of logic is relegated to smart AI, but since this move
	; never fails, we need to avoid the AI spamming it because it doesn't
	; understand how it works...
	farcall AICompareSpeed
	jr c, .Redundant
	jr .NotRedundant

.Heal:
.HealingLight:
.Roost:
	farcall AICheckEnemyMaxHP
	jr nc, .NotRedundant

.Redundant:
	ld a, 1
	and a
	ret

.FakeOut:
	; Only works on the first turn after entering battle
	ld a, [wEnemyTurnsTaken]
	cp 2
	jr nc, .Redundant
	jr .NotRedundant

.StrengthSap:
	; fails if the target's Attack can't go any lower
	ld a, [wPlayerAtkLevel]
	dec a
	jr z, .Redundant
	jr .NotRedundant

.ArcaneBloom:
	; using it again only heals
	ld a, [wEnemyWishCount]
	and WISH_ARCANE_BLOOM
	jr z, .NotRedundant
	jr .Roost

.PowerTrick:
	; only worth using to get a higher Attack
	ld a, [wEnemySideStatus]
	and SIDE_POWER_TRICK
	ret nz
	ld hl, wEnemyMonAttack
	ld de, wEnemyMonDefense
	ld a, [de]
	cp [hl]
	jr c, .Redundant
	jr nz, .NotRedundant
	inc hl
	inc de
	ld a, [hl]
	ld h, d
	ld l, e
	cp [hl]
	jr nc, .Redundant
	jr .NotRedundant

.DestinyBond:
	ld a, [wEnemySubStatus2]
	bit SUBSTATUS_DESTINY_BOND, a
	ret
