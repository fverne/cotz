ITEM.name = "7.92x33mm Kurz Overpressure"
ITEM.description = "A box of 7.92x33mm Kurz overpressure cartridges."
ITEM.quantdesc = "A box containing %d 7.92x33mm Kurz overpressure cartridges."
ITEM.longdesc = "The short cartridges are packed in a shallow tray. The overpressure label is printed on the flap."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.017
ITEM.flatweight = 0.05

ITEM.ammo = "7.92x33MM -HP-"
ITEM.ammoAmount = 30
ITEM.loadSize = {1, 5, 15, 30}
ITEM.maxStack = 150
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_14_2.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
