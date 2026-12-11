ITEM.name = "SR-3M 'Vikhr'"
ITEM.description= "A special forces assault rifle chambered for 9x39mm."
ITEM.longdesc = "The SR-3M 'Vikhr' is based on the AS 'Val' silenced assault rifle but lacks an integral suppressor and has a newly-designed folding stock and cocking handle for ease of concealed carry.\nThe iron sights have also been relocated to the upper front handguard as opposed to being located on the suppressor, apparently for when the gun is used without the suppressor attached."
ITEM.model = "models/cotz/gamma/world/w_vihr.mdl"
ITEM.exRender = true
ITEM.class = "cw_sr3m"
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
	pos = Vector(1.69374, -194.09714, -0.51606),
	ang = Angle(0, 90, 0),
	fov = 8.694,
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
						["Model"] = "models/cotz/gamma/world/w_vihr.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(6.554, -4.672, -4.783),
						["UniqueID"] = "512199818",
						["Bone"] = "spine 2",
						["Name"] = "vihr",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1770044444",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_sr3m@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "4035571110",
	},
},
}
