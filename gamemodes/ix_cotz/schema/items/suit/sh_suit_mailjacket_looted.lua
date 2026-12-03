ITEM.name = "Looted Mail Jacket"
ITEM.model = "models/kek1ch/rookie_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_anorak.mdl"
ITEM.newSkin = 38
ITEM.description= "An armoured anorak."
ITEM.longdesc = "A leather jacket with woven armour elements in common use amongst bandits and crooks. Gives some amount of protection, though is extremely inadequate in the conditions of the Zone. Fitted with reinforced armour."

ITEM.width = 2
ITEM.height = 2
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/bandit_novice_outfit.png")
ITEM.weight = 6.989
ITEM.baseSuit = "suit_mailjacket"
ITEM.suitVariant = "looted"

ITEM.price = 19283
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 5200
ITEM.meleeDamageBonus = 0.074

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.063
ITEM.fbr = 1
ITEM.sr = 0.128
ITEM.fsr = 1
ITEM.impactRes = 0.08
ITEM.flatImpactRes = 1
ITEM.ar = 0.056
ITEM.far = 1
ITEM.thermalRes = 0.053
ITEM.flatThermalRes = 1
ITEM.electricalRes = 0.055
ITEM.flatElectricalRes = 1
ITEM.chemicalRes = 0.059
ITEM.flatChemicalRes = 1

ITEM.carryinc = 4.79
ITEM.exteriorSlots = 1
ITEM.interiorSlots = 0
ITEM.extraSlots = 0

ITEM.hoodBodygroup = {name = "Neck", down = 0, up = 1}
ITEM.skincustom = ix.suitAppearance.SkinOptions(0, 60)
