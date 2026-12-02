ITEM.name = "M4A1"
ITEM.description = "An M4A1 carbine chambered for 5.56x45mm with a three-round burst setting."
ITEM.longdesc = "The M4 Carbine descends from a family of firearms tracing its lineage back to the original AR-15 by ArmaLite. It is a gas operated, air cooled, selective fire rifle, sharing 80% of its parts with the M16 assault rifle, though it is notably shorter and lighter. It has been adopted by United States Special Operations Command (USSOCOM) and is the preferred weapon of the U.S. Army Special Forces and Navy SEALs. The A1 variant strengthened the barrel and replaced the burst-fire fire select with a fully automatic option."
ITEM.model = "models/cotz/gamma/world/m4a1_siber.mdl"
ITEM.exRender = true
ITEM.class = "cw_ws_m16a4"
ITEM.weaponCategory = "primary"
ITEM.price = 22500
ITEM.width = 5
ITEM.height = 2

ITEM.bulletweight = 0.012
ITEM.unloadedweight = 2.89




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(5.10944, -220.9425, 1.45898),
	ang = Angle(0, 90, 0),
	fov = 9.976,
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
						["Model"] = "models/cotz/gamma/world/m4a1_siber.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(9.815, -4.908, -2.556),
						["UniqueID"] = "901929098",
						["Bone"] = "spine 2",
						["Name"] = "hk416",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1120233500",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_ws_m16a4@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3687594406",
	},
},
}
