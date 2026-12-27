; pokemon ids
; indexes for (only species):
; - PokemonNames (see data/pokemon/names.asm)
; - PokemonCries (see data/pokemon/cries.asm)
; - AlphabeticalPokedexOrder (see data/pokemon/dex_order_alpha.asm)
; - NewPokedexOrder (see data/pokemon/dex_order_new.asm)
; - ValidPokemonLevels (see data/pokemon/valid_levels.asm)
; indexes for (species + non-cosmetic variants):
; - BaseData (see data/pokemon/base_stats.asm)
; - EvosAttacksPointers (see data/pokemon/evos_attacks_pointers.asm)
; - EggSpeciesMovesPointers (see data/pokemon/egg_move_pointers.asm)
; - EvolutionMoves (see data/pokemon/evolution_moves.asm)
; - PokemonBodyData (see data/pokemon/body_data.asm)
; - PokemonPalettes (see data/pokemon/palettes.asm)
; - PokedexDataPointerTable (see data/pokemon/dex_entry_pointers.asm)
; - FootprintPointers (see data/pokemon/footprint_pointers.asm)
; indexes for (species + all variants):
; - MiniIconPointers (see data/pokemon/mini_icon_pointers.asm)
; - OverworldMonIconColors (see data/pokemon/overworld_icon_pals.asm)
; - PokemonPicPointers (see data/pokemon/pic_pointers.asm)
; - PokemonPicSizes (see data/pokemon/pic_sizes.asm)
; - AnimationPointers (see gfx/pokemon/anim_pointers.asm)
; - AnimationIdlePointers (see gfx/pokemon/extra_pointers.asm)
; - BitmasksPointers (see gfx/pokemon/bitmask_pointers.asm)
	const_def 1
	const BULBASAUR  ; 01
	const IVYSAUR    ; 02
	const VENUSAUR   ; 03
	const CHARMANDER ; 04
	const CHARMELEON ; 05
	const CHARIZARD  ; 06
	const SQUIRTLE   ; 07
	const WARTORTLE  ; 08
	const BLASTOISE  ; 09
	const CATERPIE   ; 0a
	const METAPOD    ; 0b
	const BUTTERFREE ; 0c
	const WEEDLE     ; 0d
	const KAKUNA     ; 0e
	const BEEDRILL   ; 0f
	const PIDGEY     ; 10
	const PIDGEOTTO  ; 11
	const PIDGEOT    ; 12
	const RATTATA    ; 13
	const RATICATE   ; 14
	const SPEAROW    ; 15
	const FEAROW     ; 16
	const EKANS      ; 17
	const ARBOK      ; 18
	const PIKACHU    ; 19
	const RAICHU     ; 1a
	const SANDSHREW  ; 1b
	const SANDSLASH  ; 1c
	const NIDORAN_F  ; 1d
	const NIDORINA   ; 1e
	const NIDOQUEEN  ; 1f
	const NIDORAN_M  ; 20
	const NIDORINO   ; 21
	const NIDOKING   ; 22
	const CLEFAIRY   ; 23
	const CLEFABLE   ; 24
	const VULPIX     ; 25
	const NINETALES  ; 26
	const JIGGLYPUFF ; 27
	const WIGGLYTUFF ; 28
	const ZUBAT      ; 29
	const GOLBAT     ; 2a
	const ODDISH     ; 2b
	const GLOOM      ; 2c
	const VILEPLUME  ; 2d
	const PARAS      ; 2e
	const PARASECT   ; 2f
	const VENONAT    ; 30
	const VENOMOTH   ; 31
	const DIGLETT    ; 32
	const DUGTRIO    ; 33
	const MEOWTH     ; 34
	const PERSIAN    ; 35
	const PSYDUCK    ; 36
	const GOLDUCK    ; 37
	const MANKEY     ; 38
	const PRIMEAPE   ; 39
	const GROWLITHE  ; 3a
	const ARCANINE   ; 3b
	const POLIWAG    ; 3c
	const POLIWHIRL  ; 3d
	const POLIWRATH  ; 3e
	const ABRA       ; 3f
	const KADABRA    ; 40
	const ALAKAZAM   ; 41
	const MACHOP     ; 42
	const MACHOKE    ; 43
	const MACHAMP    ; 44
	const BELLSPROUT ; 45
	const WEEPINBELL ; 46
	const VICTREEBEL ; 47
	const TENTACOOL  ; 48
	const TENTACRUEL ; 49
	const GEODUDE    ; 4a
	const GRAVELER   ; 4b
	const GOLEM      ; 4c
	const PONYTA     ; 4d
	const RAPIDASH   ; 4e
	const SLOWPOKE   ; 4f
	const SLOWBRO    ; 50
	const MAGNEMITE  ; 51
	const MAGNETON   ; 52
	const FARFETCH_D ; 53
	const DODUO      ; 54
	const DODRIO     ; 55
	const SEEL       ; 56
	const DEWGONG    ; 57
	const GRIMER     ; 58
	const MUK        ; 59
	const SHELLDER   ; 5a
	const CLOYSTER   ; 5b
	const GASTLY     ; 5c
	const HAUNTER    ; 5d
	const GENGAR     ; 5e
	const ONIX       ; 5f
	const DROWZEE    ; 60
	const HYPNO      ; 61
	const KRABBY     ; 62
	const KINGLER    ; 63
	const VOLTORB    ; 64
	const ELECTRODE  ; 65
	const EXEGGCUTE  ; 66
	const EXEGGUTOR  ; 67
	const CUBONE     ; 68
	const MAROWAK    ; 69
	const HITMONLEE  ; 6a
	const HITMONCHAN ; 6b
	const LICKITUNG  ; 6c
	const KOFFING    ; 6d
	const WEEZING    ; 6e
	const RHYHORN    ; 6f
	const RHYDON     ; 70
	const CHANSEY    ; 71
	const TANGELA    ; 72
	const KANGASKHAN ; 73
	const HORSEA     ; 74
	const SEADRA     ; 75
	const GOLDEEN    ; 76
	const SEAKING    ; 77
	const STARYU     ; 78
	const STARMIE    ; 79
	const MR__MIME   ; 7a
	const SCYTHER    ; 7b
	const JYNX       ; 7c
	const ELECTABUZZ ; 7d
	const MAGMAR     ; 7e
	const PINSIR     ; 7f
	const TAUROS     ; 80
	const MAGIKARP   ; 81
	const GYARADOS   ; 82
	const LAPRAS     ; 83
	const DITTO      ; 84
	const EEVEE      ; 85
	const VAPOREON   ; 86
	const JOLTEON    ; 87
	const FLAREON    ; 88
	const PORYGON    ; 89
	const OMANYTE    ; 8a
	const OMASTAR    ; 8b
	const KABUTO     ; 8c
	const KABUTOPS   ; 8d
	const AERODACTYL ; 8e
	const SNORLAX    ; 8f
	const ARTICUNO   ; 90
	const ZAPDOS     ; 91
	const MOLTRES    ; 92
	const DRATINI    ; 93
	const DRAGONAIR  ; 94
	const DRAGONITE  ; 95
	const MEWTWO     ; 96
	const MEW        ; 97
	const CHIKORITA  ; 98
	const BAYLEEF    ; 99
	const MEGANIUM   ; 9a
	const CYNDAQUIL  ; 9b
	const QUILAVA    ; 9c
	const TYPHLOSION ; 9d
	const TOTODILE   ; 9e
	const CROCONAW   ; 9f
	const FERALIGATR ; a0
	const SENTRET    ; a1
	const FURRET     ; a2
	const HOOTHOOT   ; a3
	const NOCTOWL    ; a4
	const LEDYBA     ; a5
	const LEDIAN     ; a6
	const SPINARAK   ; a7
	const ARIADOS    ; a8
	const CROBAT     ; a9
	const CHINCHOU   ; aa
	const LANTURN    ; ab
	const PICHU      ; ac
	const CLEFFA     ; ad
	const IGGLYBUFF  ; ae
	const TOGEPI     ; af
	const TOGETIC    ; b0
	const NATU       ; b1
	const XATU       ; b2
	const MAREEP     ; b3
	const FLAAFFY    ; b4
	const AMPHAROS   ; b5
	const BELLOSSOM  ; b6
	const MARILL     ; b7
	const AZUMARILL  ; b8
	const SUDOWOODO  ; b9
	const POLITOED   ; ba
	const HOPPIP     ; bb
	const SKIPLOOM   ; bc
	const JUMPLUFF   ; bd
	const AIPOM      ; be
	const SUNKERN    ; bf
	const SUNFLORA   ; c0
	const YANMA      ; c1
	const WOOPER     ; c2
	const QUAGSIRE   ; c3
	const ESPEON     ; c4
	const UMBREON    ; c5
	const MURKROW    ; c6
	const SLOWKING   ; c7
	const MISDREAVUS ; c8
	const UNOWN      ; c9
	const WOBBUFFET  ; ca
	const GIRAFARIG  ; cb
	const PINECO     ; cc
	const FORRETRESS ; cd
	const DUNSPARCE  ; ce
	const GLIGAR     ; cf
	const STEELIX    ; d0
	const SNUBBULL   ; d1
	const GRANBULL   ; d2
	const QWILFISH   ; d3
	const SCIZOR     ; d4
	const SHUCKLE    ; d5
	const HERACROSS  ; d6
	const SNEASEL    ; d7
	const TEDDIURSA  ; d8
	const URSARING   ; d9
	const SLUGMA     ; da
	const MAGCARGO   ; db
	const SWINUB     ; dc
	const PILOSWINE  ; dd
	const CORSOLA    ; de
	const REMORAID   ; df
	const OCTILLERY  ; e0
	const DELIBIRD   ; e1
	const MANTINE    ; e2
	const SKARMORY   ; e3
	const HOUNDOUR   ; e4
	const HOUNDOOM   ; e5
	const KINGDRA    ; e6
	const PHANPY     ; e7
	const DONPHAN    ; e8
	const PORYGON2   ; e9
	const STANTLER   ; ea
	const SMEARGLE   ; eb
	const TYROGUE    ; ec
	const HITMONTOP  ; ed
	const SMOOCHUM   ; ee
	const ELEKID     ; ef
	const MAGBY      ; f0
	const MILTANK    ; f1
	const BLISSEY    ; f2
	const RAIKOU     ; f3
	const ENTEI      ; f4
	const SUICUNE    ; f5
	const LARVITAR   ; f6
	const PUPITAR    ; f7
	const TYRANITAR  ; f8
	const LUGIA      ; f9
	const HO_OH      ; fa
	const CELEBI     ; fb
	const AZURILL    ; fc
	const WYNAUT     ; fd
	const AMBIPOM    ; fe
	const EGG        ; ff
	const_skip       ; 100 is unused
	const MISMAGIUS  ; 101
	const HONCHKROW  ; 102
	const BONSLY     ; 103
	const MIME_JR_   ; 104
	const HAPPINY    ; 105
	const MUNCHLAX   ; 106
	const MANTYKE    ; 107
	const WEAVILE    ; 108
	const MAGNEZONE  ; 109
	const LICKILICKY ; 10a
	const RHYPERIOR  ; 10b
	const TANGROWTH  ; 10c
	const ELECTIVIRE ; 10d
	const MAGMORTAR  ; 10e
	const TOGEKISS   ; 10f
	const YANMEGA    ; 110
	const LEAFEON    ; 111
	const GLACEON    ; 112
	const GLISCOR    ; 113
	const MAMOSWINE  ; 114
	const PORYGON_Z  ; 115
	const SYLVEON    ; 116
	const PERRSERKER ; 117
	const CURSOLA    ; 118
	const SIRFETCH_D ; 119
	const MR__RIME   ; 11a
	const WYRDEER    ; 11b
	const KLEAVOR    ; 11c
	const URSALUNA   ; 11d
	const SNEASLER   ; 11e
	const OVERQWIL   ; 11f
	const DUDUNSPARCE ; 120
	const FARIGIRAF  ; 121
	const CLODSIRE   ; 122
	const ANNIHILAPE ; 123
	const TORKOAL    ; 124
	const FEEBAS     ; 125
	const MILOTIC    ; 126
	const BELDUM     ; 127
	const METANG     ; 128
	const METAGROSS  ; 129
	const GIBLE      ; 12a
	const GABITE     ; 12b
	const GARCHOMP   ; 12c
	const RIOLU      ; 12d
	const LUCARIO    ; 12e
	const ABSOL      ; 12f
	const LARVESTA   ; 130
	const VOLCARONA  ; 131
	const ARCTIBAX    ; 132
	const BAXCALIBUR ; 133
	const WIMPOD     ; 134
	const GOLISOPOD  ; 135
	const APPLIN     ; 136
	const FLAPPLE    ; 137
	const APPLETUN   ; 138
	const GRUBBIN    ; 139
	const CHARJABUG  ; 13a
	const VIKAVOLT   ; 13b
	const ROWLET     ; 13c
	const DARTRIX    ; 13d
	const DECIDUEYE  ; 13e
	const GLIMMET    ; 13f
	const GLIMMORA   ; 140
	const LITTEN     ; 141
	const TORRACAT   ; 142
	const INCINEROAR ; 143
	const SPIRITOMB  ; 144
	const POPPLIO    ; 145
	const BRIONNE    ; 146
	const PRIMARINA  ; 147
	const CUTIEFLY   ; 148
	const RIBOMBEE   ; 149
	const FALINKS    ; 14a
	const MAREANIE   ; 14b
	const TOXAPEX    ; 14c
	const SNOM       ; 14d
	const FROSMOTH   ; 14e
	const GOOMY      ; 14f
	const SLIGGOO    ; 150
	const GOODRA     ; 151
	const SALANDIT   ; 152
	const SALAZZLE   ; 153
	const STARLY      ; 154
	const STARAVIA    ; 155
	const STARAPTOR   ; 156
	const SHINX       ; 157
	const LUXIO       ; 158
	const LUXRAY      ; 159
	const CROAGUNK    ; 15a
	const TOXICROAK   ; 15b
	const SNOVER      ; 15c
	const ABOMASNOW   ; 15d
	const SNORUNT     ; 15e
	const GLALIE      ; 15f
	const FROSLASS    ; 160
	const DUSKULL     ; 161
	const DUSCLOPS    ; 162
	const DUSKNOIR    ; 163
	const RALTS       ; 164
	const KIRLIA      ; 165
	const GARDEVOIR   ; 166
	const GALLADE     ; 167
	const OSHAWOTT    ; 168
	const DEWOTT      ; 169
	const SAMUROTT    ; 16a
	const ZORUA       ; 16b
	const ZOROARK     ; 16c
	const RUFFLET     ; 16d
	const BRAVIARY    ; 16e
	const BERGMITE    ; 16f
	const AVALUGG     ; 170
	const BASCULIN    ; 171
	const BASCULEGION ; 172
	const SWABLU      ; 173
	const ALTARIA     ; 174
	const SHROOMISH   ; 175
	const BRELOOM     ; 176
	const BUNEARY     ; 177
	const LOPUNNY     ; 178
	const MIMIKYU     ; 179
	const PHANTUMP    ; 17a
	const TREVENANT   ; 17b
	const SCRAGGY     ; 17c
	const SCRAFTY     ; 17d
	const JOLTIK      ; 17e
	const GALVANTULA  ; 17f
	const MINCCINO    ; 180
	const CINCCINO    ; 181
	const NOIBAT      ; 182
	const NOIVERN     ; 183
	const FLITTLE     ; 184
	const ESPATHRA    ; 185
	const DREEPY      ; 186
	const DRAKLOAK    ; 187
	const DRAGAPULT   ; 188
	const DEINO       ; 189
	const ZWEILOUS    ; 18a
	const HYDREIGON   ; 18b
	const AXEW        ; 18c
	const FRAXURE     ; 18d
	const HAXORUS     ; 18e
	const GOTHITA     ; 18f
	const GOTHORITA   ; 190
	const GOTHITELLE  ; 191
	const VENIPEDE    ; 192
	const WHIRLIPEDE  ; 193
	const SCOLIPEDE   ; 194
	const TRAPINCH    ; 195
	const VIBRAVA     ; 196
	const FLYGON      ; 197
	const MAWILE      ; 198
	const EMOLGA      ; 199
	const CHARCADET ; 19a
	const ARMAROUGE ; 19b
	const CERULEDGE ; 19c
	const DEDENNE   ; 19d
	const TORCHIC   ; 19e
	const COMBUSKEN ; 19f
	const BLAZIKEN  ; 1a0
	const MUDBRAY   ; 1a1
	const MUDSDALE  ; 1a2
	const ARON      ; 1a3
	const LAIRON    ; 1a4
	const AGGRON    ; 1a5
	const NUMEL     ; 1a6
	const CAMERUPT  ; 1a7
	const COTTONEE  ; 1a8
	const WHIMSICOTT ; 1a9
	const FENNEKIN
	const BRAIXEN
	const DELPHOX
	const FLETCHLING
	const FLETCHINDER
	const TALONFLAME
	const SCATTERBUG
	const SPEWPA
	const VIVILLON
	const FLABEBE
	const FLOETTE
	const FLORGES
	const SKIDDO
	const GOGOAT
	const PANCHAM
	const PANGORO
	const ESPURR
	const MEOWSTIC
	const SKRELP
	const DRAGALGE
	const TYRUNT
	const TYRANTRUM
	const AMAURA
	const AURORUS
	const TINKATINK
	const TINKATUFF
	const TINKATON
	const ROCKRUFF
	const LYCANROC
	const JANGMO_O
	const HAKAMO_O
	const KOMMO_O
	const PETILIL
	const LILLIGANT
	const DEWPIDER
	const ARAQUANID
	const FOMANTIS
	const LURANTIS
	const POOCHYENA
	const MIGHTYENA
	const ZANGOOSE
	const SEVIPER
	const STUFFUL
	const BEWEAR
	const SMOLIV
	const DOLLIV
	const ARBOLIVA
	const HATENNA
	const HATTREM
	const HATTERENE
	const TOXEL
	const TOXTRICITY
	const TREECKO
	const GROVYLE
	const SCEPTILE
	const MUDKIP
	const MARSHTOMP
	const SWAMPERT
	const PAWMI
	const PAWMO
	const PAWMOT
	const SPRIGATITO
	const FLORAGATO
	const MEOWSCARADA
	const GROOKEY
	const THWACKEY
	const RILLABOOM
	const FUECOCO
	const CROCALOR
	const SKELEDIRGE
	const FROAKIE
	const FROGADIER
	const GRENINJA
	const DRACONEON
	const CARVANHA
	const SHARPEDO
	const PAWNIARD
	const BISHARP
	const KINGAMBIT
	const ORICORIO
	const TURTONATOR
	const DRAMPA
	const ZIGZAGOON
	const LINOONE
	const OBSTAGOON
DEF NUM_SPECIES EQU const_value - 1 ; 188
DEF NUM_POKEMON EQU NUM_SPECIES - (2 * HIGH(NUM_SPECIES)) ; 390

DEF CANCEL EQU -1

; form values
; related to:
; - CosmeticSpeciesAndFormTable (see data/pokemon/variant_forms.asm)
; - ValidVariantRanges (see data/pokemon/valid_variants.asm)

MACRO ext_const_def
	if _NARG >= 1
		def ext_const_value = \1
	else
		def ext_const_value = 0
	endc
	if _NARG >= 2
		DEF \2 EQU ext_const_value
		redef ext_const_value += const_inc
	endc
ENDM

MACRO ext_const
	const_skip
	DEF \1 EQU ext_const_value
	redef ext_const_value += const_inc
ENDM

DEF NO_FORM EQU 0
DEF PLAIN_FORM EQU 1

DEF FIRST_COSMETIC_FORM_MON EQU const_value ; 154

; unown
	ext_const_def 1, UNOWN_A_FORM    ;     (01)
	ext_const UNOWN_B_FORM           ; 154 (02)
	ext_const UNOWN_C_FORM           ; 155 (03)
	ext_const UNOWN_D_FORM           ; 156 (04)
	ext_const UNOWN_E_FORM           ; 157 (05)
	ext_const UNOWN_F_FORM           ; 158 (06)
	ext_const UNOWN_G_FORM           ; 159 (07)
	ext_const UNOWN_H_FORM           ; 15a (08)
	ext_const UNOWN_I_FORM           ; 15b (09)
	ext_const UNOWN_J_FORM           ; 15c (0a)
	ext_const UNOWN_K_FORM           ; 15d (0b)
	ext_const UNOWN_L_FORM           ; 15e (0c)
	ext_const UNOWN_M_FORM           ; 15f (0d)
	ext_const UNOWN_N_FORM           ; 160 (0e)
	ext_const UNOWN_O_FORM           ; 161 (0f)
	ext_const UNOWN_P_FORM           ; 162 (10)
	ext_const UNOWN_Q_FORM           ; 163 (11)
	ext_const UNOWN_R_FORM           ; 164 (12)
	ext_const UNOWN_S_FORM           ; 165 (13)
	ext_const UNOWN_T_FORM           ; 166 (14)
	ext_const UNOWN_U_FORM           ; 167 (15)
	ext_const UNOWN_V_FORM           ; 168 (16)
	ext_const UNOWN_W_FORM           ; 169 (17)
	ext_const UNOWN_X_FORM           ; 16a (18)
	ext_const UNOWN_Y_FORM           ; 16b (19)
	ext_const UNOWN_Z_FORM           ; 16c (1a)
	ext_const UNOWN_EXCLAMATION_FORM ; 16d (1b)
	ext_const UNOWN_QUESTION_FORM    ; 16e (1c)
DEF NUM_UNOWN EQU ext_const_value - 1

; arbok
	ext_const_def 1, ARBOK_JOHTO_FORM ; (1)
	ext_const ARBOK_KANTO_FORM    ; 16f (2)
	ext_const ARBOK_ORANGE_FORM   ; 170 (3)
	ext_const ARBOK_KOGA_FORM     ; 171 (4)
	ext_const ARBOK_AGATHA_FORM   ; 172 (5)
	ext_const ARBOK_ARIANA_FORM   ; 173 (6)
DEF NUM_ARBOK EQU ext_const_value - 1

; pikachu (the forms with their own data are variant forms below)
	ext_const_def 4
	ext_const PIKACHU_RED_FORM    ; 176 (4)
	ext_const PIKACHU_YELLOW_FORM ; 177 (5)
	ext_const PIKACHU_SPARK_FORM  ; 178 (6)
DEF LAST_COSMETIC_PIKACHU_FORM EQU ext_const_value - 1
DEF NUM_COSMETIC_PIKACHU EQU LAST_COSMETIC_PIKACHU_FORM - PIKACHU_RED_FORM + 1

; pichu
	ext_const_def 2
	ext_const PICHU_SPIKY_EARED_FORM ; 179 (2)

; magikarp
	ext_const_def 2
	ext_const MAGIKARP_SKELLY_FORM    ; 17a (02)
	ext_const MAGIKARP_CALICO1_FORM   ; 17b (03)
	ext_const MAGIKARP_CALICO2_FORM   ; 17c (04)
	ext_const MAGIKARP_CALICO3_FORM   ; 17d (05)
	ext_const MAGIKARP_TWO_TONE_FORM  ; 17e (06)
	ext_const MAGIKARP_ORCA_FORM      ; 17f (07)
	ext_const MAGIKARP_DAPPLES_FORM   ; 180 (08)
	ext_const MAGIKARP_TIGER_FORM     ; 181 (09)
	ext_const MAGIKARP_ZEBRA_FORM     ; 182 (0a)
	ext_const MAGIKARP_STRIPE_FORM    ; 183 (0b)
	ext_const MAGIKARP_BUBBLES_FORM   ; 184 (0c)
	ext_const MAGIKARP_DIAMONDS_FORM  ; 185 (0d)
	ext_const MAGIKARP_PATCHES_FORM   ; 186 (0e)
	ext_const MAGIKARP_FOREHEAD1_FORM ; 187 (0f)
	ext_const MAGIKARP_MASK1_FORM     ; 188 (10)
	ext_const MAGIKARP_FOREHEAD2_FORM ; 189 (11)
	ext_const MAGIKARP_MASK2_FORM     ; 18a (12)
	ext_const MAGIKARP_SAUCY_FORM     ; 18b (13)
	ext_const MAGIKARP_RAINDROP_FORM  ; 18c (14)
DEF NUM_MAGIKARP EQU ext_const_value - 1 ; 14

; mimikyu
	ext_const_def 2
	ext_const MIMIKYU_BUSTED_FORM ; (2)

; lopunny (female; males use the plain form)
	ext_const_def 2
	ext_const LOPUNNY_FEMALE_FORM ; (2)

; eevee (unused, looks like the plain form; kept because removing it would shift
; the Pokédex flags of every form below in existing saves)
	ext_const_def 2
	ext_const EEVEE_FEMALE_FORM ; (2)

DEF NUM_COSMETIC_FORMS EQU const_value - FIRST_COSMETIC_FORM_MON ; 38

DEF FIRST_VARIANT_FORM_MON EQU const_value ; 18d

; gyarados
	ext_const_def NUM_MAGIKARP + 1
	ext_const GYARADOS_RED_FORM ; 18d (15)

; mewtwo
	ext_const_def 2
	ext_const MEWTWO_ARMORED_FORM ; 18e (2)

; dudunsparce
	ext_const_def 1, DUDUNSPARCE_TWO_SEGMENT_FORM ;     (1)
	ext_const DUDUNSPARCE_THREE_SEGMENT_FORM      ; 18f (2)

; alolan forms
DEF ALOLAN_FORM EQU 2
	const_skip ; 190 rattata
	const_skip ; 191 raticate
	const_skip ; 192 raichu
	const_skip ; 193 sandshrew
	const_skip ; 194 sandslash
	const_skip ; 195 vulpix
	const_skip ; 196 ninetales
	const_skip ; 197 diglett
	const_skip ; 198 dugtrio
	const_skip ; 199 meowth
	const_skip ; 19a persian
	const_skip ; 19b geodude
	const_skip ; 19c graveler
	const_skip ; 19d golem
	const_skip ; 19e grimer
	const_skip ; 19f muk
	const_skip ; 1a0 exeggutor
	const_skip ; 1a1 marowak

; galarian forms
DEF GALARIAN_FORM EQU 3
	const_skip ; 1a2 meowth
	const_skip ; 1a3 ponyta
	const_skip ; 1a4 rapidash
	const_skip ; 1a5 slowpoke
	const_skip ; 1a6 slowbro
	const_skip ; 1a7 farfetch'd
	const_skip ; 1a8 weezing
	const_skip ; 1a9 mr. mime
	const_skip ; 1aa articuno
	const_skip ; 1ab zapdos
	const_skip ; 1ac moltres
	const_skip ; 1ad slowking
	const_skip ; 1ae corsola

; hisuian forms
DEF HISUIAN_FORM EQU 4
	const_skip ; 1af growlithe
	const_skip ; 1b0 arcanine
	const_skip ; 1b1 voltorb
	const_skip ; 1b2 electrode
	const_skip ; 1b3 typhlosion
	const_skip ; 1b4 qwilfish
	const_skip ; 1b5 sneasel
	const_skip ; 1b6 sliggoo
	const_skip ; 1b7 goodra
	const_skip ; xxx samurott
	const_skip ; xxx decidueye
	const_skip ; xxx braviary
	const_skip ; xxx avalugg
	const_skip ; xxx lilligant

; paldean forms
DEF PALDEAN_FORM EQU 5
	const_skip ; 1b8 wooper
	const_skip ; 1b9 tauros

; tauros
	ext_const_def 2
	ext_const TAUROS_PALDEAN_FIRE_FORM  ; 1ba (2)
	ext_const TAUROS_PALDEAN_WATER_FORM ; 1bb (3)

; ursaluna
	ext_const_def 2
	ext_const URSALUNA_BLOODMOON_FORM ; 1bc (2)

; meowstic
	ext_const_def 2
	ext_const MEOWSTIC_FEMALE_FORM ; (2)

; lycanroc
	ext_const_def 2
	ext_const LYCANROC_MIDNIGHT_FORM ; (2)
	ext_const LYCANROC_DUSK_FORM     ; (3)

; floette
	ext_const_def 2
	ext_const FLOETTE_ETERNAL_FORM ; (2)

; toxtricity (the plain form is Amped)
	ext_const_def 2
	ext_const TOXTRICITY_LOW_KEY_FORM ; (2)

; pikachu
	ext_const_def 2
	ext_const PIKACHU_FLY_FORM       ; (2)
	ext_const PIKACHU_SURF_FORM      ; (3)
	assert ext_const_value == PIKACHU_RED_FORM
	ext_const_def LAST_COSMETIC_PIKACHU_FORM + 1
DEF FIRST_COSPLAY_PIKACHU_FORM EQU ext_const_value
	ext_const PIKACHU_ROCK_STAR_FORM ; (7)
	ext_const PIKACHU_BELLE_FORM     ; (8)
	ext_const PIKACHU_PHD_FORM       ; (9)
	ext_const PIKACHU_LIBRE_FORM     ; (a)
	ext_const PIKACHU_POP_STAR_FORM  ; (b)
DEF NUM_COSPLAY_PIKACHU EQU ext_const_value - FIRST_COSPLAY_PIKACHU_FORM

; paldean forms, continued (at the end, so existing Pokedex flags keep their places)
	const_skip ; fennekin
	const_skip ; braixen
	const_skip ; delphox

; oricorio (the plain form is the Baile Style)
	ext_const_def 2
	ext_const ORICORIO_POM_POM_FORM ; (2)
	ext_const ORICORIO_PAU_FORM     ; (3)
	ext_const ORICORIO_SENSU_FORM   ; (4)

; paldean forms, continued
	const_skip ; tentacool (Toedscool)
	const_skip ; tentacruel (Toedscruel)

DEF NUM_VARIANT_FORMS EQU const_value - FIRST_VARIANT_FORM_MON ; 2f

; these constants include EGG and a dummy entry as species
DEF NUM_UNIQUE_POKEMON EQU const_value - 1 ; 1bc
DEF NUM_EXT_POKEMON EQU NUM_UNIQUE_POKEMON - NUM_COSMETIC_FORMS ; 150

; padding for wDexMons
; NUM_POKEMON_PADDED % DEXLIST_WIDTH == 0
DEF NUM_POKEMON_PADDED EQU NUM_POKEMON
if FMOD(NUM_POKEMON, DEXLIST_WIDTH)
	REDEF NUM_POKEMON_PADDED EQU NUM_POKEMON + DEXLIST_WIDTH - FMOD(NUM_POKEMON, DEXLIST_WIDTH)
endc
