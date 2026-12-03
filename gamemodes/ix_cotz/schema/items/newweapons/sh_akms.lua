ITEM.name = "AKMS"
ITEM.description = "AKMS, chambered for 7.62x39mm."
ITEM.longdesc = "An improved version of the AK-47 rifle featuring detailed improvements and enhancements that optimized the rifle for mass production. Among these changes, the AKM's weight was reduced, the accuracy during automatic fire was increased and several reliability issues were addressed.  All AKMS rifles came equipped with an under-folding metal shoulder stock in place of the fixed wooden stock."
ITEM.model = "models/cotz/gamma/world/w_akms_alt.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_akms_alt"
ITEM.weaponCategory = "primary"
ITEM.price = 19250
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.016
ITEM.unloadedweight = 3.3




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(6.11675, -227.38553, 0.52203),
	ang = Angle(0, 90, 0),
	fov = 9.462,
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
						["Model"] = "models/cotz/gamma/world/w_akms_alt.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(10.892, -5.205, -3.411),
						["UniqueID"] = "3441979204",
						["Bone"] = "spine 2",
						["Name"] = "akms_alt",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3123666898",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_akms_alt@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "589696616",
	},
},
}
