ITEM.name = "23x75mm Buckshot"
ITEM.description = "A box of 23x75mm buckshot."
ITEM.quantdesc = "A box containing %d 23x75mm shells."
ITEM.longdesc = "The wide hulls take up most of the box. A crimp closes the mouth of each shell over the shot."

ITEM.model = "models/Items/BoxBuckshot.mdl"

ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.065
ITEM.flatweight = 0.07

ITEM.ammo = "23x75MM"
ITEM.ammoAmount = 20
ITEM.loadSize = {1, 5, 10, 20}
ITEM.maxStack = 100
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_22_2.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
