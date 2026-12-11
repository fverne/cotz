ITEM.name = "MTS-255"
ITEM.description = "A revolving shotgun chambered for 20-gauge buckshot with a five-shell cylinder."
ITEM.longdesc = "The MTS-255 loads from the side through a swing-out cylinder. Loading each chamber by hand takes longer than changing a detachable magazine."
ITEM.model = "models/cotz/gamma/world/w_eft_mts_255.mdl"
ITEM.exRender = true
ITEM.previousAmmo = ".45 ACP"
ITEM.class = "cw_cotz_gamma_eft_mts_255"
ITEM.weaponCategory = "secondary"
ITEM.price = 11000
ITEM.width = 6
ITEM.height = 1

ITEM.bulletweight = 0.031
ITEM.unloadedweight = 3.45




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(7.26274, -203.30013, 0.06894),
	ang = Angle(0, 90, 0),
	fov = 10.705,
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
						["Model"] = "models/cotz/gamma/world/w_eft_mts_255.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(12.069, -5.275, -3.777),
						["UniqueID"] = "970869895",
						["Bone"] = "spine 2",
						["Name"] = "eft_mts_255",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1322875921",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_eft_mts_255@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3620744619",
	},
},
}
