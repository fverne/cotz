ITEM.name = "TOZ-34 Special"
ITEM.description = "A scoped break-action shotgun chambered for 12-gauge shells."
ITEM.longdesc = "A special edition double barrel shotgun, customized for the long-range hunting. Modified barrel and integrated scope increase the overall damage and effective range."
ITEM.model = "models/cotz/gamma/world/w_toz34_mark4_23.mdl"
ITEM.exRender = true
ITEM.class = "cw_toz34special"
ITEM.weaponCategory = "primary"
ITEM.price = 27500
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.045
ITEM.unloadedweight = 3.6


function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(9.16339, -224.27382, -0.43909),
	ang = Angle(0, 90, 0),
	fov = 14.160,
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
						["Model"] = "models/cotz/gamma/world/w_toz34_mark4_23.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(14.005, -5.671, -4.137),
						["UniqueID"] = "1921189317",
						["Bone"] = "spine 2",
						["Name"] = "toz34_mark4_23",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "92550483",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_toz34special@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2626512105",
	},
},
}
