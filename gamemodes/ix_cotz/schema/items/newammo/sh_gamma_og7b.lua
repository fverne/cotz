ITEM.name = "OG-7B Rocket"
ITEM.description = "A fragmentation rocket for the RPG-7."
ITEM.quantdesc = "A bundle containing %d OG-7B rockets."
ITEM.longdesc = "The slim fragmentation head continues the line of the launch tube. The long tail makes even a small bundle awkward to carry."

ITEM.model = "models/flaymi/anomaly/ammo/ammo_og_7b.mdl"

ITEM.price = 3000
ITEM.width = 3
ITEM.height = 1
ITEM.weight = 2
ITEM.flatweight = 0

ITEM.ammo = "OG-7B Rocket"
ITEM.ammoAmount = 3
ITEM.loadSize = {1, 3}
ITEM.maxStack = 6
ITEM.noBusiness = true

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
