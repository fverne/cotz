ITEM.name = ".300 Winchester Magnum Armor Piercing"
ITEM.description = "A box of .300 Winchester Magnum armor piercing cartridges."
ITEM.quantdesc = "A box containing %d .300 Winchester Magnum armor piercing cartridges."
ITEM.longdesc = "The long cartridges are held tip-up in a fitted tray. The armor-piercing label runs across the lid."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 2400
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.034
ITEM.flatweight = 0.05

ITEM.ammo = ".300 Win Mag -AP-"
ITEM.ammoAmount = 20
ITEM.loadSize = {1, 5, 10, 20}
ITEM.maxStack = 100
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_1_1.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
