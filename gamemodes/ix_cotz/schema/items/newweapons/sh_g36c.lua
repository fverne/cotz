ITEM.name = "G36C"
ITEM.description = "A compact 5.56x45mm G36 with a fixed optic."
ITEM.longdesc = "The short fore-end keeps the rifle easy to bring around a corner. Its optic sits high above the receiver and gives the shooter a clear sight picture over the handguard."
ITEM.model = "models/cotz/gamma/world/w_g36v_rwap_cut_kit.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_g36v_rwap_cut_kit"
ITEM.weaponCategory = "primary"
ITEM.price = 24900
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.011333333
ITEM.unloadedweight = 2.82




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.15223, -197.73918, 1.03568),
	ang = Angle(0, 90, 0),
	fov = 9.299,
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
						["Model"] = "models/cotz/gamma/world/w_g36v_rwap_cut_kit.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.896, -4.724, -3.2),
						["UniqueID"] = "3725811910",
						["Bone"] = "spine 2",
						["Name"] = "g36v_rwap_cut_kit",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2836680784",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_g36v_rwap_cut_kit@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "807207402",
	},
},
}
