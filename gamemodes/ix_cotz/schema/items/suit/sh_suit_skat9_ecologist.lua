ITEM.name = "CS-9a Suit"
ITEM.model = "models/kek1ch/military_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_stingray9.mdl"
ITEM.description= "A military-grade body armor"
ITEM.longdesc = "This military armoured suit is designed for assault operations in anomalous areas. Has a built-in compensation suit, and an anomalous protection bodysuit. The armour provides excellent protection against bullet and fragmentation damage, without greatly reducing the wearer’s mobility."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/military_outfit.png")
ITEM.weight = 12.600
ITEM.newSkin = 12
ITEM.baseSuit = "suit_skat9"
ITEM.suitVariant = "ecologist"

ITEM.price = 5500000
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 20580

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.343
ITEM.fbr = 4
ITEM.sr = 0.50
ITEM.fsr = 3
ITEM.impactRes = 0.394
ITEM.flatImpactRes = 2
ITEM.ar = 0.255
ITEM.far = 2
ITEM.thermalRes = 0.262
ITEM.flatThermalRes = 2
ITEM.electricalRes = 0.25
ITEM.flatElectricalRes = 2
ITEM.chemicalRes = 0.253
ITEM.flatChemicalRes = 2

ITEM.carryinc = 15.12
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 3
ITEM.extraSlots = 1

ITEM.skincustom = ix.suitAppearance.SkinOptions(ix.suitAppearance.SKAT9_SKINS)
