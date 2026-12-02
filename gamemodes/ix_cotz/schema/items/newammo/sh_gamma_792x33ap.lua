ITEM.name = "7.92x33mm Kurz Armor Piercing"
ITEM.description = "A box of 7.92x33mm Kurz armor piercing cartridges."
ITEM.quantdesc = "A box containing %d 7.92x33mm Kurz armor piercing cartridges."
ITEM.longdesc = "The short cartridges sit in two rows in a paper divider. A stripe on the carton identifies the armor-piercing load."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.017
ITEM.flatweight = 0.05

ITEM.ammo = "7.92x33MM -AP-"
ITEM.ammoAmount = 30
ITEM.loadSize = {1, 5, 15, 30}
ITEM.maxStack = 150
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_14_1.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
