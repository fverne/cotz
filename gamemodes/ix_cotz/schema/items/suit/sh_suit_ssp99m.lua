ITEM.name = "SSP-99M"
ITEM.model = "models/kek1ch/ecolog_outfit_green.mdl"
ITEM.newModel = "models/cotz/sectorfour/male_ssp99.mdl"
ITEM.description= "An SSP-99M Suit."
ITEM.longdesc = "High quality modified SSP-99 Scientific Research Suit. It provides increased body protection from bullet and splinter damage. It is designed for the guards working with scientific expeditions. It provides good protection from radiation and biological anomalies. It is resistant to chemically aggressive environments and other effects dangerous to the body."

ITEM.width = 2
ITEM.height = 3
ITEM.img = ix.util.GetMaterial("cotz/cr3pis-icons/helmetless/ecolog_outfit_green.png")
ITEM.helmetImg = ix.util.GetMaterial("cotz/cr3pis-icons/helm_protective.png")
ITEM.gasmaskImg = ix.util.GetMaterial("cotz/cr3pis-icons/helm_protective.png")
ITEM.overlayPath = "vgui/overlays/hud_sci"
ITEM.weight = 3.900
ITEM.newSkin = 2

ITEM.price = 143000
ITEM.repairCost = ITEM.price/100*1 -- cost to repair from 0% durability
ITEM.fullRepairCost = 9160

ITEM.isGasmask = true
ITEM.filterType = "air_tank"
ITEM.isAirTank = true
ITEM.filterWearDivisor = 700
ITEM.isHelmet = true
ITEM.isBackpack = true

ITEM.br = 0.10
ITEM.fbr = 1
ITEM.sr = 0.20
ITEM.fsr = 0
ITEM.impactRes = 0.333
ITEM.flatImpactRes = 5
ITEM.ar = 0.70
ITEM.far = 5
ITEM.thermalRes = 0.705
ITEM.flatThermalRes = 5
ITEM.electricalRes = 0.669
ITEM.flatElectricalRes = 5
ITEM.chemicalRes = 0.726
ITEM.flatChemicalRes = 5

ITEM.pr = 0.50
ITEM.fpr = 0

ITEM.radProt = 0.99
ITEM.flatRadProt = 0.02

ITEM.carryinc = 11.70
ITEM.exteriorSlots = 2
ITEM.interiorSlots = 1
ITEM.extraSlots = 1

ITEM.bodyGroups = {
	["Head"] = 1,
	["Neck"] = 1,
}
ITEM.skincustom = ix.suitAppearance.SkinOptions(0, 14)
