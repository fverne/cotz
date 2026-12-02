ITEM.name = ".300 Winchester Magnum Overpressure"
ITEM.description = "A box of .300 Winchester Magnum overpressure cartridges."
ITEM.quantdesc = "A box containing %d .300 Winchester Magnum overpressure cartridges."
ITEM.longdesc = "The belted cases fill most of the tray. The load marking is stamped beside the calibre on the end flap."

ITEM.model = "models/Items/BoxMRounds.mdl"

ITEM.price = 2400
ITEM.width = 2
ITEM.height = 1
ITEM.weight = 0.034
ITEM.flatweight = 0.05

ITEM.ammo = ".300 Win Mag -HP-"
ITEM.ammoAmount = 20
ITEM.loadSize = {1, 5, 10, 20}
ITEM.maxStack = 100
ITEM.noBusiness = true

ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_1_2.png")

function ITEM:GetWeight()
	return self.flatweight + self.weight * self:GetData("quantity", self.ammoAmount)
end
