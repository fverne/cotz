-- Placeholder economy values for the GAMMA TOZ-106 pilot.
ITEM.name = "20x70mm Buckshot"
ITEM.description = "A box of 20-gauge buckshot."
ITEM.quantdesc = "A box containing %d 20x70mm shells."
ITEM.longdesc = "The 20-gauge shells have narrow hulls and rolled crimps that hold the shot in place."

ITEM.model = "models/Items/BoxBuckshot.mdl"

ITEM.price = 600
ITEM.width = 1
ITEM.height = 1
ITEM.weight = 0.031
ITEM.flatweight = 0.07

ITEM.ammo = "20x70MM"
ITEM.ammoAmount = 20
ITEM.loadSize = {1, 5, 10, 20}
ITEM.maxStack = 100
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_22_2.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
