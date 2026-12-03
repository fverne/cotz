ITEM.name = "Launcher Grenades"
ITEM.description = "High-explosive ammunition for underbarrel grenade launchers."
ITEM.quantdesc = "A pack containing %d launcher grenades."
ITEM.longdesc = "The rounds sit in separate pockets where they cannot rattle against one another. Even a small pack starts to weigh on the belt."

ITEM.model = "models/flaymi/anomaly/ammo/ammo_m209.mdl"

ITEM.price = 1800
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.23
ITEM.flatweight = 0

ITEM.ammo = "40MM"
ITEM.ammoAmount = 3
ITEM.loadSize = {1, 3}
ITEM.maxStack = 12

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
