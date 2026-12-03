ITEM.name = "CZ-52"
ITEM.description= "A semi-automatic pistol chambered for 7.62x25mm."
ITEM.longdesc = "The CZ 52 pistol is a roller-locked short recoil–operated, detachable box magazine–fed, single-action, semi-automatic pistol chambered for the 7.62×25mm Tokarev cartridge.\nIt is popular against armor as it can handle hotter rounds, meaning better muzzle velocity.\nIts magazine capacity is what many stalkers complain about, since its small magazine means frequent reloading."
ITEM.model = "models/flaymi/anomaly/weapons/w_models/wpn_cz52_w.mdl"
ITEM.class = "cw_cotz_anomaly_cz52"
ITEM.category = "Anomaly Reskins"
ITEM.noBusiness = true
ITEM.weaponCategory = "secondary"
ITEM.width = 2
ITEM.price = 1500
ITEM.height = 1
ITEM.validAttachments = {"md_tundra9mm"}

ITEM.bulletweight = 0.010625
ITEM.unloadedweight = 0.95




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2, -205, 2.9),
	ang = Angle(0, 90, 0),
	fov = 3.2,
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
						["Model"] = "models/flaymi/anomaly/weapons/w_models/wpn_cz52_w.mdl",
						["ClassName"] = "model",
						["Translucent"] = true,
						["Position"] = Vector(-6.82, 2.691, 1.486),
						["EditorExpand"] = true,
						["UniqueID"] = "3544642191",
						["Bone"] = "pelvis",
						["Name"] = "cz52",
						["Angles"] = Angle(0, 90, 30),
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1087632402",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["EditorExpand"] = true,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_anomaly_cz52@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "1118387613",
		["EditorExpand"] = true,
	},
},
}
