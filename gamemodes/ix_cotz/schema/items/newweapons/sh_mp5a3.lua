ITEM.name = "MP5A3"
ITEM.description = "MP5A3, chambered for 9x19mm."
ITEM.longdesc = "One of the most famous and widespread firearms of its class, the MP5's compactness, accuracy and reliability have made it a favorite of numerous military, law enforcement, intelligence and security organizations the world over. The A3 variant is fitted with a retractable metal stock further increasing the weapon's CQB capabilities."
ITEM.model = "models/cotz/zona/mp5_tan/w_mp5_tan.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_mp5_tan"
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
	pos = Vector(2.15018, -204.8619, 0.41272),
	ang = Angle(0, 90, 0),
	fov = 8.319,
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
						["Angles"] = Angle(6.327, -179.251, -178.795),
						["Model"] = "models/cotz/zona/mp5_tan/w_mp5_tan.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.923, -4.303, -4.229),
						["UniqueID"] = "2802851889",
						["Bone"] = "spine 2",
						["Name"] = "mp5_tan",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3270047823",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_mp5_tan@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4508559917",
	},
},
}
