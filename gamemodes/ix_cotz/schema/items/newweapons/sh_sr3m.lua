ITEM.name = "SR-3M 'Vikhr'"
ITEM.description= "A special forces assault rifle chambered for 9x39mm."
ITEM.longdesc = "The SR-3M 'Vikhr' is based on the AS 'Val' silenced assault rifle but lacks an integral suppressor and has a newly-designed folding stock and cocking handle for ease of concealed carry.\nThe iron sights have also been relocated to the upper front handguard as opposed to being located on the suppressor, apparently for when the gun is used without the suppressor attached."
ITEM.model = "models/cotz/zona/eft_vihr/w_eft_vihr.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_eft_vihr"
ITEM.weaponCategory = "primary"
ITEM.price = 45000
ITEM.width = 4
ITEM.height = 2

ITEM.bulletweight = 0.026428571
ITEM.unloadedweight = 2.2




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(24.36646, -208.25348, -7.17293),
	ang = Angle(0, 90, 0),
	fov = 6.610,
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
						["Model"] = "models/cotz/zona/eft_vihr/w_eft_vihr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(29.803, -0.772, -9.39),
						["UniqueID"] = "2340044945",
						["Bone"] = "spine 2",
						["Name"] = "eft_vihr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "3749632239",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_eft_vihr@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "5119478413",
	},
},
}
