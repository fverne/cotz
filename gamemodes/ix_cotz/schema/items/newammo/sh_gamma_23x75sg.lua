ITEM.name = "23x75mm Slug"
ITEM.description = "A box of 23x75mm slug shells."
ITEM.quantdesc = "A box containing %d 23x75mm slug shells."
ITEM.longdesc = "The thick hulls fill the cardboard slots. The label marks a single slug in each shell."

ITEM.model = "models/Items/BoxBuckshot.mdl"

ITEM.price = 1350
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.065
ITEM.flatweight = 0.07

ITEM.ammo = "23x75MM -SG-"
ITEM.ammoAmount = 20
ITEM.loadSize = {1, 5, 10, 20}
ITEM.maxStack = 100
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_22_1.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
