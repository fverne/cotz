ITEM.name = "Makarov"
ITEM.description= "A Russian steel-framed police pistol that fires 9x18 rounds."
ITEM.longdesc = "The Makarov is the replacement for the Tokarev pistol.\nIt's a cheap, compact and reliable choice, but it's not very comfortable and has a smaller magazine than other handguns of same weight category."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_pm_w.mdl"
ITEM.class = "cw_cotz_anomaly_makarov"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "secondary"
ITEM.price = 900
ITEM.width = 2
ITEM.height = 1
ITEM.canAttach = false

ITEM.bulletweight = 0.010666667
ITEM.unloadedweight = 0.73




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.3, -205, 2.9),
	ang = Angle(0, 90, 0),
	fov = 3.1,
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
						["Model"] = "models/cw2/pistols/w_makarov.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["Position"] = Vector(-8.516, 6.039, -0.924),
						["EditorExpand"] = true,
						["UniqueID"] = "3589789835",
						["Bone"] = "pelvis",
						["Name"] = "makarov",
						["Angles"] = Angle(-30, 180, 0),
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1640777682",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_makarov@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1977897467",
		["EditorExpand"] = true,
	},
},
}
