ITEM.name = "SA-58"
ITEM.description = "SA-58, chambered for 7.62x51mm."
ITEM.longdesc = "A assault-carbine variant of the paratrooper model FAL able to use any metric-measurement FAL magazines. Notable changes are the 21 inch barrel, Austrian foregrip and Nylon furniture. While civilians are limited to semi-automatic, military and law enforcement variants are equipped with a full-auto option."
ITEM.model = "models/cotz/gamma/world/w_fal_aus.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_fal_aus"
ITEM.weaponCategory = "primary"
ITEM.price = 36000
ITEM.width = 6
ITEM.height = 2

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 4.45




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(11.06437, -163.61686, 0.71759),
	ang = Angle(0, 90, 0),
	fov = 17.380,
}

ITEM.pacData = {
[1] = {
	["children"] = {
		[1] = {
			["children"] = {
				[1] = {
					["children"] = {
					},
					["self"] = {
						["Angles"] = Angle(4.247, -179.51, -179.139),
						["Model"] = "models/cotz/gamma/world/w_fal_aus.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.814, -5.626, -2.843),
						["UniqueID"] = "2426472081",
						["Bone"] = "spine 2",
						["Name"] = "fal_aus",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3886429703",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_fal_aus@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2125424573",
	},
},
}
