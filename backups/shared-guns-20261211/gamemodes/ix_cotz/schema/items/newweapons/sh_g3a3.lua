ITEM.name = "SA-58 AUS"
ITEM.description = "A selective-fire battle rifle chambered for 7.62x51mm."
ITEM.longdesc = "A assault-carbine variant of the paratrooper model FAL able to use any metric-measurement FAL magazines. Notable changes are the 21 inch barrel, Austrian foregrip and Nylon furniture. While civilians are limited to semi-automatic, military and law enforcement variants are equipped with a full-auto option."
ITEM.model = "models/cotz/gamma/world/w_fal_aus.mdl"
ITEM.class = "cw_g3a3"
ITEM.exRender = true
ITEM.weaponCategory = "primary"
ITEM.width = 6
ITEM.price = 34250
ITEM.height = 2

ITEM.bulletweight = 0.025333333
ITEM.unloadedweight = 4.38




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(12.01683, -177.70156, 0.77936),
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
						["Angles"] = Angle(6.329, -179.248, -178.796),
						["Model"] = "models/cotz/gamma/world/w_fal_aus.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(15.046, -5.601, -2.71),
						["UniqueID"] = "3501986526",
						["Bone"] = "spine 2",
						["Name"] = "fal_aus",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3031759520",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_g3a3@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1796163778",
	},
},
}
