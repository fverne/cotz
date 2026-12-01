ITEM.name = "Gauss Battery"
ITEM.description = "A pack of batteries for the Gauss rifle."
ITEM.quantdesc = "A pack containing %d Gauss batteries."
ITEM.longdesc = "Recessed contacts at the end of each battery mate with the rifle. The carrier keeps the contacts covered in a pack."

ITEM.model = "models/flaymi/anomaly/ammo/ammo_gauss.mdl"

ITEM.price = 2400
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.085
ITEM.flatweight = 0.08

ITEM.ammo = "Gauss Battery"
ITEM.ammoAmount = 10
ITEM.loadSize = {1, 5, 10}
ITEM.maxStack = 50
ITEM.noBusiness = true

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
