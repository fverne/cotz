ITEM.name = "Authority Anorak"
ITEM.model = "models/kek1ch/rookie_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_anorak.mdl"
ITEM.description= "A worn anorak."
ITEM.longdesc = "A simple polyester-cotton mix anorak. Doesn't provide much protection from anything except the wind and rain."

ITEM.width = 2
ITEM.height = 2
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/novice_outfit.png")
ITEM.weight = 3.937
ITEM.newSkin = 48
ITEM.baseSuit = "suit_anorak"
ITEM.suitVariant = "authority"

ITEM.price = 7359
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 3770

ITEM.isGasmask = false 
ITEM.isHelmet = false

ITEM.br = 0.009
ITEM.fbr = 1
ITEM.sr = 0.127
ITEM.fsr = 1
ITEM.impactRes = 0.054
ITEM.flatImpactRes = 1
ITEM.ar = 0.048
ITEM.far = 1
ITEM.thermalRes = 0.046
ITEM.flatThermalRes = 1
ITEM.electricalRes = 0.049
ITEM.flatElectricalRes = 1
ITEM.chemicalRes = 0.048
ITEM.flatChemicalRes = 1
ITEM.radProt = 0.047

ITEM.carryinc = 3.150
ITEM.exteriorSlots = 1
ITEM.interiorSlots = 0
ITEM.extraSlots = 0

ITEM.hoodBodygroup = {name = "Neck", down = 0, up = 1}
ITEM.skincustom = ix.suitAppearance.SkinOptions(0, 60)
