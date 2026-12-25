; swarms in water

; Wimpod swarm
	def_water_wildmons ROUTE_40
	db 6 percent ; encounter rate
	wildmon 20, WIMPOD
	wildmon 20, TENTACOOL
	wildmon 22, WIMPOD
	wildmon 20, STARYU
	end_water_wildmons

; Dewpider swarm
	def_water_wildmons ROUTE_42
	db 6 percent ; encounter rate
	wildmon 20, DEWPIDER
	wildmon 20, GOLDEEN
	wildmon 22, DEWPIDER
	wildmon 20, SEAKING
	end_water_wildmons

	db -1 ; end
