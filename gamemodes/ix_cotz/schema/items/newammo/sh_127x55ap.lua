ITEM.name = "12.7x55mm Armor Piercing"
ITEM.description = "A box of 12.7x55mm armor piercing cartridges."
ITEM.quantdesc = "A box containing %d 12.7x55mm armor piercing cartridges."
ITEM.longdesc = "A heavy divider holds the broad cartridges apart. The armor-piercing load is stamped on both ends of the box."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 3520
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.069
ITEM.flatweight = 0.05

ITEM.ammo = "12.7x55mm -AP-"
ITEM.ammoAmount = 30
ITEM.loadSize = {1, 5, 15, 30}
ITEM.maxStack = 150
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_35_1.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
