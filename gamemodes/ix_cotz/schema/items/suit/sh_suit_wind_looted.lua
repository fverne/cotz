ITEM.name = "Looted Pathfinder Suit"
ITEM.model = "models/kek1ch/stalker_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_sunrise.mdl"
ITEM.description= "A scout suit"
ITEM.longdesc = "A light stalker suit made by craftsmen not satisfied with the STALKER suit. Care went into improving protection against anomalous hazards. A pacifist's suit, lack of body armor and careful weight management allows one to 'run like the wind' from a fight."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/svoboda_light_outfit.png")
ITEM.weight = 5.050
ITEM.newSkin = 31
ITEM.baseSuit = "suit_wind"
ITEM.suitVariant = "looted"

ITEM.price = 118800
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 9270
ITEM.meleeDamageBonus = 0.161

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.139
ITEM.fbr = 2
ITEM.sr = 0.21
ITEM.fsr = 1
ITEM.impactRes = 0.16
ITEM.flatImpactRes = 2
ITEM.ar = 0.15
ITEM.far = 2
ITEM.thermalRes = 0.143
ITEM.flatThermalRes = 2
ITEM.electricalRes = 0.147
ITEM.flatElectricalRes = 2
ITEM.chemicalRes = 0.16
ITEM.flatChemicalRes = 2

ITEM.carryinc = 4.950
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 1
ITEM.extraSlots = 2

ITEM.skincustom = ix.suitAppearance.SkinOptions(ix.suitAppearance.PATHFINDER_SKINS)
