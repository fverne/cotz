ITEM.name = "Barrett M98b"
ITEM.description = "A bolt-action rifle chambered for .338 Lapua Magnum."
ITEM.longdesc = "The Barrett M98b builds a long bolt-action rifle around a substantial metal chassis. Its stock, barrel and optical mounting space favour a deliberate firing position. The heavy assembly takes up considerable room in a travelling load, well before a sight and ammunition are added."
ITEM.model = "models/cotz/gamma/world/w_m98b.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_gamma_m98b"
ITEM.weaponCategory = "primary"
ITEM.price = 98000
ITEM.width = 6
ITEM.height = 2

ITEM.bulletweight = 0.017
ITEM.unloadedweight = 6.5




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(12.06016, -204.98906, 3.09662),
	ang = Angle(0, 90, 0),
	fov = 14.216,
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
						["Model"] = "models/cotz/gamma/world/w_m98b.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(16.624, -4.58, -0.412),
						["UniqueID"] = "3320905592",
						["Bone"] = "spine 2",
						["Name"] = "m98b",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3002585070",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_m98b@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "738106964",
	},
},
}
