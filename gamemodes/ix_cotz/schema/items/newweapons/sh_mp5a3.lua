ITEM.name = "MP5A3"
ITEM.description = "MP5A3, chambered for 9x19mm."
ITEM.longdesc = "One of the most famous and widespread firearms of its class, the MP5's compactness, accuracy and reliability have made it a favorite of numerous military, law enforcement, intelligence and security organizations the world over. The A3 variant is fitted with a retractable metal stock further increasing the weapon's CQB capabilities."
ITEM.model = "models/cotz/gamma/world/w_mp5.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_mp5"
ITEM.weaponCategory = "primary"
ITEM.price = 12750
ITEM.width = 3
ITEM.height = 2
ITEM.validUpgrades = {"up_firerate1"}

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 2.52




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(1.39305, -256.18378, 1.44394),
	ang = Angle(0, 90, 0),
	fov = 7.013,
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
						["Model"] = "models/cotz/gamma/world/w_mp5.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.115, -5.534, -2.837),
						["UniqueID"] = "3983486419",
						["Bone"] = "spine 2",
						["Name"] = "mp5a3",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "2590514501",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_mp5@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "56708351",
	},
},
}
