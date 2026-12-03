ITEM.name = "Ecologist Pathfinder Suit"
ITEM.model = "models/kek1ch/stalker_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_sunrise.mdl"
ITEM.description= "A scout suit"
ITEM.longdesc = "A light stalker suit made by craftsmen not satisfied with the STALKER suit. Care went into improving protection against anomalous hazards. A pacifist's suit, lack of body armor and careful weight management allows one to 'run like the wind' from a fight."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/svoboda_light_outfit.png")
ITEM.weight = 3
ITEM.newSkin = 47
ITEM.baseSuit = "suit_wind"
ITEM.suitVariant = "ecologist"

ITEM.price = 118800
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 9270

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.118
ITEM.fbr = 2
ITEM.sr = 0.203
ITEM.fsr = 1
ITEM.impactRes = 0.173
ITEM.flatImpactRes = 2
ITEM.ar = 0.17
ITEM.far = 2
ITEM.thermalRes = 0.162
ITEM.flatThermalRes = 2
ITEM.electricalRes = 0.174
ITEM.flatElectricalRes = 2
ITEM.chemicalRes = 0.175
ITEM.flatChemicalRes = 2

ITEM.carryinc = 4.50
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 1
ITEM.extraSlots = 2

ITEM.skincustom = ix.suitAppearance.SkinOptions(ix.suitAppearance.PATHFINDER_SKINS)
