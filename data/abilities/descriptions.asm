AbilityDescriptions:
	table_width 2
	dw NoAbilityDescription
	dw StenchDescription
	dw DrizzleDescription
	dw SpeedBoostDescription
	dw BattleArmorDescription
	dw SturdyDescription
	dw DampDescription
	dw LimberDescription
	dw SandVeilDescription
	dw StaticDescription
	dw VoltAbsorbDescription
	dw WaterAbsorbDescription
	dw ObliviousDescription
	dw CloudNineDescription
	dw CompoundEyesDescription
	dw InsomniaDescription
	dw ImmunityDescription
	dw FlashFireDescription
	dw ShieldDustDescription
	dw OwnTempoDescription
	dw SuctionCupsDescription
	dw IntimidateDescription
	dw ShadowTagDescription
	dw LevitateDescription
	dw EffectSporeDescription
	dw SynchronizeDescription
	dw ClearBodyDescription
	dw NaturalCureDescription
	dw LightningRodDescription
	dw SereneGraceDescription
	dw SwiftSwimDescription
	dw ChlorophyllDescription
	dw IlluminateDescription
	dw TraceDescription
	dw HugePowerDescription
	dw PoisonPointDescription
	dw InnerFocusDescription
	dw MagmaArmorDescription
	dw WaterVeilDescription
	dw MagnetPullDescription
	dw SoundproofDescription
	dw RainDishDescription
	dw SandStreamDescription
	dw PressureDescription
	dw ThickFatDescription
	dw EarlyBirdDescription
	dw FlameBodyDescription
	dw RunAwayDescription
	dw KeenEyeDescription
	dw HyperCutterDescription
	dw PickupDescription
	dw HustleDescription
	dw CuteCharmDescription
	dw StickyHoldDescription
	dw ShedSkinDescription
	dw GutsDescription
	dw MarvelScaleDescription
	dw LiquidOozeDescription
	dw OvergrowDescription
	dw BlazeDescription
	dw TorrentDescription
	dw SwarmDescription
	dw RockHeadDescription
	dw DroughtDescription
	dw ArenaTrapDescription
	dw VitalSpiritDescription
	dw WhiteSmokeDescription
	dw ShellArmorDescription
	dw TangledFeetDescription
	dw MotorDriveDescription
	dw RivalryDescription
	dw SteadfastDescription
	dw SnowCloakDescription
	dw GluttonyDescription
	dw AngerPointDescription
	dw UnburdenDescription
	dw DrySkinDescription
	dw DownloadDescription
	dw IronFistDescription
	dw PoisonHealDescription
	dw AdaptabilityDescription
	dw SkillLinkDescription
	dw HydrationDescription
	dw SolarPowerDescription
	dw QuickFeetDescription
	dw SniperDescription
	dw MagicGuardDescription
	dw NoGuardDescription
	dw TechnicianDescription
	dw LeafGuardDescription
	dw MoldBreakerDescription
	dw SuperLuckDescription
	dw AftermathDescription
	dw AnticipationDescription
	dw ForewarnDescription
	dw UnawareDescription
	dw TintedLensDescription
	dw FilterDescription
	dw ScrappyDescription
	dw IceBodyDescription
	dw SolidRockDescription
	dw SnowWarningDescription
	dw HoneyGatherDescription
	dw FriskDescription
	dw RecklessDescription
	dw BadDreamsDescription
	dw PickpocketDescription
	dw SheerForceDescription
	dw ContraryDescription
	dw UnnerveDescription
	dw DefiantDescription
	dw CursedBodyDescription
	dw WeakArmorDescription
	dw LightMetalDescription
	dw MultiscaleDescription
	dw HarvestDescription
	dw MoodyDescription
	dw OvercoatDescription
	dw PoisonTouchDescription
	dw RegeneratorDescription
	dw BigPecksDescription
	dw SandRushDescription
	dw WonderSkinDescription
	dw AnalyticDescription
	dw ImposterDescription
	dw InfiltratorDescription
	dw MoxieDescription
	dw JustifiedDescription
	dw RattledDescription
	dw MagicBounceDescription
	dw SapSipperDescription
	dw PranksterDescription
	dw SandForceDescription
	dw IronBarbsDescription
	dw FurCoatDescription
	dw BulletproofDescription
	dw CompetitiveDescription
	dw MegaLauncherDescription
	dw ToughClawsDescription
	dw PixilateDescription
	dw ParentalBondDescription
	dw BerserkDescription
	dw SlushRushDescription
	dw GalvanizeDescription
	dw CorrosionDescription
	dw FluffyDescription
	dw TanglingHairDescription
	dw ScreenCleanerDescription
	dw SteelySpiritDescription
	dw PerishBodyDescription
	dw GorillaTacticsDescription
	dw NeutralizingGasDescription
	dw PastelVeilDescription
	dw QuickDrawDescription
	dw WindRiderDescription
	dw CudChewDescription
	dw SharpnessDescription
	dw ArmorTailDescription
	dw MindsEyeDescription
	dw MegaSolDescription
	dw RipenDescription
	dw MercilessDescription
	dw IceScalesDescription
	dw StrongJawDescription
	dw DisguiseDescription
	dw OpportunistDescription
	dw RefrigerateDescription
	dw PsychateDescription
	dw MeteorateDescription
	dw MysticPresenceDescription
	dw ResoluteGuardDescription
	dw ThermalExchangeDescription
	dw TriageDescription
	dw BloodlustDescription
	dw GeneralistDescription
	dw FightingSpiritDescription
	dw NightstalkerDescription
	dw DragonMawDescription
	dw GaleWingsDescription
	dw WaterBubbleDescription
	dw SustainabilityDescription
	dw PunkRockDescription
	dw ProteanDescription
	dw BattleRushDescription
	dw EmergencyExitDescription
	dw HarbingerDescription
	dw RegalShieldDescription
	dw SupremeOverlordDescription
	dw MyceliumMightDescription
	dw StrongLegsDescription
	assert_table_length NUM_ABILITIES

NoAbilityDescription:
	text "Abilities are"
	next "disabled."
	done

StenchDescription:
	text "May flinch. Hurts"
	next "foe when fainting."
	done

DrizzleDescription:
	text "Summons rain when"
	next "switched in."
	done

SpeedBoostDescription:
	text "Its Speed stat is"
	next "gradually boosted."
	done

BattleArmorDescription:
ShellArmorDescription:
	text "Protects from"
	next "critical hits."
	done

SturdyDescription:
	text "Cannot be knocked"
	next "out with one hit."
	done

DampDescription:
	text "Weakens Fire. No"
	next "exploding moves."
	done

LimberDescription:
	text "Can't be paralyzed"
	next "or slowed by foes."
	done

SandVeilDescription:
	text "Boosts evasion in"
	next "a sandstorm."
	done

StaticDescription:
	text "Contact may cause"
	next "paralysis."
	done

VoltAbsorbDescription:
	text "Restores HP if hit"
	next "by Electric moves."
	done

WaterAbsorbDescription:
	text "Restores HP if hit"
	next "by Water moves."
	done

ObliviousDescription:
	text "Stops Attract and"
	next "Atk, Sp.Atk drops."
	done

CloudNineDescription:
	text "Eliminates effects"
	next "of weather."
	done

CompoundEyesDescription:
	text "Boosts the Poké-"
	next "mon's accuracy."
	done

InsomniaDescription:
VitalSpiritDescription:
	text "Prevents it from"
	next "falling asleep."
	done

ImmunityDescription:
	text "No poison. Hits"
	next "Poison types hard."
	done

PastelVeilDescription:
	text "Prevents poison,"
	next "burn and freeze."
	done

FlashFireDescription:
	text "Boosts Fire moves"
	next "if hit by one."
	done

ShieldDustDescription:
	text "Blocks additional"
	next "attack effects."
	done

OwnTempoDescription:
	text "Stops confusion,"
	next "Taunt and Encore."
	done

SuctionCupsDescription:
	text "First contact move"
	next "binds. Holds firm."
	done

IntimidateDescription:
	text "Lowers the foe's"
	next "Attack stat."
	done

ShadowTagDescription:
	text "Prevents the foe"
	next "from escaping."
	done

LevitateDescription:
	text "Gives immunity to"
	next "Ground-type moves."
	done

EffectSporeDescription:
	text "Contact may cause"
	next "Par, Psn, or Slp."
	done

SynchronizeDescription:
	text "Passes Psn, Par,"
	next "or Brn to foes."
	done

ClearBodyDescription:
WhiteSmokeDescription:
	text "Prevents foes from"
	next "lowering stats."
	done

NaturalCureDescription:
	text "Switch-outs heal"
	next "status problems."
	done

LightningRodDescription:
	text "Electric moves"
	next "boost Sp.Atk."
	done

SereneGraceDescription:
	text "Boosts the rate of"
	next "added effects."
	done

SwiftSwimDescription:
	text "Boosts its Speed"
	next "in rain."
	done

ChlorophyllDescription:
	text "Boosts its Speed"
	next "in sunshine."
	done

IlluminateDescription:
	text "Raises the rate"
	next "of wild #mon."
	done

TraceDescription:
	text "Copies the foe's"
	next "Ability."
	done

HugePowerDescription:
	text "Boosts its Attack"
	next "stat."
	done

PoisonPointDescription:
	text "Contact may poison"
	next "the foe."
	done

InnerFocusDescription:
	text "Protects it from"
	next "flinching."
	done

MagmaArmorDescription:
	text "Resists Water, Ice"
	next "and freezing."
	done

WaterVeilDescription:
	text "Stops burns, and"
	next "heals each turn."
	done

MagnetPullDescription:
	text "Ups Electric/Steel"
	next "Traps Steel foes."
	done

SoundproofDescription:
	text "Gives immunity to"
	next "sound-based moves."
	done

RainDishDescription:
	text "Gradually regains"
	next "HP in rain."
	done

SandStreamDescription:
	text "Summons sandstorm"
	next "when switched in."
	done

PressureDescription:
	text "Softens foe's hits"
	next "and drains more PP"
	done

ThickFatDescription:
	text "Ups resistance to"
	next "Fire and Ice."
	done

EarlyBirdDescription:
	text "Awakens quickly"
	next "from sleep."
	done

FlameBodyDescription:
	text "Contact may burn"
	next "the foe."
	done

RunAwayDescription:
	text "Sure getaway. Ups"
	next "Speed at half HP."
	done

KeenEyeDescription:
	text "Ups accuracy and"
	next "ignores evasion."
	done

HyperCutterDescription:
	text "Cuts may flinch."
	next "Keeps its Attack."
	done

PickupDescription:
	text "The #mon may"
	next "pick up items."
	done

HustleDescription:
	text "Boosts Attack, but"
	next "lowers accuracy."
	done

CuteCharmDescription:
	text "Touch may charm or"
	next "dazzle opp. gender"
	done

StickyHoldDescription:
	text "Keeps its item."
	next "Touch slows foes."
	done

ShedSkinDescription:
	text "May heal its own"
	next "status problems."
	done

GutsDescription:
	text "Boosts Attack on"
	next "status problems."
	done

MarvelScaleDescription:
	text "Boosts Defense on"
	next "status problems."
	done

LiquidOozeDescription:
	text "Ups Poison moves."
	next "Draining it hurts."
	done

OvergrowDescription:
	text "Boosts Grass moves"
	next "more in a pinch."
	done

BlazeDescription:
	text "Boosts Fire moves"
	next "more in a pinch."
	done

TorrentDescription:
	text "Boosts Water moves"
	next "more in a pinch."
	done

SwarmDescription:
	text "Boosts Bug moves"
	next "more in a pinch."
	done

RockHeadDescription:
	text "Protects it from"
	next "recoil damage."
	done

DroughtDescription:
	text "Summons sunlight"
	next "when switched in."
	done

ArenaTrapDescription:
	text "Prevents the foe"
	next "from fleeing."
	done

TangledFeetDescription:
	text "Confusion sharply"
	next "boosts evasion."
	done

MotorDriveDescription:
	text "Electric moves"
	next "boost Speed."
	done

RivalryDescription:
	text "Hits foes of the"
	next "same gender hard."
	done

SteadfastDescription:
	text "Flinches and weak"
	next "hits boost Speed."
	done

SnowCloakDescription:
	text "Boosts evasion in"
	next "hailstorms."
	done

GluttonyDescription:
	text "Eats Berries soon,"
	next "then slowly heals."
	done

AngerPointDescription:
	text "Boosts Attack at"
	next "half HP or on crit"
	done

UnburdenDescription:
	text "Boosts Speed when"
	next "held item is lost."
	done

DrySkinDescription:
	text "Reduces HP in sun."
	next "Water restores HP."
	done

DownloadDescription:
	text "Adjusts stats based"
	next "on foe's defenses."
	done

IronFistDescription:
	text "Boosts power of"
	next "punching moves."
	done

PoisonHealDescription:
	text "Restores HP if"
	next "it is poisoned."
	done

AdaptabilityDescription:
	text "Powers up same-"
	next "type moves."
	done

SkillLinkDescription:
	text "Increases multi-"
	next "strike move hits."
	done

HydrationDescription:
	text "Water moves heal."
	next "Rain cures status."
	done

SolarPowerDescription:
	text "Boosts Sp.Atk but"
	next "lowers HP in sun."
	done

QuickFeetDescription:
	text "Boosts Speed with"
	next "status problems."
	done

SniperDescription:
	text "Powers up critical"
	next "hits."
	done

MagicGuardDescription:
	text "Only takes damage"
	next "from attacks."
	done

NoGuardDescription:
	text "Ensures attacks by"
	next "or against it hit."
	done

TechnicianDescription:
	text "Powers up its"
	next "weaker moves."
	done

LeafGuardDescription:
	text "In sun, takes less"
	next "dmg and no status."
	done

MoldBreakerDescription:
	text "Moves disregard"
	next "the foe's ability."
	done

SuperLuckDescription:
	text "Boosts the rate"
	next "of critical hits."
	done

AftermathDescription:
	text "Damages the foe on"
	next "fainting."
	done

AnticipationDescription:
	text "Halves the first"
	next "super eff. hit."
	done

ForewarnDescription:
	text "Determines the"
	next "foe's moves."
	done

UnawareDescription:
	text "Ignores the foe's"
	next "stat changes."
	done

TintedLensDescription:
	text "Powers up not very"
	next "effective moves."
	done

FilterDescription:
SolidRockDescription:
	text "Reduces super"
	next "effective damage."
	done

ScrappyDescription:
	text "Enables moves to"
	next "hit Ghost-types."
	done

IceBodyDescription:
	text "Gradually regains"
	next "HP in hail."
	done

SnowWarningDescription:
	text "Summons hailstorm"
	next "when switched in."
	done

HoneyGatherDescription:
	text "Sticky honey slows"
	next "foes. Finds honey."
	done

FriskDescription:
	text "Hits foes holding"
	next "items harder."
	done

RecklessDescription:
	text "Powers up moves"
	next "that recoil."
	done

BadDreamsDescription:
	text "Reduces a sleeping"
	next "foe's HP."
	done

PickpocketDescription:
	text "Steals foe's item"
	next "when contacted."
	done

SheerForceDescription:
	text "Removes effects to"
	next "increase damage."
	done

ContraryDescription:
	text "Inverts the effect"
	next "of stat changes."
	done

UnnerveDescription:
	text "Foes can't eat"
	next "Berry or Leftovers"
	done

DefiantDescription:
	text "Boosts Attack when"
	next "stats are lowered."
	done

CursedBodyDescription:
	text "May disable a move"
	next "used on it."
	done

WeakArmorDescription:
	text "Physical attacks"
	next "trade Def for Spe."
	done

LightMetalDescription:
	text "Halves the Poké-"
	next "mon's weight."
	done

MultiscaleDescription:
	text "Reduces damage"
	next "when HP is full."
	done

HarvestDescription:
	text "May recreate a"
	next "Berry after use."
	done

MoodyDescription:
	text "Raises a stat and"
	next "lowers another."
	done

OvercoatDescription:
	text "Blocks weather and"
	next "softens Sp. hits."
	done

PoisonTouchDescription:
	text "May poison the foe"
	next "on contact."
	done

RegeneratorDescription:
	text "Restores HP when"
	next "withdrawn."
	done

BigPecksDescription:
	text "Resists physical"
	next "hits. Keeps Def."
	done

SandRushDescription:
	text "Boosts Speed in"
	next "a sandstorm."
	done

WonderSkinDescription:
	text "Makes status moves"
	next "miss more often."
	done

AnalyticDescription:
	text "Boosts move power"
	next "when moving last."
	done

ImposterDescription:
	text "Transforms itself"
	next "into the foe."
	done

InfiltratorDescription:
	text "Attacks bypass the"
	next "foe's barriers."
	done

MoxieDescription:
	text "Boosts Attack when"
	next "knocking out foes."
	done

JustifiedDescription:
	text "Resists Dark moves"
	next "which boost Attack"
	done

RattledDescription:
	text "Dark, Ghost or Bug"
	next "moves boost Speed."
	done

MagicBounceDescription:
	text "Reflects status-"
	next "changing moves."
	done

SapSipperDescription:
	text "Boosts Attack when"
	next "hit by Grass."
	done

PranksterDescription:
	text "Gives priority to"
	next "a status move."
	done

SandForceDescription:
	text "Ups Rock, Ground,"
	next "and Steel in sand."
	done

IronBarbsDescription:
	text "Hurts foes who"
	next "make contact."
	done

FurCoatDescription:
	text "Halves damage from"
	next "physical moves."
	done

BulletproofDescription:
	text "Protects from ball"
	next "and bomb moves."
	done

CompetitiveDescription:
	text "Boosts Sp.Atk on"
	next "stat reduction."
	done

MegaLauncherDescription:
	text "Powers up aura"
	next "and pulse moves."
	done

ToughClawsDescription:
	text "Boosts moves that"
	next "makes contact."
	done

PixilateDescription:
	text "Normal-type moves"
	next "become Fairy-type."
	done

ParentalBondDescription:
	text "Parent and child"
	next "attack together."
	done

BerserkDescription:
	text "Boosts Sp.Atk when"
	next "damaged over half."
	done

SlushRushDescription:
	text "Boosts Speed in"
	next "a hailstorm."
	done

GalvanizeDescription:
	text "Normal-type moves"
	next "become Electric."
	done

CorrosionDescription:
	text "Foes of any type"
	next "can be poisoned."
	done

FluffyDescription:
	text "Resists contact,"
	next "but weak to Fire."
	done

TanglingHairDescription:
	text "Contact may lower"
	next "the foe's Speed."
	done

GorillaTacticsDescription:
	text "Boosts Attack, but"
	next "allows one move."
	done

NeutralizingGasDescription:
	text "Suppresses all"
	next "other Abilities."
	done

QuickDrawDescription:
	text "Moves first"
	next "occasionally."
	done

WindRiderDescription:
	text "Gives immunity to"
	next "wind-based moves."
	done

SteelySpiritDescription:
	text "Boosts Steel-type"
	next "moves."
	done

PerishBodyDescription:
	text "Contact causes Pe-"
	next "rish Song status."
	done

ScreenCleanerDescription:
	text "Clears screens and"
	next "its side's hazards"
	done

CudChewDescription:
	text "Eats a Berry again"
	next "after first use."
	done

SharpnessDescription:
	text "Boosts power of"
	next "slicing moves."
	done

ArmorTailDescription:
	text "Stops foes using"
	next "priority moves."
	done

MindsEyeDescription:
	text "Bypass evasion and"
	next "Ghost immunity."
	done

MegaSolDescription:
	text "Uses moves as if"
	next "harsh sun is up."
	done
RipenDescription:
	text "Doubles the effect"
	next "of held Berries."
	done
MercilessDescription:
	text "Always lands crits"
	next "on poisoned foes."
	done
IceScalesDescription:
	text "Halves damage from"
	next "special moves."
	done
StrongJawDescription:
	text "Boosts power of"
	next "biting moves."
	done
DisguiseDescription:
	text "A decoy takes the"
	next "first hit."
	done
OpportunistDescription:
	text "Copies the foe's"
	next "stat boosts."
	done

RefrigerateDescription:
	text "Normal-type moves"
	next "become Ice-type."
	done

PsychateDescription:
	text "Normal-type moves"
	next "become Psychic."
	done

MeteorateDescription:
	text "Normal-type moves"
	next "become Rock-type."
	done

MysticPresenceDescription:
	text "Lowers the foe's"
	next "Sp. Atk stat."
	done

ResoluteGuardDescription:
	text "Raises Defense and"
	next "Sp. Def on entry."
	done

ThermalExchangeDescription:
	text "No burns. Absorbs"
	next "Fire to up Attack."
	done

TriageDescription:
	text "Gives priority to"
	next "healing moves."
	done

BloodlustDescription:
	text "Crits raise Attack"
	next "and Speed."
	done

GeneralistDescription:
	text "Non-STAB moves do"
	next "25% more damage."
	done

FightingSpiritDescription:
	text "Fighting moves do"
	next "50% more damage."
	done

NightstalkerDescription:
	text "Dark moves do"
	next "50% more damage."
	done

DragonMawDescription:
	text "Dragon moves do"
	next "50% more damage."
	done

GaleWingsDescription:
	text "Flying moves go"
	next "first at full HP."
	done

WaterBubbleDescription:
	text "Ups Water, halves"
	next "Fire. Stops burns."
	done

SustainabilityDescription:
	text "Restores some HP"
	next "every turn."
	done

PunkRockDescription:
	text "Ups sound moves"
	next "and resists them."
	done

ProteanDescription:
	text "Becomes the type"
	next "of the move used."
	done

BattleRushDescription:
	text "KOs randomly boost"
	next "Attack or Sp.Atk."
	done

EmergencyExitDescription:
	text "Switches out when"
	next "HP falls to half."
	done

HarbingerDescription:
	text "Summons Twilight"
	next "when switched in."
	done

RegalShieldDescription:
	text "A regal barrier"
	next "takes first hit."
	done

SupremeOverlordDescription:
	text "Stronger for each"
	next "fainted ally."
	done

MyceliumMightDescription:
	text "Slow status moves."
	next "Powders hit all."
	done

StrongLegsDescription:
	text "Kicking moves do"
	next "50% more damage."
	done
