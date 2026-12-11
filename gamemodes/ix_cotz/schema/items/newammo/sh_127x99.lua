ITEM.name = "12.7x99mm"
ITEM.model = "models/lostsignalproject/items/ammo/127x55.mdl"
ITEM.ammo = "12.7x99MM" // type of the ammo
ITEM.ammoAmount =30 // amount of the ammo
ITEM.description = ""
ITEM.quantdesc =  "A box that contains %s rounds of 12.7x99mm ammo. "
ITEM.longdesc = "The cartridges are as long as a hand and packed nose-down in a wooden-sided tray. Each case is stamped 12.7x99, the .50 BMG load of Western heavy machine guns and anti-materiel rifles."
ITEM.price = 5360
ITEM.flag = "0"
ITEM.width = 2
ITEM.height = 1
ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_41_3.png")


ITEM.weight = 0.115
ITEM.flatweight = 0.1

function ITEM:GetWeight()
  return self.flatweight + (self.weight * self:GetData("quantity", self.ammoAmount))
end