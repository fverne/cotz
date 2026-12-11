ITEM.name = "12.7x99mm M2 AP"
ITEM.model = "models/lostsignalproject/items/ammo/127x55.mdl"
ITEM.ammo = "12.7x99MM -AP-" // type of the ammo
ITEM.ammoAmount = 60 // amount of the ammo
ITEM.description = ""
ITEM.quantdesc =  "A box that contains %s rounds of Armor-Piercing 12.7x99mm ammo. "
ITEM.longdesc = "The cartridges are as long as a hand and packed nose-down in a wooden-sided tray. Black-tipped bullets and a separate stamp mark the steel-cored armor-piercing load."
ITEM.price = 5360
ITEM.flag = "0"
ITEM.width = 2
ITEM.height = 1
ITEM.img = ix.util.GetMaterial("cotz/icons/ammo/ammo_long_41_1.png")


ITEM.weight = 0.115
ITEM.flatweight = 0.1

function ITEM:GetWeight()
  return self.flatweight + (self.weight * self:GetData("quantity", self.ammoAmount))
end

function ITEM:PopulateTooltip(tooltip)
  if (!self.entity) then
      ix.util.PropertyDesc(tooltip, "Armor-Piercing Ammunition", Color(64, 224, 208))
  end
end