; Orange Pokémon in water

	def_water_wildmons SHAMOUTI_ISLAND
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, MAREANIE
	wildmon LEVEL_FROM_BADGES + 0, TENTACOOL
	wildmon LEVEL_FROM_BADGES + 2, BASCULIN
	wildmon LEVEL_FROM_BADGES + 2, TOXAPEX
	end_water_wildmons

	def_water_wildmons BEAUTIFUL_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, WIMPOD
	wildmon LEVEL_FROM_BADGES + 0, TENTACOOL
	wildmon LEVEL_FROM_BADGES + 2, DRAGALGE
	wildmon LEVEL_FROM_BADGES + 2, GOLISOPOD
	end_water_wildmons

	def_water_wildmons WARM_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, BASCULIN
	wildmon LEVEL_FROM_BADGES + 0, SEADRA
	wildmon LEVEL_FROM_BADGES + 2, ARAQUANID
	wildmon LEVEL_FROM_BADGES + 2, SHARPEDO
	end_water_wildmons

	def_water_wildmons SHAMOUTI_COAST
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES + 2, MAREANIE
	wildmon LEVEL_FROM_BADGES + 0, BASCULIN
	wildmon LEVEL_FROM_BADGES - 2, SHARPEDO
	wildmon LEVEL_FROM_BADGES - 2, BASCULEGION
	end_water_wildmons

	def_water_wildmons ROCKY_BEACH
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, WIMPOD
	wildmon LEVEL_FROM_BADGES + 3, MAREANIE
	wildmon LEVEL_FROM_BADGES + 2, FEEBAS
	wildmon LEVEL_FROM_BADGES + 2, MILOTIC
	end_water_wildmons

	def_water_wildmons SHAMOUTI_SHRINE_RUINS
	db 6 percent ; encounter rate
	wildmon LEVEL_FROM_BADGES - 2, DEWPIDER
	wildmon LEVEL_FROM_BADGES + 3, TENTACRUEL
	wildmon LEVEL_FROM_BADGES + 2, FEEBAS
	wildmon LEVEL_FROM_BADGES + 2, MILOTIC
	end_water_wildmons

	def_water_wildmons NAVEL_ROCK_OUTSIDE
	db 6 percent ; encounter rate
	wildmon 80, TOXAPEX
	wildmon 80, LANTURN
	wildmon 80, BASCULEGION
	wildmon 80, MILOTIC
	end_water_wildmons

	db -1 ; end
