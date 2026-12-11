ITEM.name = "Mercenary Malfunction"
ITEM.description= "A shortened bolt action rifle chambered for 7.62x54mm."
ITEM.longdesc = "This abomination SHOULD not exist.\nAn unnamed gun enthusiast has decided that making this sawn-off mosin tacticool would be a good idea."
ITEM.model = "models/cotz/zona/eft_obrez/w_eft_obrez.mdl"
ITEM.class = "cw_obrezmalfunction"
ITEM.weaponCategory = "primary"
ITEM.price = 7350
ITEM.width = 3
ITEM.height = 1

ITEM.canAttach = false
ITEM.validAttachments = {}
ITEM.anomalyInventoryAttachments = true

ITEM.bulletweight = 0.022
ITEM.unloadedweight = 2.4




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(16.91356, -204.92081, 1.22343),
	ang = Angle(0, 90, 0),
	fov = 7.806,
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
						["Model"] = "models/cotz/zona/eft_obrez/w_eft_obrez.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(21.504, -4.036, -1.798),
						["UniqueID"] = "1389560222",
						["Bone"] = "spine 2",
						["Name"] = "eft_obrez",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "634663176",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_obrezmalfunction@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3168624818",
	},
},
}