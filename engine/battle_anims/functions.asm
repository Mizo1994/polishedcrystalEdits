FarDeinitBattleAnimation:
	farjp DeinitBattleAnimation

FarReinitBattleAnimFrameset:
	farjp ReinitBattleAnimFrameset

DoBattleAnimFrame:
	ld hl, BATTLEANIMSTRUCT_FUNCTION
	add hl, bc
	ld a, [hl]
	call StackJumpTable

.Jumptable:
; entries correspond to BATTLEANIMFUNC_* constants
	table_width 2
	dw BattleAnimFunction_Null
	dw BattleAnimFunction_MoveFromUserToTarget
	dw BattleAnimFunction_MoveFromUserToTargetAndDisappear
	dw BattleAnimFunction_MoveInCircle
	dw BattleAnimFunction_MoveWaveToTarget
	dw BattleAnimFunction_ThrowFromPlayerToEnemy
	dw BattleAnimFunction_ThrowFromPlayerToEnemyAndDisappear
	dw BattleAnimFunction_Drop
	dw BattleAnimFunction_MoveFromUserToTargetSpinAround
	dw BattleAnimFunction_Shake
	dw BattleAnimFunction_FireBlast
	dw BattleAnimFunction_RazorLeaf
	dw BattleAnimFunction_Bubble
	dw BattleAnimFunction_Surf
	dw BattleAnimFunction_Sing
	dw BattleAnimFunction_WaterGun
	dw BattleAnimFunction_Ember
	dw BattleAnimFunction_Powder
	dw BattleAnimFunction_PokeBall
	dw BattleAnimFunction_PokeBallBlocked
	dw BattleAnimFunction_Recover
	dw BattleAnimFunction_ThunderWave
	dw BattleAnimFunction_Clamp_Encore
	dw BattleAnimFunction_Bite
	dw BattleAnimFunction_SolarBeam
	dw BattleAnimFunction_Gust
	dw BattleAnimFunction_RazorWind
	dw BattleAnimFunction_Kick
	dw BattleAnimFunction_Absorb
	dw BattleAnimFunction_Egg
	dw BattleAnimFunction_MoveUp
	dw BattleAnimFunction_Wrap
	dw BattleAnimFunction_LeechSeed
	dw BattleAnimFunction_Sound
	dw BattleAnimFunction_ConfuseRay
	dw BattleAnimFunction_Dizzy
	dw BattleAnimFunction_Amnesia
	dw BattleAnimFunction_FloatUp
	dw BattleAnimFunction_Dig
	dw BattleAnimFunction_String
	dw BattleAnimFunction_Paralyzed
	dw BattleAnimFunction_SpiralDescent
	dw BattleAnimFunction_PoisonGas
	dw BattleAnimFunction_Horn
	dw BattleAnimFunction_Needle
	dw BattleAnimFunction_PetalDance
	dw BattleAnimFunction_ThiefPayday
	dw BattleAnimFunction_AbsorbCircle
	dw BattleAnimFunction_Bonemerang
	dw BattleAnimFunction_Shiny
	dw BattleAnimFunction_SkyAttack
	dw BattleAnimFunction_GrowthSwordsDance
	dw BattleAnimFunction_SmokeFlameWheel
	dw BattleAnimFunction_PresentSmokescreen
	dw BattleAnimFunction_StrengthSeismicToss
	dw BattleAnimFunction_SpeedLine
	dw BattleAnimFunction_Sludge
	dw BattleAnimFunction_MetronomeHand
	dw BattleAnimFunction_MetronomeSparkleSketch
	dw BattleAnimFunction_Agility
	dw BattleAnimFunction_SacredFire
	dw BattleAnimFunction_SafeguardProtect
	dw BattleAnimFunction_LockOnMindReader
	dw BattleAnimFunction_Spikes
	dw BattleAnimFunction_HealBellNotes
	dw BattleAnimFunction_BatonPass
	dw BattleAnimFunction_Conversion
	dw BattleAnimFunction_EncoreBellyDrum
	dw BattleAnimFunction_SwaggerMorningSun
	dw BattleAnimFunction_HiddenPower
	dw BattleAnimFunction_HiddenPower_Fast
	dw BattleAnimFunction_Curse
	dw BattleAnimFunction_PerishSong
	dw BattleAnimFunction_RapidSpin
	dw BattleAnimFunction_BetaPursuit
	dw BattleAnimFunction_RainSandstorm
	dw BattleAnimFunction_AnimObjB0
	dw BattleAnimFunction_PsychUp
	dw BattleAnimFunction_AncientPower
	dw BattleAnimFunction_RockSmash
	dw BattleAnimFunction_Cotton
	dw BattleAnimFunction_PauseThenRush
	dw BattleAnimFunction_RockTomb
	dw BattleAnimFunction_PowerGem
	dw BattleAnimFunction_BubbleSplash
	dw BattleAnimFunction_Moon
	dw BattleAnimFunction_PokeBall_BG
	dw BattleAnimFunction_AirCutter
	dw BattleAnimFunction_RadialMoveOut
	dw BattleAnimFunction_RadialMoveOut_Slow
	dw BattleAnimFunction_RadialMoveOut_VerySlow
	dw BattleAnimFunction_RadialMoveOut_Fast
	dw BattleAnimFunction_RadialMoveOut_Spore
	dw BattleAnimFunction_RadialMoveOut_Stats
	dw BattleAnimFunction_PowerUp
	dw BattleAnimFunction_Roost
	dw BattleAnimFunction_LastResort
	dw BattleAnimFunction_DarkPulse
	dw BattleAnimFunction_SpiralDescent_Fast
	dw BattleAnimFunction_RadialMoveIn
	dw BattleAnimFunction_NightSlash
	dw BattleAnimFunction_SteamEngulf
	dw BattleAnimFunction_RadialMoveOut_CP_BG
	dw BattleAnimFunction_WishStar
	dw BattleAnimFunction_BugSwarm
	dw BattleAnimFunction_CircleThenCloseIn
	dw BattleAnimFunction_MoveWaveToTargetFromParam
	dw BattleAnimFunction_TailwindFeather
	dw BattleAnimFunction_SwayToTarget
	dw BattleAnimFunction_PressDown
	dw BattleAnimFunction_UserAnger
	dw BattleAnimFunction_SpellWardWand
	dw BattleAnimFunction_Aromatherapy
	dw BattleAnimFunction_WindStreak
	dw BattleAnimFunction_Spotlight
	dw BattleAnimFunction_ThroatChop
	dw BattleAnimFunction_AriaRise
	dw BattleAnimFunction_AriaConverge
	dw BattleAnimFunction_AriaCircle
	dw BattleAnimFunction_AriaHold
	dw BattleAnimFunction_Drum
	dw BattleAnimFunction_Drumstick
	dw BattleAnimFunction_DrumRoot
	dw BattleAnimFunction_WaterShuriken
	dw BattleAnimFunction_WindBlade
	dw BattleAnimFunction_PowerTrick
	dw BattleAnimFunction_BoilBubble
	dw BattleAnimFunction_IceBlock
	dw BattleAnimFunction_CrystalShard
	dw BattleAnimFunction_AcidDrip
	dw BattleAnimFunction_CorrosionSmoke
	dw BattleAnimFunction_LaughingGas
	dw BattleAnimFunction_ArcaneBloom
	dw BattleAnimFunction_ArcanePetalIn
	dw BattleAnimFunction_ArcanePetalOut
	dw BattleAnimFunction_SoulPiece
	dw BattleAnimFunction_SeanceGhost
	dw BattleAnimFunction_SeanceSummon
	dw BattleAnimFunction_SeanceFlame
	dw BattleAnimFunction_MagusRobe
	dw BattleAnimFunction_EvilEyes
	dw BattleAnimFunction_BloodDrop
	dw BattleAnimFunction_FeatherBurst
	dw BattleAnimFunction_Glaive
	dw BattleAnimFunction_AirSlash
	dw BattleAnimFunction_GravApple
	dw BattleAnimFunction_SquishedApple
	dw BattleAnimFunction_VoltTackle
	dw BattleAnimFunction_VoltTrail
	dw BattleAnimFunction_StartAtFrame
	dw BattleAnimFunction_IcePeak
	dw BattleAnimFunction_IcePeakPiece
	dw BattleAnimFunction_NeedleSwarm
	dw BattleAnimFunction_PoisonSpray
	dw BattleAnimFunction_Barb
	assert_table_length NUM_BATTLEANIMFUNCS

BattleAnim_AnonJumptable:
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	jmp OffsetStackJumpTable

BattleAnim_IncAnonJumptableIndex:
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_Null:
	call BattleAnim_AnonJumptable
.anon_dw
	dw DoNothing
	dw FarDeinitBattleAnimation

BattleAnimFunction_Spotlight:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw DoNothing

.zero:
; Go to the spotlight's frame, which is third in the frameset (the first two are
; the frame that other objects use, and battleoamend).
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld [hl], 2 - 1 ; about to be incremented
	ret

BattleAnimFunction_ThroatChop:
; Throat Chop's hand and the line it leaves: they stay on the throat, shaking up
; and down, until anim_incobj removes them.
; With a nonzero param (the hand), first fly in from the user's side: it takes
; that many frames, at 8 pixels per frame.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .fly_in
	dw .shake
	dw FarDeinitBattleAnimation

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	and a
	jr z, .land
.fly_in
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .land
	dec [hl]
	; 8 pixels to the side for each frame left
	add a
	add a
	add a
	cpl
	inc a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

.land
	call BattleAnim_IncAnonJumptableIndex
	xor a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
.shake
	; keep the line's last frame from flickering away (the hand only has one)
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld a, [hl]
	inc a ; before the first frame, this is -1
	cp 7 + 1
	jr c, .got_frame
	ld hl, BATTLEANIMSTRUCT_DURATION
	add hl, bc
	ld [hl], 1
.got_frame
	; shake by 2 pixels for the first 16 frames, then by 1
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, 2
	cp 16
	jr c, .got_distance
	dec d
.got_distance
	and %10 ; change direction every 2 frames
	ld a, d
	jr z, .got_offset
	cpl
	inc a
.got_offset
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_ThrowFromPlayerToEnemyAndDisappear:
	call BattleAnimFunction_ThrowFromPlayerToEnemy
	ret c
	jmp FarDeinitBattleAnimation

BattleAnimFunction_ThrowFromPlayerToEnemy:
	; If x coord at $88 or beyond, abort.
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	ret nc
	; Move right 2 pixels
	add $2
	ld [hl], a
	; Move down 1 pixel
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	; Decrease ??? and hold onto its previous value (argument of the sine function)
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	; Get ???, which is the amplitude of the sine function
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	farcall Sine
	; Store the result in the Y offset
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	; Carry flag denotes success
	scf
	ret

BattleAnimFunction_MoveWaveToTarget:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	jmp nc, FarDeinitBattleAnimation

	add $2
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
rept 4
	inc [hl]
endr
	ld d, $10
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	sra a
	sra a
	sra a
	sra a
	ld [hl], a
	ret

BattleAnimFunction_MoveInCircle:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	xor a
	bit 7, [hl]
	jr z, .got_starting_position
	ld a, $20
.got_starting_position
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld [hl], a
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_MoveFromUserToTarget:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw FarDeinitBattleAnimation

.zero
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	ret nc
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

BattleAnimFunction_MoveFromUserToTargetAndDisappear:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	jr nc, .done
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_PokeBall_BG:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .load_ball_palette
	dw BattleAnimFunction_PokeBall.throw_ball
	dw DoNothing
	dw BattleAnimFunction_PokeBall.prepare_bounce
	dw BattleAnimFunction_PokeBall.bounce
	dw DoNothing
	dw BattleAnimFunction_PokeBall.shake
	dw BattleAnimFunction_PokeBall.seven
	dw BattleAnimFunction_PokeBall.eight_or_ten
	dw DoNothing
	dw BattleAnimFunction_PokeBall.eight_or_ten
	dw FarDeinitBattleAnimation
	dw BattleAnimFunction_PokeBall.twelve
	dw DoNothing
	dw BattleAnimFunction_PokeBall.fourteen
	dw DoNothing

.load_ball_palette
	call GetBallAnimBGPal
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_PokeBall:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .load_ball_palette
	dw .throw_ball
	dw DoNothing
	dw .prepare_bounce
	dw .bounce
	dw DoNothing
	dw .shake
	dw .seven
	dw .eight_or_ten
	dw DoNothing
	dw .eight_or_ten
	dw FarDeinitBattleAnimation
	dw .twelve
	dw DoNothing
	dw .fourteen
	dw DoNothing

.load_ball_palette
	call GetBallAnimPal
	jmp BattleAnim_IncAnonJumptableIndex

.throw_ball
	; throw the ball; if the ball hasn't reached the enemy yet, we're done
	call BattleAnimFunction_ThrowFromPlayerToEnemy
	ret c
	; absorb the Y offset into the coordinate...
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	; ...select a new frameset, and move onto the next part of the animation
	ld a, BATTLEANIMFRAMESET_0B
	call FarReinitBattleAnimFrameset
	jmp BattleAnim_IncAnonJumptableIndex

.prepare_bounce
	; initialize the parameters for the bounce; make sure this is only done once
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_09
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	; initial height 16, angle 0
	xor a
	ld [hli], a
	ld [hl], 16
.bounce
	; bounce up based on a sine wave with the current parameters (the angle is
	; always negative, creating a negative Y offset)
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	dec [hl]
	ld a, [hl]
	; if we didn't reach -180°, do nothing
	and $1f
	ret nz
	ld [hl], a
	; otherwise, reset the angle and reduce the bounce height by 4
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	sub 4
	ld [hl], a
	ret nz
	; if the bounce height became 0, load a new frameset and go to the next part of the animation
	ld a, BATTLEANIMFRAMESET_0C
	call FarReinitBattleAnimFrameset
	jmp BattleAnim_IncAnonJumptableIndex

.shake
	ld a, BATTLEANIMFRAMESET_0D
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	dec [hl]
	ret

; Bottom of the PokeBall
.seven ; open
	call GetBallAnimPal
	ld a, BATTLEANIMFRAMESET_0A
	call FarReinitBattleAnimFrameset
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $20
.eight_or_ten ; close
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	dec [hl]
	ld a, [hl]
	and $1f
	jmp z, FarDeinitBattleAnimation
	and $f
	ret nz
	jmp BattleAnim_IncAnonJumptableIndex

.twelve
; critical shake
	ld a, BATTLEANIMFRAMESET_0C
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	ld [hl], $10
	jmp BattleAnim_IncAnonJumptableIndex

.fourteen
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done
	dec [hl]
	; a = ($10 - a) * 4
	cpl
	add $10 + 1
	add a
	add a
	ld d, 2
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

.done
	ld a, BATTLEANIMFRAMESET_09
	call FarReinitBattleAnimFrameset
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_PokeBallBlocked:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero
	call GetBallAnimPal
	jmp BattleAnim_IncAnonJumptableIndex

.one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $70
	jmp c, BattleAnimFunction_ThrowFromPlayerToEnemy

	call BattleAnim_IncAnonJumptableIndex
.two
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp $80
	jr nc, .done
	add $4
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
	dec [hl]
	ret

.done
	jmp FarDeinitBattleAnimation

; When throwing a ball, the ANIM_GFX_SMOKE uses GRAY, ANIM_GFX_SPEED for Master Ball uses YELLOW,
; and weather icons may use YELLOW/BLUE/BROWN/GRAY.
; RED is free for the ball and GREEN for the white background.

GetBallAnimPal:
	ld hl, BATTLEANIMSTRUCT_PALETTE
	add hl, bc
	ld [hl], PAL_BATTLE_OB_RED
	ret

GetBallAnimBGPal:
	ld hl, BATTLEANIMSTRUCT_PALETTE
	add hl, bc
	ld [hl], PAL_BATTLE_OB_GREEN
	ret

BattleAnimFunction_Ember:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw FarDeinitBattleAnimation
	dw .three
	dw DoNothing

.zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	swap a
	and $f
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

.one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	ret nc
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

.three
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_0F
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Drop:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, $30
	ld [hli], a
	ld [hl], $48
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $3f
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $20
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	sub [hl]
	jr z, .done
	jr c, .done
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_MoveFromUserToTargetSpinAround:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three

.zero
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $80
	jr c, .SetCoords
	call BattleAnim_IncAnonJumptableIndex
.one
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $0
.two
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $40
	jr nc, .loop_back
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $18
	farcall Cosine
	sub $18
	sra a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $18
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	add [hl]
	ld [hl], a
	ret

.loop_back
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	jr z, .finish
	sub $10
	ld d, a
	ld a, [hl]
	and $f
	or d
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	dec [hl]
	ret

.finish
	call BattleAnim_IncAnonJumptableIndex
.three
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $b0
	jmp nc, FarDeinitBattleAnimation

.SetCoords:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld e, a
	srl e
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
.loop
	dec [hl]
	dec e
	jr nz, .loop
	ret

BattleAnimFunction_Shake:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw FarDeinitBattleAnimation

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $0
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done_one
	dec [hl]
	ret

.done_one
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	swap a
	and $f
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ret

BattleAnimFunction_FireBlast:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three
	dw .four
	dw .five
	dw DoNothing
	dw .seven
	dw .eight
	dw FarDeinitBattleAnimation

.zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	cp $7
	jr z, .seven
	ld a, BATTLEANIMFRAMESET_BURNED
	jmp FarReinitBattleAnimFrameset

.seven
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	jr nc, .set_up_eight
	add $2
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

.set_up_eight
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_10
	call FarReinitBattleAnimFrameset
.eight
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ret

.one
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	ret

.four
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
.two
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	dec [hl]
	ret

.five
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
.three
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_RazorLeaf:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three
	dw BattleAnim_IncAnonJumptableIndex
	dw BattleAnim_IncAnonJumptableIndex
	dw BattleAnim_IncAnonJumptableIndex
	dw BattleAnim_IncAnonJumptableIndex
	dw .eight

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $40
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $30
	jr nc, .sine_cosine
	call BattleAnim_IncAnonJumptableIndex
	xor a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hli], a
	ld [hl], a
	ld a, BATTLEANIMFRAMESET_17
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 6, [hl]
	ret z
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld [hl], $5
	ret

.sine_cosine
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $3f
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	call BattleAnim_ScatterHorizontal
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ret

.two
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $20
	jmp z, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 6, [hl]
	jr nz, .decrease
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	jr .finish

.decrease
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	dec [hl]
.finish
	ld de, $80
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ret

.three
	ld a, BATTLEANIMFRAMESET_RAZOR_LEAF_1
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	res 5, [hl]
	jmp BattleAnim_IncAnonJumptableIndex

.eight
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $c0
	ret nc
	ld a, $8
	jmp BattleAnim_StepToTarget

BattleAnim_ScatterHorizontal:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr nz, .negative
	cp $20
	jr nc, .plus_256
	cp $18
	jr nc, .plus_384
	ld de, $200
	ret

.plus_384
	ld de, $180
	ret

.plus_256
	ld de, $100
	ret

.negative
	and $3f
	cp $20
	jr nc, .minus_256
	cp $18
	jr nc, .minus_384
	ld de, -$200
	ret

.minus_384
	ld de, -$180
	ret

.minus_256
	ld de, -$100
	ret

BattleAnimFunction_BubbleSplash:
	call BattleAnim_AnonJumptable
.anon_dw
	dw BattleAnimFunction_RockSmash.after_frameset
	dw BattleAnimFunction_RockSmash.one

BattleAnimFunction_RockSmash:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $40
	rlca
	rlca
	xor 1
	assert BATTLEANIMFRAMESET_SMALL_ROCK_STAR_HEART + 1 == BATTLEANIMFRAMESET_BIG_ROCK_STAR_HEART
	add BATTLEANIMFRAMESET_SMALL_ROCK_STAR_HEART
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld [hl], a
.after_frameset
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $40
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $30
	jmp c, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $3f
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	call BattleAnim_ScatterHorizontal
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ret

BattleAnimFunction_Bubble:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $c
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next
	dec [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

.next
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $0
	ld a, BATTLEANIMFRAMESET_22
	call FarReinitBattleAnimFrameset
.two
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $98
	jr nc, .okay
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld h, [hl]
	ld l, a
	ld de, $60
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], d
.okay
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp $20
	ret c
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	ld e, a
	ld d, $ff
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], d
	ret

BattleAnimFunction_Surf:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw DoNothing
	dw .three
	dw FarDeinitBattleAnimation

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	ldh [hLCDCPointer], a
	ld a, $58
	ldh [hLYOverrideStart], a
	ld a, $5e
	ldh [hLYOverrideEnd], a
	ret

.one
; param bit 7 set = fast wave (moves 2 pixels a frame instead of 1)
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld e, a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp e
	jr nc, .move
	call BattleAnim_IncAnonJumptableIndex
	xor a
	ldh [hLYOverrideStart], a
	ret

.move
	dec a
	call .CheckFast
	jr z, .got_y
	dec a
.got_y
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	add [hl]
	sub $10
	ret c
	ldh [hLYOverrideStart], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	inc a
	and $7
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	inc [hl]
	ret

.three
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp $70
	jr c, .move_down
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	ldh [hLYOverrideStart], a
	ldh [hLYOverrideEnd], a
	jmp FarDeinitBattleAnimation

.move_down:
	inc a
	inc a
	call .CheckFast
	jr z, .got_down_y
	inc a
	inc a
.got_down_y
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], a
	sub $10
	ret c
	ldh [hLYOverrideStart], a
	ret

.CheckFast:
; nz if param bit 7 is set (fast wave). Preserves a.
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	ret

BattleAnimFunction_Sing:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	assert BATTLEANIMFRAMESET_24 + 1 == BATTLEANIMFRAMESET_25
	assert BATTLEANIMFRAMESET_24 + 2 == BATTLEANIMFRAMESET_26
	ld a, BATTLEANIMFRAMESET_24
	add [hl] ; offset
	call FarReinitBattleAnimFrameset
.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $b8
	jmp nc, FarDeinitBattleAnimation

	ld a, $2
	call BattleAnim_StepToTarget
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	ld d, $8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_WaterGun:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw DoNothing

.zero:
	call BattleAnim_IncAnonJumptableIndex
.one:
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp $2c
	jr c, .run_down
	ld a, $2
	call BattleAnim_StepToTarget
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	ld d, $8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.run_down
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_28
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], $0
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], $2c
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	ld a, [hl]
	and $1
	ld [hl], a
.two:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $18
	jr nc, .splash
	inc [hl]
	ret

.splash
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_29
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Powder:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $38
	jmp nc, FarDeinitBattleAnimation

	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld l, [hl]
	ld h, a
	ld de, $80
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	xor $10
	ld [hl], a
	ret

BattleAnimFunction_Recover:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	add a
	add a
	add a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld [hl], $1
.one:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jmp z, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	xor $1
	ld [hl], a
	ret z
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	dec [hl]
	ret

BattleAnimFunction_ThunderWave:
	call BattleAnim_AnonJumptable
.anon_dw
	dw DoNothing
	dw .one
	dw DoNothing
	dw FarDeinitBattleAnimation

.one:
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_35
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Clamp_Encore:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .two
	dw .two
	dw .two
	dw .six

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	jr nz, .flipped
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $10
	jr .got_sine_start

.flipped
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $30
.got_sine_start
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	bit 7, a
	jr nz, .load_no_inc
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc a
	jr .reinit

.load_no_inc
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
.reinit
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $1f
	ret nz
.two:
	jmp BattleAnim_IncAnonJumptableIndex

.six:
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], $1
	ret

BattleAnimFunction_Bite:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .two
	dw .two
	dw .two
	dw .six

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	jr nz, .flipped
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $10
	jr .got_sine_start

.flipped
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $30
.got_sine_start
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	bit 7, a
	ld a, BATTLEANIMFRAMESET_3D
	jr z, .got_frameset
	dec a ; BATTLEANIMFRAMESET_3C
.got_frameset
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	inc [hl]
	ld a, [hl]
	and $1f
	ret nz
.two:
	jmp BattleAnim_IncAnonJumptableIndex

.six:
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], $1
	ret

BattleAnimFunction_SolarBeam:
; Object moves in a straight line to its center. Obj Param: its angle; add $40 to
; start from less than half as far away
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 6, [hl]
	ld a, $28
	jr z, .got_radius
	ld a, $12
.got_radius
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hli], a
	ld [hl], $0
.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .zero_radius
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld e, [hl]
	ld hl, hPushOAM
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], d
	ret

.zero_radius
	jmp FarDeinitBattleAnimation

BattleAnimFunction_Gust:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one_three
	dw .two
	dw .one_three
	dw .four

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld [hl], $0
	jr .one_three

.two:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	jr c, .move
	jmp BattleAnim_IncAnonJumptableIndex

.four:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $b8
	jmp nc, FarDeinitBattleAnimation

.move:
	call .one_three
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $1
	ret nz
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

.one_three:
	call .GetGustRadius
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	sub $8
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr z, .start_wobble
	cp $c2
	jr c, .finish_wobble
.start_wobble
	dec a
	ld [hl], a
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	inc [hl]
	ret

.finish_wobble
	xor a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hli], a
	ld [hl], a
	ret

.GetGustRadius:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld e, [hl]
	ld d, 0
	ld hl, .GustOffsets
	add hl, de
	ld d, [hl]
	ret

.GustOffsets:
	db 8, 6, 5, 4, 5, 6, 8, 12, 16

BattleAnimFunction_Absorb:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $30
	jmp c, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld e, a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	sub e
	ld [hl], a
	srl e
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
.loop
	inc [hl]
	dec e
	jr nz, .loop
	ret

BattleAnimFunction_Wrap:
	call BattleAnim_AnonJumptable
.anon_dw
	dw DoNothing
	dw .one
	dw DoNothing

.one:
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	inc a
	call FarReinitBattleAnimFrameset
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $8
	ret

BattleAnimFunction_LeechSeed:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw DoNothing

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $40
	ret

.one:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $20
	jr nc, BattleAnim_StepThrownToTarget

	ld [hl], $40
	ld a, BATTLEANIMFRAMESET_57
	call FarReinitBattleAnimFrameset
	jmp BattleAnim_IncAnonJumptableIndex

.two:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jr z, .flutter
	dec [hl]
	ret

.flutter
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_58
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Spikes_one:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $20
	jmp c, BattleAnim_IncAnonJumptableIndex
	; fallthrough

BattleAnim_StepThrownToTarget:
	dec [hl]
	ld d, $20
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_FIX_Y
	add hl, bc
	ld a, [hl]
	add $2
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld h, [hl]
	ld a, h
	and $f
	swap a
	ld l, a
	ld a, h
	and $f0
	swap a
	ld h, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and $1
	ret nz
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

BattleAnimFunction_Spikes:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw BattleAnimFunction_Spikes_one
	dw DoNothing

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $40
	ret

BattleAnimFunction_RazorWind:
	call BattleAnimFunction_MoveInCircle
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	add $f
	ld [hl], a
	ret

BattleAnimFunction_Kick:
	call BattleAnim_AnonJumptable
.anon_dw
	dw DoNothing
	dw .one
	dw .two
	dw .three
	dw .four

.one:
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	cp $30
	jr c, .move_down
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], $0
	ret

.move_down
	add $4
	ld [hl], a
	ret

.two:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $98
	ret nc
	inc [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	set 0, [hl]
	ld hl, BATTLEANIMSTRUCT_FIX_Y
	add hl, bc
	ld [hl], $90
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld [hl], $0
	ld hl, BATTLEANIMSTRUCT_DURATION
	add hl, bc
	ld [hl], $2
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

.three:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $2c
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld [hl], $0
	ld hl, BATTLEANIMSTRUCT_DURATION
	add hl, bc
	ld [hl], $80
.four:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $98
	ret nc
	inc [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_RockTomb:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw DoNothing

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, $30
	ld [hli], a
	ld [hl], $48
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $3f
	ret nz
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_PowerUp:
; "Absorbing power"-like animation (pulls particles towards user)
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, 40
	ld [hli], a
	ld [hl], 0
.one
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, a
	ld e, [hl]
	ld hl, -4.5
	add hl, de
	jmp nc, FarDeinitBattleAnimation
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, e
	ld [hld], a
	ld [hl], d
	ret

BattleAnimFunction_Egg:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one ; Egg Bomb start
	dw .two
	dw .three
	dw DoNothing
	dw FarDeinitBattleAnimation
	dw .six ; Softboiled obj 1 start
	dw .seven
	dw .eight
	dw .nine
	dw DoNothing
	dw .eleven ; Softboiled obj 2 start
	dw .twelve
	dw DoNothing

.zero:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, $28
	ld [hli], a
	ld [hl], $10
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $40
	jr nc, .egg_bomb_vertical_wave
	inc [hl]
.egg_bomb_vertical_wave
	jmp .EggVerticalWaveMotion

.six:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $4b
	jr nc, .softboiled_vertical_wave
	inc [hl]
.softboiled_vertical_wave
	jmp .EggVerticalWaveMotion

.two:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	jr nc, .egg_bomb_done
	and $f
	jr nz, .egg_bomb_step
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $10
	jmp BattleAnim_IncAnonJumptableIndex

.egg_bomb_done
	call BattleAnim_IncAnonJumptableIndex
	inc [hl]
	ret

.three:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done_waiting
	dec [hl]
	ret

.done_waiting
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	dec [hl]
.egg_bomb_step:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, hPushOAM
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ret

.seven:
	ld a, BATTLEANIMFRAMESET_4E
	call FarReinitBattleAnimFrameset
	jmp BattleAnim_IncAnonJumptableIndex

.eight:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, $2
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

.nine:
	ld a, BATTLEANIMFRAMESET_50
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], $4
	jmp BattleAnim_IncAnonJumptableIndex

.eleven:
	ld a, BATTLEANIMFRAMESET_4F
	call FarReinitBattleAnimFrameset
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $40
	ret

.twelve:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $20
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $30
	jmp c, BattleAnim_IncAnonJumptableIndex
	dec [hl]
	ret

.EggVerticalWaveMotion:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $3f
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $20
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	sub $8
	ld [hl], a
	ret nz
	xor a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hli], a
	ld [hl], a
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_MoveUp:
; Moves object up for 41 frames
; Obj Param: Movement speed
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	and a
	jr z, .move
	cp $d8
	jmp c, FarDeinitBattleAnimation

.move
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	sub d
	ld [hl], a
	ret

BattleAnimFunction_PowerGem:
	call BattleAnim_AnonJumptable
.anon_dw
	dw PowerGemFunction1
	dw PowerGemFunction2
	dw PowerGemFunction3

PowerGemFunction1:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $ff
	jr nz, .move_up
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $2
	ret

.move_up
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, hPushOAM
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ret

PowerGemFunction2:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jr z, .switch_position
	dec [hl]
	ret

.switch_position
	ld [hl], $4
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ret

PowerGemFunction3:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $c0
	ret nc
	ld a, $8
	jmp BattleAnim_StepToTarget

BattleAnimFunction_Sound:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	ldh a, [hBattleTurn]
	and a
	jr z, .got_turn
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cpl
	add $3
	ld [hl], a
.got_turn
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $8
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	assert BATTLEANIMFRAMESET_59 + 1 == BATTLEANIMFRAMESET_5A
	assert BATTLEANIMFRAMESET_59 + 2 == BATTLEANIMFRAMESET_5B
	ld a, BATTLEANIMFRAMESET_59
	add [hl]
	jmp FarReinitBattleAnimFrameset

.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jmp z, FarDeinitBattleAnimation
	dec [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, $10
	farcall Sine
	ld d, a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr z, .negative
	dec a
	ret z
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ret

.negative
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, d
	cpl
	inc a
	ld [hl], a
	ret

BattleAnimFunction_ConfuseRay:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $3f
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $80
	rlca
	ld [hl], a
	and a
	ld a, BATTLEANIMFRAMESET_5D
	jr z, .got_frameset
	ld a, BATTLEANIMFRAMESET_RAZOR_LEAF_1 ; a single sparkle, with this object's graphics
.got_frameset
	jmp FarReinitBattleAnimFrameset

.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	swap a
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $80
	ret nc
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and $3
	jr nz, .skip_vertical_movement
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
.skip_vertical_movement
	and $1
	ret nz
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_Dizzy:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $80
	rlca
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	add [hl]
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $10
	push af
	push de
	farcall Sine
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	and $3f
	jr z, .not_flipped
	and $1f
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc a
	jr .got_frameset

.not_flipped
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
.got_frameset
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Amnesia:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw DoNothing
	dw FarDeinitBattleAnimation

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add BATTLEANIMFRAMESET_AMNESIA_1
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld d, 0
	ld hl, .AmnesiaOffsets
	add hl, de
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.AmnesiaOffsets:
	db $ec, $f8, $00

BattleAnimFunction_FloatUp:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, $4
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld e, [hl]
	ld hl, $ffa0
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], e
	ret

BattleAnimFunction_Dig:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	dec [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_String:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw DoNothing

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .not_param_zero
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	set 6, [hl]
.not_param_zero
	add BATTLEANIMFRAMESET_6A
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_Paralyzed:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $0
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld a, e
	and $70
	swap a
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, e
	and $80
	jr nz, .right
	ld a, e
	and $f
	ld [hl], a
	ret

.right
	ld a, e
	and $f
	cpl
	inc a
	ld [hl], a
	ld a, BATTLEANIMFRAMESET_6E
	jmp FarReinitBattleAnimFrameset

.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .var1_zero
	dec [hl]
	ret

.var1_zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ret

BattleAnimFunction_SpiralDescent:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $28
	jr nc, .delete
	inc [hl]
	ret

.delete
	jmp FarDeinitBattleAnimation

BattleAnimFunction_PetalDance:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $3
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $30
	jr nc, .end
	inc [hl]
	inc [hl]
	ret

.end
	jmp FarDeinitBattleAnimation

BattleAnimFunction_PoisonGas:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw BattleAnimFunction_SpiralDescent

.zero:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	jr nc, .next
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $18
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	and $1
	ret nz
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

.next
	jmp BattleAnim_IncAnonJumptableIndex

DEF LAUGHING_GAS_RADIUS EQU $18
DEF LAUGHING_GAS_DEPTH  EQU 9 ; the ring is seen from the side

BattleAnimFunction_LaughingGas:
; Flies straight to the left end of a level ring around the target, then keeps circling
; it, behind the target and then in front of it
	call BattleAnim_AnonJumptable
.anon_dw
	dw .travel
	dw .circle

.travel
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], -LAUGHING_GAS_RADIUS
	; 3 pixels across every 2 frames, and 1 pixel up every frame
	call .GetStep
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hli], a
	assert BATTLEANIMSTRUCT_XCOORD + 1 == BATTLEANIMSTRUCT_YCOORD
	dec [hl]
	cp $84
	ret c
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $20 ; half a turn: the left end
	jmp BattleAnim_IncAnonJumptableIndex

.GetStep:
; Returns a = 1 and 2 in turn
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	xor 1
	ld [hl], a
	inc a
	ret

.circle
	call .GetStep
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	add [hl]
	ld [hl], a
	push af
	ld d, LAUGHING_GAS_RADIUS
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	pop af
	ld d, LAUGHING_GAS_DEPTH
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	; the upper half of the ring is behind the target
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	res B_OAM_PRIO, [hl]
	bit 7, a
	ret z
	set B_OAM_PRIO, [hl]
	ret

BattleAnimFunction_SmokeFlameWheel:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	inc [hl]
	ld a, [hl]
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $e8
	jr z, .done
	dec [hl]
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_SacredFire:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	inc [hl]
	ld a, [hl]
	and $3
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $d0
	jr z, .done
	dec [hl]
	dec [hl]
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_SteamEngulf:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	inc [hl]
	ld a, [hl]
	and $3
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $e4
	jr z, .done
	dec [hl]
	dec [hl]
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_PresentSmokescreen:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw FarDeinitBattleAnimation

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $34
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $10
.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $6c
	ret nc
	ld a, $2
	call BattleAnim_StepToTarget
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld d, [hl]
	farcall Sine
	bit 7, a
	jr nz, .negative
	cpl
	inc a
.negative
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	sub $4
	ld [hl], a
	and $1f
	cp $20
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	srl [hl]
	ret

BattleAnimFunction_Horn:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three

.zero:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ret

.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $58
	ret nc
	ld a, $2
	jmp BattleAnim_StepToTarget

.two:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $20
	jmp nc, FarDeinitBattleAnimation

.three:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld d, $8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	sra a
	cpl
	inc a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	add $8
	ld [hl], a
	ret

BattleAnimFunction_Needle:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	swap a
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

.two:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	bit 7, a
	jr z, .negative
	ld [hl], a
.negative
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	sub $4
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	jmp nc, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

BattleAnimFunction_NeedleSwarm:
; Several needles that fly from the user to the target together
; Obj Param: Upper nybble: the first frame of .Frameset_72 to play (2 or 4, two
; patterns of needles). Lower nybble: how fast they fly
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw BattleAnimFunction_Needle.one

.init
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	swap a
	and $f
	jmp BattleAnim_ForceFrame

BattleAnimFunction_PoisonSpray:
; Moves out like BattleAnimFunction_RadialMoveOut_Spore, as a drop with its tail pointing
; back to where it came from
; Obj Param: Direction, a multiple of 8 (0 = right, $10 = down)
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld a, [hl]
	and a
	jmp nz, BattleAnimFunction_RadialMoveOut_Spore
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ldh a, [hBattleTurn]
	and a
	ld a, [hl]
	jr z, .got_direction
	; everything moves the other way horizontally on the enemy's turn
	cpl
	add $20 + 1
	and $3f
.got_direction
	rrca
	rrca
	rrca
	add 2 ; frames 2 to 9 of .Frameset_PoisonDroplet
	call BattleAnim_ForceFrame
	jmp BattleAnimFunction_RadialMoveOut_Spore

BattleAnimFunction_ThiefPayday:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $28
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	sub $28
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	and [hl]
	jr nz, .var_doesnt_equal_param
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
.var_doesnt_equal_param
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $3f
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, $20
	ld [hli], a
	srl [hl]
	ret

BattleAnimFunction_AbsorbCircle:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $1
	jr nz, .dont_move_x
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
.dont_move_x
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $3
	jr nz, .dont_move_y
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	inc [hl]
.dont_move_y
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	cp $5a
	jr nc, .increase_radius
	ld a, [hl]
	and a
	jr z, .end
	dec [hl]
	ret

.increase_radius
	inc [hl]
	ret

.end
	jmp FarDeinitBattleAnimation

BattleAnimFunction_Conversion:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	cp $40
	jr nc, .shrink
	inc [hl]
	ret

.shrink
	ld a, [hl]
	dec [hl]
	and a
	ret nz
	jmp FarDeinitBattleAnimation

BattleAnimFunction_Bonemerang:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $30
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $8
	ld d, $30
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_Shiny:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw DoNothing

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], $f
	ret

BattleAnimFunction_SkyAttack:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ldh a, [hBattleTurn]
	and a
	ld a, $f0
	jr z, .got_var1
	ld a, $cc
.got_var1
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ret

.two:
	call .one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	ret nc
	ld a, $4
	jmp BattleAnim_StepToTarget

.three:
	call .one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $d0
	jr nc, .done
	ld a, $4
	jmp BattleAnim_StepToTarget

.done
	jmp FarDeinitBattleAnimation

.one:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and $7
	inc [hl]
	srl a
	ld e, a
	ld d, $0
	ld hl, .pals
	add hl, de
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	and [hl]
	ld [wOBP0], a
	ret

.pals:
	db $ff, $aa, $55, $aa

BattleAnimFunction_GrowthSwordsDance:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $18
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	dec [hl]
	dec [hl]
	ret

BattleAnimFunction_Moon:
BattleAnimFunction_StrengthSeismicToss:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $e0
	jr nz, .move_up
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $2
	ret

.move_up
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, hPushOAM
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ret

.one:
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jr z, .switch_position
	dec [hl]
	ret

.switch_position
	ld [hl], $4
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ret

.two:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	jr nc, .done
	ld a, $4
	jmp BattleAnim_StepToTarget

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_SpeedLine:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	add BATTLEANIMFRAMESET_81
	call FarReinitBattleAnimFrameset
.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	jr nz, .inverted
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	inc [hl]
	ret

.inverted
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	dec [hl]
	ret

BattleAnimFunction_Sludge:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $c
	ret

.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done
	dec [hl]
	ret

.done
	call BattleAnim_IncAnonJumptableIndex
	ld a, BATTLEANIMFRAMESET_20
	call FarReinitBattleAnimFrameset
.two:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	ret

BattleAnimFunction_MetronomeHand:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	push af
	ld d, $2
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop af
	ld d, $8
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_MetronomeSparkleSketch:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $20
	jmp nc, FarDeinitBattleAnimation

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $8
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $2
	ld [hl], a
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
	ret

BattleAnimFunction_Agility:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw FarDeinitBattleAnimation

.zero:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	ret

BattleAnimFunction_TailwindFeather:
; Carried across the screen by the wind, bobbing up and down
; Obj Param: Defines horizontal speed
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, $8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_SwayToTarget:
; Floats slowly from the user to the target, swaying up and down, and
; disappears on arrival
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $88
	jmp nc, FarDeinitBattleAnimation
	inc [hl]
	; move up 1 pixel every other frame
	rrca
	jr nc, .sway
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
.sway
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, $e
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_PressDown:
; Comes down steadily (2.5 pixels per frame) until the animation clears it, starting
; at the Y offset given by the param
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	and a
	jr nz, .fall
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.fall
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
	inc [hl]
	rrca
	ret nc
	inc [hl]
	ret

BattleAnimFunction_WindStreak:
; Rushes straight up past the user, then disappears
; Obj Param: Movement speed
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	sub d
	ld [hl], a
	cp -54
	ret nc
	jmp FarDeinitBattleAnimation

BattleAnimFunction_UserAnger:
; Stays where it was placed for the player, but at the top left of the enemy,
; since mirroring the player's position would put it behind the enemy
	ldh a, [hBattleTurn]
	and a
	ret z
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, 78 ; mirrored on the enemy's turn
	ld [hli], a
	ld [hl], 100 ; BATTLEANIMSTRUCT_YCOORD
	ret

BattleAnimFunction_SafeguardProtect:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	sra a
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ret

BattleAnimFunction_LockOnMindReader:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $28
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	add [hl]
	call FarReinitBattleAnimFrameset
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	or $8
	ld [hl], a
.one:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done
	dec [hl]
	add $8
	ld d, a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

.done
	ld [hl], $10
	call BattleAnim_IncAnonJumptableIndex
.two:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	dec [hl]
	and a
	ret nz
	jmp FarDeinitBattleAnimation

BattleAnimFunction_HealBellNotes:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, BATTLEANIMFRAMESET_24
	add [hl]
	call FarReinitBattleAnimFrameset
.one:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $38
	jr nc, .done
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $18
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld a, [hl]
	and $1
	ret nz
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_BatonPass:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	ret z
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	farcall Sine
	bit 7, a
	jr nz, .negative
	cpl
	inc a
.negative
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	and $1f
	ret nz
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	srl [hl]
	ret

BattleAnimFunction_EncoreBellyDrum:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $10
	jr nc, .done
	inc [hl]
	inc [hl]
	ld d, a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnimFunction_SwaggerMorningSun:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	ld a, e
	and $c0
	rlca
	rlca
	add [hl]
	ld [hl], a
	ld a, e
	and $3f
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_HiddenPower:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	ld d, $18
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	jr .step_circle

.one:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $18
.two:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $80
	jr nc, .done
	ld d, a
	add $8
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jr .step_circle

.done
	jmp FarDeinitBattleAnimation

.step_circle:
	jmp BattleAnim_StepCircle

BattleAnimFunction_HiddenPower_Fast:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero:
	ld d, $18
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl] ; increased rotation speed
	inc [hl]
	jr .step_circle

.one:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], $18
.two:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $80
	jr nc, .done
	ld d, a
	add $8
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jr .step_circle

.done
	jmp FarDeinitBattleAnimation

.step_circle:
	jmp BattleAnim_StepCircle

BattleAnimFunction_Curse:
	call BattleAnim_AnonJumptable
.anon_dw
	dw DoNothing
	dw .one

.one:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $30
	jmp c, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
	dec [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	inc [hl]
	inc [hl]
	ret

BattleAnimFunction_PerishSong:
	ld d, $50
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	push af
	push de
	farcall Sine
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	add [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_RapidSpin:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $d0
	jr z, .disappear
rept 4
	dec [hl]
endr
	ret

.disappear
	jmp FarDeinitBattleAnimation

BattleAnimFunction_BetaPursuit:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw FarDeinitBattleAnimation

.zero:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .move_up
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], $ec
.one:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $4
	jr z, .three
rept 4
	inc [hl]
endr
	ret

.three:
	jmp FarDeinitBattleAnimation

.move_up:
	call BattleAnim_IncAnonJumptableIndex
	call BattleAnim_IncAnonJumptableIndex
.two:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp $d8
	ret z
rept 4
	dec [hl]
endr
	ret

BattleAnimFunction_RainSandstorm:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three

.zero:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	jmp BattleAnim_IncAnonJumptableIndex

.one:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	add $4
	cp $70
	jr c, .dont_reset_y_offset_one
	xor a
.dont_reset_y_offset_one
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	inc [hl]
	inc [hl]
	ret

.two:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	add $4
	cp $70
	jr c, .dont_reset_y_offset_two
	xor a
.dont_reset_y_offset_two
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	add $8
	ld [hl], a
	ret

.three:
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	add $4
	cp $70
	jr c, .dont_reset_y_offset_three
	xor a
.dont_reset_y_offset_three
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	add $4
	ld [hl], a
	ret

BattleAnimFunction_AnimObjB0:
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld l, a
	and $f0
	ld h, a
	swap a
	or h
	ld h, a
	ld a, l
	and $f
	swap a
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ret

BattleAnimFunction_PsychUp:
	ld d, $18
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	jr BattleAnim_StepCircle

BattleAnimFunction_Cotton:
	ld d, $18
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc [hl]
	srl a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	add [hl]
	; fallthrough

BattleAnim_StepCircle:
	push af
	push de
	farcall Sine
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_AncientPower:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $20
	jr nc, .done
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	farcall Sine
	cpl
	inc a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.done
	jmp FarDeinitBattleAnimation

BattleAnim_StepToTarget:
	and $f
	ld e, a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	srl e
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
.loop
	dec [hl]
	dec e
	jr nz, .loop
	ret

BattleAnimFunction_PauseThenRush:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	swap a
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

.two
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	bit 7, a
	jr z, .skip
	ld [hl], a
.skip
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	sub 4
	ld [hl], a
.one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $e4
	jmp nc, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jr BattleAnim_StepToTarget

BattleAnimFunction_AirCutter:
	call BattleAnim_AnonJumptable

	dw .zero
	dw .one
	dw .two

.zero
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	swap a
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld [hl], a
	ret

.two
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	bit 7, a
	jr z, .skip
	ld [hl], a
.skip
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	sub 4
	ld [hl], a
.one
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $e4
	jmp nc, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_StepToTarget

BattleAnimFunction_RadialMoveOut:
	lb de, 12, 80
	jr BattleAnimFunc_DoRadialMoveOut

BattleAnimFunction_RadialMoveOut_Slow:
	lb de, 3, 80
	jr BattleAnimFunc_DoRadialMoveOut

BattleAnimFunction_RadialMoveOut_VerySlow:
	lb de, 1, 120
	jr BattleAnimFunc_DoRadialMoveOut

BattleAnimFunction_RadialMoveOut_Fast:
	lb de, 20, 160
	jr BattleAnimFunc_DoRadialMoveOut

BattleAnimFunction_RadialMoveOut_Spore:
	lb de, 3, 40
	jr BattleAnimFunc_DoRadialMoveOut

BattleAnimFunction_RadialMoveOut_Stats:
	lb de, 6, 80
	; fallthrough
BattleAnimFunc_DoRadialMoveOut:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .step

.init
	call BattleAnimFunc_RadialInit
.step
	; fallthrough
BattleAnimFunc_RadialStep:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	push bc
	push hl
	ld a, [hli]
	ld c, [hl]
	ld b, a
	ld h, d ; speed x 2
	ld l, 0
	srl h
	rr l
	add hl, bc
	ld a, h
	ld c, l
	pop hl
	ld [hli], a
	ld [hl], c
	ld d, b ; used for Sine/Cosine
	pop bc
	cp e ; final position
	jmp nc, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	push de
	ld a, e
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	ld a, e
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunc_RadialInit:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	add a
	swap a
	ld [hld], a
	xor a
	ld [hld], a
	ld [hl], a ; initial position = 0
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_RadialMoveOut_CP_BG:
; Very slow radial move-out (0.06 pixels per frame) used by the Wish backdrop.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .step

.init
	call BattleAnimFunc_RadialInit
.step
	ld e, 120 ; final position
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	push bc
	push hl
	ld a, [hli]
	ld c, [hl]
	ld b, a
	ld hl, 15 ; 0.06 * 256
	add hl, bc
	ld a, h
	ld c, l
	pop hl
	ld [hli], a
	ld [hl], c
	ld d, b ; used for Sine/Cosine
	pop bc
	cp e
	jmp nc, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	push de
	ld a, e
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	ld a, e
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_WishStar:
; A star that climbs, bobs up and down, then drifts off to the right.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw FarDeinitBattleAnimation

.zero
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cp -1
	jr nz, .not_done_climbing
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 2
	ret

.not_done_climbing
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld e, [hl]
	ld hl, -$80
	add hl, de
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], e
	ret

.one
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	and a
	jr z, .delay_done
	dec [hl]
	ret

.delay_done
	ld [hl], 4
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ret

.two
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $c0
	ret nc
	ld a, 8
	and $f
	ld e, a
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hl], a
	srl e
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
.climb
	dec [hl]
	dec e
	jr nz, .climb
	ret

BattleAnimFunction_BugSwarm:
; A bug that buzzes around the spot it spawned on in a fast figure-eight
; (as wide as the loop size, half as tall, one loop every 32 frames).
; Obj Param: bits 0-3 = loop size in pixels, bits 4-7 = starting point in the loop
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f0
	rrca
	rrca
	ld d, a
	ld a, [hl]
	and $0f
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], d
.one
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld d, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	add 2
	ld [hl], a
	push af
	push de
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	add a
	srl d
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_Aromatherapy:
; Drifts toward the user at 1.5 pixels per frame, along one slow wave, and
; disappears behind it.
; Obj Param: where on the wave it starts ($0: dips first, $20: rises first)
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	push af
	rrca
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	sbc 1 ; 2 pixels every other frame
	ld [hl], a
	cp $1c
	jr c, .done
	pop af
	srl a
	srl a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	add [hl]
	ld d, $11
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.done
	pop af
	jmp FarDeinitBattleAnimation

BattleAnimFunction_CircleThenCloseIn:
; Circles around the spot it spawned on (one loop every 64 frames). After
; anim_incobj, it spirals into the center and disappears.
; Obj Param: radius of the circle
	call BattleAnim_AnonJumptable
.anon_dw
	dw BattleAnimFunction_MoveInCircle.zero ; also moves on to the next state
	dw BattleAnimFunction_MoveInCircle.one
	dw .close_in

.close_in
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	dec [hl]
	jmp z, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	inc [hl]
	jmp BattleAnimFunction_MoveInCircle.one

BattleAnimFunction_SpellWardWand:
; Flies a lap around the spot it spawned on (one loop every 64 frames), without
; dipping far into the text box. The foe's lap is upside down, like its objects.
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	push af
	ld d, $18
	farcall Sine
	bit 7, a
	jr nz, .got_y
	cp 12
	jr c, .got_y
	ld a, 12
.got_y
	ld e, a
	ldh a, [hBattleTurn]
	and a
	ld a, e
	jr z, .set_y
	cpl
	inc a
.set_y
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop af
	ld d, $13
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_MoveWaveToTargetFromParam:
; BattleAnimFunction_MoveWaveToTarget, with a starting point in the wave.
; Obj Param: starting point (one wave is $40, so $0 and $20 are mirrored)
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw BattleAnimFunction_MoveWaveToTarget

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	jmp BattleAnimFunction_MoveWaveToTarget

BattleAnimFunction_Roost:
; Moves object in a circle where the height is 1/8 the width, while also moving downward 1 pixel per frame
; Obj Param: Defines where the object starts in the circle
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $18
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, $18
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $1e
	jmp nc, FarDeinitBattleAnimation
	inc [hl]
	inc [hl]
	ret

BattleAnimFunction_LastResort:
; A rotating circle of objects centered at a position. It expands for $40 frames and then shrinks. Once radius reaches 0, the object disappears.
; Obj Param: Defines starting point in the circle
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl] ; These speed up spinning
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl] ; the rest of these control the in and out.
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	cp $40
	jr nc, .shrink
	inc [hl]
	inc [hl] ; in and out
	inc [hl]
	ret

.shrink
	ld a, [hl]
	dec [hl]
	dec [hl] ; in and out
	dec [hl]
	and a
	ret nz
	jmp FarDeinitBattleAnimation

BattleAnimFunction_DarkPulse:
; Expands object out in a ring around position at 1 pixel at a time for 13 frames and then disappears
; Obj Param: Defines starting position in circle, and sprite rotation
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp $80
	jmp nc, FarDeinitBattleAnimation
	ld d, a
	add $2
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]

	; Dark Pulse W ends early.
	cp $20
	jr nz, .dark_pulse_w_done
	ld h, a
	add a
	cp d ; cp $40
	jmp z, FarDeinitBattleAnimation
	ld a, h

.dark_pulse_w_done
	; Set sprite rotation
	push af
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	add a
	swap a
	xor 4
	ld [hl], a
	pop af

	; Dark Pulse NW-NE should appear behind the mon.
	cp $28
	jr c, .no_priority
	push af

	; For NE, disable priority once we've reached a certain point.
	cp $38
	jr nz, .cont
	ld a, d
	cp $40
	jr nc, .pop_af_no_priority

.cont
	set 3, [hl] ; Set priority

.pop_af_no_priority
	pop af
.no_priority
	jmp BattleAnim_StepCircle

BattleAnimFunction_SpiralDescent_Fast:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, $18
	push af
	push de
	farcall Sine
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	inc [hl]
	inc [hl]
	ld a, [hl]
	and $7
	ret nz
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp $18
	jmp nc, FarDeinitBattleAnimation
	inc [hl]
	inc [hl]
	inc [hl]
	inc [hl]
	inc [hl]
	ret

BattleAnimFunction_RadialMoveIn:
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero:
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]

	; Set x/y flip dynamically.
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	add a
	swap a
	ld [hl], a

	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, 40
	ld [hli], a
	ld [hl], 0
	; fallthrough
.one:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hli]
	ld d, a
	ld e, [hl]
	ld hl, -4.5
	add hl, de
	jmp nc, FarDeinitBattleAnimation
	ld e, l
	ld d, h
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, e
	ld [hld], a
	ld [hl], d
	ret

BattleAnimFunction_NightSlash:
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]

	; Set x/y flip dynamically.
	ld hl, BATTLEANIMSTRUCT_VAR3
	add hl, bc
	add a
	swap a
	ld [hl], a
	ret

BattleAnimFunction_AriaRise:
; Floats up, swaying from side to side, and disappears off the top of the screen
; Obj Param: Where in the sway to start
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	inc [hl]
	ld d, 8
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	dec [hl]
	ld d, [hl]
	; get the current Y position, which is mirrored on the enemy's turn
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	ld e, [hl]
	ldh a, [hBattleTurn]
	and a
	ld a, e
	jr z, .got_y
	ld hl, BATTLEANIMSTRUCT_FIX_Y
	add hl, bc
	ld a, [hl]
	sub e
.got_y
	add d
	cp 8
	ret nc
	jmp FarDeinitBattleAnimation

BattleAnimFunction_AriaConverge:
; Comes in from off the screen straight to where it was placed, then disappears
; Obj Param: Direction it comes from
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 104
.one
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, a
	sub 3
	jmp c, FarDeinitBattleAnimation
	ld [hl], a
	; fallthrough
BattleAnim_SetAriaOffsets:
; Move the object to distance d in the direction of its param
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	push af
	push de
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	pop af
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

BattleAnimFunction_AriaCircle:
; Spirals in from off the screen, then keeps circling where it was placed
; Obj Param: Direction it comes from
	call BattleAnim_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 104
.one
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	ld d, a
	cp 28 + 1
	jr c, BattleAnim_SetAriaOffsets
	dec [hl]
	dec [hl]
	jr BattleAnim_SetAriaOffsets

BattleAnimFunction_AriaHold:
; Stays where it was placed for a while, then disappears
; Obj Param: Number of frames
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	dec [hl]
	ret nz
	jmp FarDeinitBattleAnimation

; Frames in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF DRUM_FRAME      EQU 4
DEF DRUM_ROOT_FRAME EQU 5
DEF DRUM_ROOT_ROWS  EQU 5
DEF DRUM_BEAT       EQU 12 ; frames between beats
DEF DRUM_ROOT_TIME  EQU 30 ; frames until a root goes back down

BattleAnimFunction_Drum:
; Stays in place, sinking a little on every beat
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc a
	cp DRUM_BEAT
	jr c, .got_next
	xor a
.got_next
	ld d, [hl]
	ld [hl], a
	ld a, d
	cp 3
	sbc a
	and 1 ; 1 for the first 3 frames of the beat
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld a, DRUM_FRAME
	; fallthrough
BattleAnim_ForceFrame:
; Show frame a of the object's frameset
	dec a ; about to be incremented
	ld hl, BATTLEANIMSTRUCT_FRAME
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_DURATION
	add hl, bc
	ld [hl], 0
	ret

BattleAnimFunction_Drumstick:
; Strikes the drum on every second beat
; Obj Param: Frame of the cycle to start on, 0 being the strike
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, a
	inc a
	cp 2 * DRUM_BEAT
	jr c, .got_next
	xor a
.got_next
	ld [hl], a
	ld a, d
	cp 3
	ld d, 8
	jr c, .got_offset
	cp 5
	ld d, 4
	jr c, .got_offset
	cp 2 * DRUM_BEAT - 2
	jr nc, .got_offset
	ld d, 0
.got_offset
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], d
	ret

BattleAnimFunction_DrumRoot:
; Bursts out of the ground where it was placed, one row of tiles every 2 frames,
; then goes back down and disappears
; Obj Param: Height in rows (1 to DRUM_ROOT_ROWS), plus $80 to flip it
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $7f
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	sub DRUM_ROOT_TIME
	jr nc, .go_down
	add DRUM_ROOT_TIME
	srl a
	inc a
	cp d
	jr c, .got_rows
	ld a, d
	jr .got_rows

.go_down
	srl a
	ld e, a
	ld a, d
	sub e
	jr z, .done
	jr nc, .got_rows
.done
	jmp FarDeinitBattleAnimation

.got_rows
	; keep the bottom on the ground
	ld d, a
	add a
	add a
	add a
	cpl
	inc a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	ld a, d
	jr z, .got_flip
	add DRUM_ROOT_ROWS
.got_flip
	add DRUM_ROOT_FRAME - 1
	jr BattleAnim_ForceFrame

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF WATER_SHURIKEN_FRAME  EQU 15
DEF WATER_SHURIKEN_FRAMES EQU 3

BattleAnimFunction_WaterShuriken:
; Spins in place, then flies to the target and disappears, still spinning
; Obj Param: Upper nybble is how many frames to wait, lower nybble is the speed
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $10
	jr c, .fly
	sub $10
	ld [hl], a
	jr .spin

.fly
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp $84
	jmp nc, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	call BattleAnim_StepToTarget
.spin
	; turn every 2 frames
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc a
	cp 2 * WATER_SHURIKEN_FRAMES
	jr c, .got_turn
	xor a
.got_turn
	ld [hl], a
	srl a
	add WATER_SHURIKEN_FRAME
	jmp BattleAnim_ForceFrame

; Frame in .Frameset_BigWhip that curves up and to the right (no frameset IDs are
; left)
DEF WIND_BLADE_FRAME EQU 4

BattleAnimFunction_WindBlade:
; A crescent that flies to the target with its curved edge first
; Obj Param: Same as BattleAnimFunction_AirCutter
	ld a, WIND_BLADE_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnimFunction_AirCutter

DEF POWER_TRICK_HOLD EQU 24 ; frames before the icons start moving
DEF POWER_TRICK_SPIN EQU 48 ; frames they circle for, at 2/64 of a turn each

BattleAnimFunction_PowerTrick:
; Holds still, then circles one and a half times to end up on the opposite side
; and stays there
; Obj Param: Position on the circle ($0 = right, $20 = left)
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp POWER_TRICK_HOLD + POWER_TRICK_SPIN
	ld hl, BATTLEANIMSTRUCT_PARAM
	jr nc, .stay
	push hl
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	pop hl
	cp POWER_TRICK_HOLD
	jr c, .stay
	add hl, bc
	inc [hl]
	inc [hl]
	jr .got_position
.stay
	add hl, bc
.got_position
	ld a, [hl]
	ld d, $18
	jmp BattleAnim_StepCircle

DEF BOIL_BUBBLE_HEIGHT EQU 48 ; how far bubbles rise before they pop
; Frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF BOIL_BUBBLES_FRAME EQU 26

BattleAnimFunction_BoilBubble:
; Rises straight up at a steady speed, swaying a little, then disappears
; Obj Param: Speed in 16ths of a pixel per frame, plus $80 for a big bubble to be
; a cluster of small ones instead
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	ld a, BOIL_BUBBLES_FRAME
	call nz, BattleAnim_ForceFrame
	; fallthrough
BattleAnim_RiseAndPop:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	add 3
	ld [hl], a
	ld d, 3
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	; de = speed in 256ths of a pixel
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	swap a
	ld d, a
	and $f0
	ld e, a
	ld a, d
	and $7
	ld d, a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	sub e
	ld [hl], a
	jr nc, .got_speed
	inc d
.got_speed
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	sub d
	ld [hl], a
	cpl
	inc a ; how far it has risen
	cp BOIL_BUBBLE_HEIGHT
	ret c
	jmp FarDeinitBattleAnimation

; First frames in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF CRYSTAL_SHARD_FRAME   EQU 18
DEF CRYSTAL_UPRIGHT_FRAME EQU 27
DEF CRYSTAL_SHARD_SPEED EQU 8
DEF CRYSTAL_UPRIGHT_DROP EQU 8 ; how far below its path a crystal sticks

BattleAnimFunction_CrystalShard:
; Hovers with a glint running along it until anim_incobj, then flies to the
; target and sticks in it, upright
; Obj Param: X coordinate where it sticks
	call BattleAnim_AnonJumptable
.anon_dw
	dw .hover
	dw .fly
	dw .stick

.hover
	ld a, CRYSTAL_SHARD_FRAME
	call .Glint
	add a
	ld d, 3
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

.fly
	ld a, CRYSTAL_SHARD_FRAME
	call .Glint
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp e
	ld a, CRYSTAL_SHARD_SPEED
	jmp c, BattleAnim_StepToTarget
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], CRYSTAL_UPRIGHT_DROP
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 0
	call BattleAnim_IncAnonJumptableIndex
.stick
	ld a, CRYSTAL_UPRIGHT_FRAME
	; fallthrough

.Glint:
; Show one of the three frames of the glint that start at frame a. The first two
; take 4 frames each, then the last one stays until 32 frames have passed.
; Returns the timer in a.
	ld e, a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	push af
	and $1f
	srl a
	srl a
	cp 2
	jr c, .got_frame
	ld a, 2
.got_frame
	add e
	call BattleAnim_ForceFrame
	pop af
	ret

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF ICE_BLOCK_FRAME  EQU 21
DEF ICE_BLOCK_STAGES EQU 4 ; stages of growth, before the whole block

BattleAnimFunction_IceBlock:
; Crystals that rise from the ground around the target
; Obj Param: $0 = grow, 12 frames for each stage; $1 = the whole block
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 0, [hl]
	ld a, ICE_BLOCK_STAGES
	jr nz, .got_stage
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp 12
	ld hl, BATTLEANIMSTRUCT_VAR2
	jr c, .same_stage
	xor a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	cp ICE_BLOCK_STAGES - 1
	jr nc, .got_stage
	inc a
	ld [hl], a
	jr .got_stage
.same_stage
	add hl, bc
	ld a, [hl]
.got_stage
	add ICE_BLOCK_FRAME
	jmp BattleAnim_ForceFrame

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF ACID_DRIP_FRAME EQU 30
DEF ACID_DRIP_STAGE EQU 10 ; frames for each length

BattleAnimFunction_AcidDrip:
; Runs down the target, getting longer, until the drop at its end falls off
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld e, ACID_DRIP_FRAME
	cp ACID_DRIP_STAGE
	jr c, .got_frame
	inc e
	cp 2 * ACID_DRIP_STAGE
	jr c, .got_frame
	inc e
	cp 3 * ACID_DRIP_STAGE
	jr c, .got_frame
	; the drop falls 2 pixels per frame from where the drip ended
	sub 3 * ACID_DRIP_STAGE
	add a
	cp 16
	jmp nc, FarDeinitBattleAnimation
	add 12
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld e, ACID_DRIP_FRAME
.got_frame
	ld a, e
	jmp BattleAnim_ForceFrame

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF CORROSION_SMOKE_FRAME EQU 33

BattleAnimFunction_CorrosionSmoke:
; A puff of smoke that grows as it rises
; Obj Param: Speed in 16ths of a pixel per frame
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	cpl
	inc a ; how far it has risen
	and %11111000
	rrca
	rrca
	rrca
	cp 2
	jr c, .got_size
	ld a, 2
.got_size
	add CORROSION_SMOKE_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnim_RiseAndPop

; Frames in .Frameset_SpellbindWand (no frameset IDs are left)
DEF ARCANE_BLOOM_BUD_FRAME  EQU 2
DEF ARCANE_BLOOM_OPEN_FRAME EQU 4
DEF ARCANE_PETAL_FRAME      EQU 9

BattleAnimFunction_ArcaneBloom:
; A flower bud, which anim_incobj opens
	call BattleAnim_AnonJumptable
.anon_dw
	dw .bud
	dw DoNothing
	dw .open
	dw DoNothing

.bud
	ld a, ARCANE_BLOOM_BUD_FRAME
	jr .set_frame

.open
	ld a, ARCANE_BLOOM_OPEN_FRAME
.set_frame
	call BattleAnim_ForceFrame
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_ArcanePetalIn:
; Obj Param: Same as BattleAnimFunction_Recover
	ld a, ARCANE_PETAL_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnimFunction_Recover

BattleAnimFunction_ArcanePetalOut:
; Obj Param: Same as BattleAnimFunction_RadialMoveOut_Slow
	ld a, ARCANE_PETAL_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnimFunction_RadialMoveOut_Slow

DEF SOUL_PIECE_RISE EQU 24 ; pixels it rises out of the user, at one every other frame
DEF SOUL_PIECE_TARGET_X EQU 132

BattleAnimFunction_SoulPiece:
; Grudge's piece of the user's soul: struggles up out of the user, then flies over
; to the target.
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp SOUL_PIECE_RISE * 2
	jr nc, .fly
	inc [hl]
	push af
	; it's pulled from side to side on the way out
	add a
	add a
	ld d, 4
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	pop af
	rra
	ret nc
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	ret

.fly
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	cp SOUL_PIECE_TARGET_X
	jmp nc, FarDeinitBattleAnimation
	inc [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ret

DEF SEANCE_RADIUS EQU 28
DEF SEANCE_DEPTH  EQU 10 ; the ring is seen from the side
DEF SEANCE_TARGET_X EQU 132

BattleAnimFunction_SeanceGhost:
; Circles the target, in front of it and then behind it, facing where it's going.
; Obj Param: Where on the ring it starts (0 = the right end, $20 = the left end)
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	push af
	call PlaceOnSeanceRing
	pop af
	assert BATTLEANIMFRAMESET_61 + 1 == BATTLEANIMFRAMESET_62 ; the same, x-flipped
	ld d, BATTLEANIMFRAMESET_61
	bit 5, a
	jr z, .got_half
	inc d
.got_half
	ld hl, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	cp d
	ret z
	ld a, d
	jmp FarReinitBattleAnimFrameset

BattleAnimFunction_SeanceFlame:
; Burns in place on a ring around the user.
; Obj Param: Where on the ring it is
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	; fallthrough

PlaceOnSeanceRing:
; Put the object at angle a of a ring around its coordinates. The upper half of the
; ring is behind the Pokemon.
	push af
	ld d, SEANCE_RADIUS
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	pop af
	push af
	ld d, SEANCE_DEPTH
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop af
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	res B_OAM_PRIO, [hl]
	bit 5, a
	ret z
	set B_OAM_PRIO, [hl]
	ret

DEF SEANCE_RISE_FROM EQU 12 ; pixels below its coordinates
DEF SEANCE_RISE_TO   EQU -14
DEF SEANCE_FLIGHT    EQU 28 ; frames

BattleAnimFunction_SeanceSummon:
; Rises in front of the user, flies over to the left end of the ring around the
; target, then joins it as BattleAnimFunction_SeanceGhost. The Y offset, unlike the Y
; coordinate, goes the same way for both sides.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .rise
	dw .fly
	dw BattleAnimFunction_SeanceGhost

.init
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], SEANCE_RISE_FROM
	jmp BattleAnim_IncAnonJumptableIndex

.rise
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	ld a, [hl]
	cp LOW(SEANCE_RISE_TO)
	ret nz
	jmp BattleAnim_IncAnonJumptableIndex

.fly
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	inc [hl]
	inc [hl]
	ld hl, BATTLEANIMSTRUCT_YCOORD
	add hl, bc
	dec [hl]
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	inc [hl]
	ld a, [hl]
	bit 0, a
	jr nz, .no_drop
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
.no_drop
	assert SEANCE_FLIGHT / 2 == -SEANCE_RISE_TO ; ends level with the ring
	cp SEANCE_FLIGHT
	ret nz
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld [hl], SEANCE_TARGET_X
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], -SEANCE_RADIUS
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld [hl], $20 ; the left end
	jmp BattleAnim_IncAnonJumptableIndex

; frames of BATTLEANIMFRAMESET_SPELLBIND_WAND
DEF MAGUS_ROBE_APPEAR_FRAME EQU 11
DEF MAGUS_ROBE_VANISH_FRAME EQU 20

BattleAnimFunction_MagusRobe:
; Fades in around the user and floats gently. anim_incobj makes it fade away.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .float
	dw .vanish
	dw .float

.init
	ld a, MAGUS_ROBE_APPEAR_FRAME
	jr .set_frame

.vanish
	ld a, MAGUS_ROBE_VANISH_FRAME
.set_frame
	call BattleAnim_ForceFrame
	call BattleAnim_IncAnonJumptableIndex
.float
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, 2
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ret

DEF EVIL_EYES_FRAME EQU 28

BattleAnimFunction_EvilEyes:
; Only picks the frames, since no frameset IDs are left
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw DoNothing

.init
	ld a, EVIL_EYES_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnim_IncAnonJumptableIndex

; Frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF BLOOD_DROP_FRAME EQU 36

BattleAnimFunction_BloodDrop:
; A drop that spurts up and falls
; Obj Param: Sideways speed in 16ths of a pixel per frame (signed)
	ld a, BLOOD_DROP_FRAME
	call BattleAnim_ForceFrame
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	cp .heights_end - .heights
	jmp nc, FarDeinitBattleAnimation
	add LOW(.heights)
	ld l, a
	adc HIGH(.heights)
	sub l
	ld h, a
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a

	; VAR2 holds the fraction of a pixel left over, in 16ths
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld d, a
	and $f
	ld [hl], a
	ld a, d
	sra a
	sra a
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ret

.heights
	db -2, -4, -6, -7, -8, -9, -9, -9, -8, -7, -6, -4
	db -2, 0, 2, 5, 8, 11, 14
.heights_end

DEF FEATHER_BURST_RADIUS EQU 30 ; pixels
DEF FEATHER_BURST_SWAY   EQU 5 ; pixels
DEF FEATHER_BURST_FLIGHT EQU $10 ; frames, a quarter of a sine wave
DEF FEATHER_BURST_FALL   EQU 40 ; frames

BattleAnimFunction_FeatherBurst:
; A feather knocked loose by a hit: it flies out, slowing down, then sways to the ground
; Obj Param: Direction it flies in ($00 = right, $10 = down, $20 = left, $30 = up)
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .fly
	dw .fall

.init
	; feathers that fly to the left are mirrored
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	sub $11
	cp $1f
	jr nc, .not_left
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	ld a, [hl]
	xor OAM_XFLIP
	ld [hl], a
.not_left
	call BattleAnim_IncAnonJumptableIndex
.fly
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	cp FEATHER_BURST_FLIGHT
	jr nc, .start_fall
	inc a
	ld d, FEATHER_BURST_RADIUS
	farcall Sine
	ld d, a ; current distance
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld e, [hl]
	push de
	ld a, e
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	pop de
	ld a, e
	farcall Cosine
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	; the sway is centered on where the flight ends
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	ld [hl], a
	ret

.start_fall
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 0
	call BattleAnim_IncAnonJumptableIndex
.fall
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	cp FEATHER_BURST_FALL
	jmp nc, FarDeinitBattleAnimation
	; drop 1 pixel every other frame
	rrca
	jr c, .sway
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	inc [hl]
.sway
	rlca
	add a
	ld d, FEATHER_BURST_SWAY
	farcall Sine
	ld hl, BATTLEANIMSTRUCT_VAR2
	add hl, bc
	add [hl]
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ret

; Frame in .Frameset_ShadowSneak (no frameset IDs are left)
DEF GLAIVE_FRAME EQU 5

DEF GLAIVE_WINDUP EQU 8 ; frames, drawing back 1 pixel on each
DEF GLAIVE_DASH   EQU 12 ; frames
DEF GLAIVE_SPEED  EQU 6 ; pixels per frame

BattleAnimFunction_Glaive:
; Glaive Rush's blade draws back, then flies at the target and stays in it
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .draw_back
	dw .dash
	dw DoNothing

.init
	ld a, GLAIVE_FRAME
	call BattleAnim_ForceFrame
	ld a, GLAIVE_WINDUP
	jr .next_phase

.draw_back
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	dec [hl]
	call .CountDown
	ret nz
	ld a, GLAIVE_DASH
	jr .next_phase

.dash
	ld a, GLAIVE_SPEED
	call BattleAnim_StepToTarget
	call .CountDown
	ret nz
	; fallthrough
.next_phase
; Start the next phase, which lasts a frames
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	jmp BattleAnim_IncAnonJumptableIndex

.CountDown:
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	dec [hl]
	ret

; frames of BATTLEANIMFRAMESET_SPELLBIND_WAND
DEF AIR_BLADE_RIGHT_FRAME EQU 34
DEF AIR_BLADE_LEFT_FRAME  EQU 37
DEF AIR_CUT_FRAME         EQU 40

DEF AIR_SLASH_START  EQU 32 ; pixels from the target
DEF AIR_SLASH_WINDUP EQU 6 ; frames, drawing back 1 pixel on each
DEF AIR_SLASH_DASH   EQU 8 ; frames
DEF AIR_SLASH_SPEED  EQU 10 ; pixels per frame

BattleAnimFunction_AirSlash:
; A tall blade of air forms beside the target, draws back, and dashes through it to
; the other side. Then the cut it made opens on the target.
; Obj Param: Where the cut opens, in pixels from the target's center (signed).
;            The blade comes from the left if it's negative, otherwise from the right.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .draw_back
	dw .dash
	dw DoNothing

.init
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	lb de, AIR_BLADE_LEFT_FRAME, AIR_SLASH_START
	jr z, .got_side
	lb de, AIR_BLADE_RIGHT_FRAME, -AIR_SLASH_START
.got_side
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], e
	ld a, d
	call BattleAnim_ForceFrame
	ld a, AIR_SLASH_WINDUP
	jr .next_phase

.draw_back
	ld d, -1
	call .Move
	ret nz
	ld a, AIR_SLASH_DASH
	jr .next_phase

.dash
	ld d, AIR_SLASH_SPEED
	call .Move
	ret nz
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld a, AIR_CUT_FRAME
	call BattleAnim_ForceFrame
	; fallthrough
.next_phase
; Start the next phase, which lasts a frames
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], a
	jmp BattleAnim_IncAnonJumptableIndex

.Move:
; Move d pixels forward. Return z if the phase is over.
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 7, [hl]
	ld a, d
	jr nz, .got_distance
	cpl
	inc a
.got_distance
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	dec [hl]
	ret

DEF GRAV_APPLE_START_SPEED  EQU 8 ; quarters of a pixel per frame
DEF GRAV_APPLE_BOUNCE_SPEED EQU 10
DEF GRAV_APPLE_BOUNCE_TIME  EQU 16 ; frames

BattleAnimFunction_GravApple:
; Falls faster and faster, bounces off what it hits, then disappears
; Obj Param: How far it falls, in pixels. It bounces to the right if this is odd,
; or to the left if it is even
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .fall
	dw .bounce

.init
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], GRAV_APPLE_START_SPEED
.fall
	call .Move
	ld d, a
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp d
	ret nc
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], -GRAV_APPLE_BOUNCE_SPEED
	jmp BattleAnim_IncAnonJumptableIndex

.bounce
	call .Move
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp GRAV_APPLE_BOUNCE_TIME - GRAV_APPLE_BOUNCE_SPEED
	jmp z, FarDeinitBattleAnimation
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	bit 0, [hl]
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	jr z, .left
	inc [hl]
	ret

.left
	dec [hl]
	ret

.Move:
; Moves by the speed in VAR1, which grows by 1. Returns a = the new Y offset.
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	sra a
	sra a
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	add [hl]
	ld [hl], a
	ret

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left): the whole
; apple, then half squished, then flat
DEF SQUISHED_APPLE_FRAME EQU 37

BattleAnimFunction_SquishedApple:
; Stays in place. anim_incobj squishes it, then lets it swell and squishes it again.
	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld a, [hl]
	cp 3
	jr c, .got_stage
	; odd stages are half squished, and even ones are flat
	and 1
	xor 1
	inc a
.got_stage
	add SQUISHED_APPLE_FRAME
	jmp BattleAnim_ForceFrame

; Frames in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF VOLT_TACKLE_FRAME EQU 40 ; the two frames of the user's mini
DEF VOLT_TRAIL_FRAME  EQU 42 ; the trail, which then fades and disappears

DEF VOLT_TACKLE_SPEED      EQU 8
DEF VOLT_TACKLE_FAST_SPEED EQU 16

BattleAnimFunction_VoltTackle:
; The user's mini runs across the screen, climbing 1 pixel every 8. anim_incobj makes
; it turn around. It goes faster from the third run on, and the fifth heads back down.
	ldh a, [hBattleTurn]
	and a
	ld a, PAL_BATTLE_OB_PLAYER
	jr z, .got_palette
	assert PAL_BATTLE_OB_ENEMY == 0
	xor a
.got_palette
	ld hl, BATTLEANIMSTRUCT_PALETTE
	add hl, bc
	ld [hl], a

	ld hl, BATTLEANIMSTRUCT_JUMPTABLE_INDEX
	add hl, bc
	ld e, [hl]

	; minis face left, so flip it when it runs right (for the enemy, that's odd runs)
	ld d, PLAYER_XFLIP
	bit 0, e
	jr z, .got_flip
	ld d, OAM_XFLIP
.got_flip
	ld hl, BATTLEANIMSTRUCT_OAMFLAGS
	add hl, bc
	ld a, [hl]
	and ~(PLAYER_XFLIP | OAM_XFLIP)
	or d
	ld [hl], a

	; run
	ld d, VOLT_TACKLE_SPEED
	ld a, e
	cp 2
	jr c, .got_speed
	ld d, VOLT_TACKLE_FAST_SPEED
.got_speed
	bit 0, e
	ld a, d
	jr z, .forward
	cpl
	inc a
.forward
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	add [hl]
	ld [hli], a

	; climb
	assert BATTLEANIMSTRUCT_YCOORD == BATTLEANIMSTRUCT_XCOORD + 1
	srl d
	srl d
	srl d
	ld a, e
	cp 4
	ld a, [hl]
	jr nc, .down
	sub d
	jr .got_y
.down
	add d
.got_y
	ld [hl], a

	; move its legs
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	rrca
	rrca
	and 1
	add VOLT_TACKLE_FRAME
	jmp BattleAnim_ForceFrame

BattleAnimFunction_VoltTrail:
; Stays in place until it fades out
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw DoNothing

.init
	ld a, VOLT_TRAIL_FRAME
	call BattleAnim_ForceFrame
	jmp BattleAnim_IncAnonJumptableIndex

BattleAnimFunction_StartAtFrame:
; Stays in place and plays the frameset from a later frame on
; Obj Param: The first frame to play
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw DoNothing

.init
	call BattleAnim_IncAnonJumptableIndex
	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleAnim_ForceFrame

; First frame in .Frameset_BigRockStarHeart (no frameset IDs are left)
DEF ICE_PEAK_FRAME    EQU 45
DEF ICE_PEAK_TARGET_X EQU 128
DEF ICE_PEAK_LIFT     EQU 12 ; pixels

BattleAnimFunction_IcePeak:
; A mountain of ice that rises from the ground. anim_incobj makes it tear loose and fly at
; the target, faster and faster, where it stays.
	call BattleAnim_AnonJumptable
.anon_dw
	dw .rise
	dw .tremble
	dw .lift
	dw .fly
	dw .tremble_broken

.rise
	; one more row of tiles every 8 frames
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	cp 4 * 8
	call nc, BattleAnim_IncAnonJumptableIndex
	; keep the bottom of the rows that show on the ground
	and $38
	ld e, a
	; a = 4 * 8 - a
	cpl
	add 4 * 8 + 1
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld [hl], a
	ld a, e
	rrca
	rrca
	rrca
	add ICE_PEAK_FRAME
	jr .set_frame

.tremble
	ld e, ICE_PEAK_FRAME + 4
	jr .do_tremble

.tremble_broken
	ld e, ICE_PEAK_FRAME + 5
.do_tremble
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	rrca
	and 1
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld [hl], a
	ld a, e
	jr .set_frame

.lift
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld [hl], 0
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	dec [hl]
	ld a, [hl]
	cp -ICE_PEAK_LIFT
	call z, BattleAnim_IncAnonJumptableIndex
	jr .broken

.fly
	; come back down to the target's height
	ld hl, BATTLEANIMSTRUCT_YOFFSET
	add hl, bc
	ld a, [hl]
	and a
	jr z, .level
	inc [hl]
.level
	; d = frame, e = speed: 1 pixel per frame, and 1 more every 4 frames
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld d, [hl]
	inc [hl]
	ld e, d
	srl e
	srl e
	inc e
	assert BATTLEANIMSTRUCT_YCOORD == BATTLEANIMSTRUCT_XCOORD + 1
	ld hl, BATTLEANIMSTRUCT_XCOORD
	add hl, bc
	ld a, [hl]
	add e
	ld [hli], a
	cp ICE_PEAK_TARGET_X
	push af
	; climb half as fast, rounding up every other frame
	ld a, d
	and 1
	add e
	srl a
	ld e, a
	ld a, [hl]
	sub e
	ld [hl], a
	pop af
	call nc, BattleAnim_IncAnonJumptableIndex
.broken
	ld a, ICE_PEAK_FRAME + 5
.set_frame
	jmp BattleAnim_ForceFrame

BattleAnimFunction_IcePeakPiece:
; A piece of the broken mountain, thrown away from it before it falls
; Obj Param: $0 = summit, $1 = left of the base, $2 = right of the base
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	inc [hl]
	cp 20
	jmp nc, FarDeinitBattleAnimation
	; d = how far it has sped up downwards: 1 pixel per frame, every 4 frames
	rrca
	rrca
	and $3f
	ld d, a

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add a
	add LOW(.Speeds)
	ld l, a
	adc HIGH(.Speeds)
	sub l
	ld h, a
	ld a, [hli]
	ld e, a
	ld a, [hl]
	add d
	ld d, a

	assert BATTLEANIMSTRUCT_YOFFSET == BATTLEANIMSTRUCT_XOFFSET + 1
	ld hl, BATTLEANIMSTRUCT_XOFFSET
	add hl, bc
	ld a, [hl]
	add e
	ld [hli], a
	ld a, [hl]
	add d
	ld [hl], a

	ld hl, BATTLEANIMSTRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add ICE_PEAK_FRAME + 6
	jmp BattleAnim_ForceFrame

.Speeds:
	; x, y
	db  0, -3
	db -1, -1
	db  1, -1

BattleAnimFunction_Barb:
; Slides out of the user, pointing away from it, then stays there
; Obj Param: Direction, in multiples of $8 ($40 is added to be drawn behind the user)
	call BattleAnim_AnonJumptable
.anon_dw
	dw .init
	dw .out
	dw DoNothing

.init
	call BattleAnimFunc_RadialInit
	ld a, BARB_FRAME
	jmp BattleAnim_ForceFrame

.out
	ld hl, BATTLEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	cp 28
	jmp nc, BattleAnim_IncAnonJumptableIndex
	lb de, 6, 80
	jmp BattleAnimFunc_RadialStep
