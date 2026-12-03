ITEM.name = "Looted Skat-9 Armored Suit"
ITEM.model = "models/kek1ch/military_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_stingray9.mdl"
ITEM.description= "A military-grade body armor"
ITEM.longdesc = "This military armoured suit is designed for assault operations in anomalous areas. Has a built-in compensation suit, and an anomalous protection bodysuit. The armour provides excellent protection against bullet and fragmentation damage, without greatly reducing the wearer’s mobility."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/military_outfit.png")
ITEM.weight = 21.210
ITEM.newSkin = 5
ITEM.baseSuit = "suit_skat9"
ITEM.suitVariant = "looted"

ITEM.price = 5500000
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 20580
ITEM.meleeDamageBonus = 0.327

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.402
ITEM.fbr = 4
ITEM.sr = 0.516
ITEM.fsr = 3
ITEM.impactRes = 0.364
ITEM.flatImpactRes = 2
ITEM.ar = 0.225
ITEM.far = 2
ITEM.thermalRes = 0.231
ITEM.flatThermalRes = 2
ITEM.electricalRes = 0.212
ITEM.flatElectricalRes = 2
ITEM.chemicalRes = 0.232
ITEM.flatChemicalRes = 2

ITEM.carryinc = 16.63
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 3
ITEM.extraSlots = 1

ITEM.skincustom = ix.suitAppearance.SkinOptions(ix.suitAppearance.SKAT9_SKINS)
