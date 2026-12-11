ITEM.name = "Glock 17"
ITEM.description = "Glock 17, chambered for 9x19mm."
ITEM.longdesc = "A classic polymer-framed, short recoil-operated pistol trusted by law enforcement officers and military personnel around the globe because of its unsurpassed reliability, optimal magazine capacity and low weight. The Glock 17 is easy to operate and maintain and is a versatile weapon that can be used for self-defense, target shooting, or combat situations. This pistol has been equipped with an integrated base for sight installation, a tactical rubber grip and a threaded barrel among various internal modifications."
ITEM.model = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl"
ITEM.exRender = true
ITEM.class = "cw_cotz_zona_glock17_m1"
ITEM.weaponCategory = "secondary"
ITEM.price = 4800
ITEM.width = 2
ITEM.height = 1


ITEM.bulletweight = 0.012
ITEM.unloadedweight = 0.625




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(0.77126, -204.99336, -0.23686),
	ang = Angle(0, 90, 0),
	fov = 2.987,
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
						["Angles"] = Angle(-21.647, -95.327, -30.627),
						["Model"] = "models/cotz/zona/glock17_m1/w_glock17_m1.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-7.002, 4.187, 2.506),
						["UniqueID"] = "1533560339",
						["Bone"] = "pelvis",
						["Name"] = "glock17_m1",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "5092986477",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_cotz_zona_glock17_m1@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3778221071",
	},
},
}
