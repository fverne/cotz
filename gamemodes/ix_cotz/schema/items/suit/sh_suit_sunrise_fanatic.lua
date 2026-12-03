ITEM.name = "Sunset STALKER Suit"
ITEM.model = "models/kek1ch/stalker_outfit.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_sunrise.mdl"
ITEM.description= "A STALKER suit."
ITEM.longdesc = "This DIY stalker bodysuit is a combination of twin-layered rubberised cloth with Plexiglas lining and built-in body armour. The vest stops slower, weaker pistol calibers. The suit enjoys great popularity due to its low cost and modification potential."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/stalker_outfit.png")
ITEM.weight = 6.200
ITEM.newSkin = 24
ITEM.baseSuit = "suit_sunrise"
ITEM.suitVariant = "fanatic"

ITEM.price = 52712
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 7260

ITEM.isGasmask = false
ITEM.isHelmet = false

ITEM.br = 0.082
ITEM.fbr = 1
ITEM.sr = 0.156
ITEM.fsr = 1
ITEM.impactRes = 0.113
ITEM.flatImpactRes = 1
ITEM.ar = 0.108
ITEM.far = 1
ITEM.thermalRes = 0.106
ITEM.flatThermalRes = 1
ITEM.electricalRes = 0.103
ITEM.flatElectricalRes = 1
ITEM.chemicalRes = 0.116
ITEM.flatChemicalRes = 1
ITEM.pr = 0.113
ITEM.fpr = 0
ITEM.radProt = 0.049

ITEM.carryinc = 4.910
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 1
ITEM.extraSlots = 0

ITEM.skincustom = ix.suitAppearance.SkinOptions(ix.suitAppearance.SUNRISE_SKINS)
