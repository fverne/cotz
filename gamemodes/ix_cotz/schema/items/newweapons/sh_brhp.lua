ITEM.name = "SIG P226R"
ITEM.description = "A semi-automatic pistol chambered for 9x19mm."
ITEM.longdesc = "The P226 set the standard by which all other combat handguns are measured. Serving alongside the U.S. Navy SEALs for decades and seeing action around the globe, its accuracy and reliability have earned its reputation as the premiere combat pistol."
ITEM.model = "models/cotz/gamma/world/w_hpsa.mdl"
ITEM.class = "cw_cotz_gamma_hpsa"
ITEM.exRender = true
ITEM.weaponCategory = "secondary"
ITEM.price = 1200
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 1.01




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(2.55401, -203.61865, 0.75667),
	ang = Angle(0, 90, 0),
	fov = 3.335,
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
						["Angles"] = Angle(-21.645, -95.326, -30.628),
						["Model"] = "models/cotz/gamma/world/w_hpsa.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.251, 6.078, 2.129),
						["UniqueID"] = "4681696964",
						["Bone"] = "pelvis",
						["Name"] = "sig226",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1927548602",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_gamma_hpsa@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "2629948632",
	},
},
}
