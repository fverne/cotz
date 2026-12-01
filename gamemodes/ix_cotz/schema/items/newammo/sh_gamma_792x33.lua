ITEM.name = "7.92x33mm Kurz"
ITEM.description = "A box of 7.92x33mm Kurz cartridges."
ITEM.quantdesc = "A box containing %d 7.92x33mm cartridges."
ITEM.longdesc = "The tapered case of the Kurz round is short enough to look stubby beside the older 7.92mm rifle cartridge."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 600
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.017
ITEM.flatweight = 0.05

ITEM.ammo = "7.92x33MM"
ITEM.ammoAmount = 30
ITEM.loadSize = {1, 5, 15, 30}
ITEM.maxStack = 150
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_14_3.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
