; Power Gem is a shared move slot: Revelation Dance for Oricorio. Like Power Gem
; it is a special move with 90 power, 100% accuracy and 15 PP, but its type is
; the type of the user's style: Fire for Baile, Electric for Pom-Pom, Psychic for
; Pa'u and Ghost for Sensu. Oricorio can't learn Power Gem.

RevelationDanceUsers:
	dp ORICORIO
	dw 0

RevelationDanceFireUsers:
	dp ORICORIO, PLAIN_FORM
	dw 0

RevelationDanceElectricUsers:
	dp ORICORIO, ORICORIO_POM_POM_FORM
	dw 0

RevelationDancePsychicUsers:
	dp ORICORIO, ORICORIO_PAU_FORM
	dw 0

RevelationDanceGhostUsers:
	dp ORICORIO, ORICORIO_SENSU_FORM
	dw 0
