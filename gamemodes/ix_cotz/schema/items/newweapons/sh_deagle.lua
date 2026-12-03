ITEM.name = "IMI Desert Eagle"
ITEM.description= "A large semi-automatic pistol chambered for .50 AE."
ITEM.longdesc = "The IMI Desert Eagle is a semi-automatic handgun notable for chambering the largest centerfire cartridge of any magazine fed, self-loading pistol. It has a unique design with a triangular barrel and large muzzle.\nThe Desert Eagle uses a gas-operated mechanism normally found in rifles, as opposed to the short recoil or blow-back designs most commonly seen in semi-automatic pistols.\nThe advantage of the gas operation is that it allows the use of far more powerful cartridges than traditional semi-automatic pistol designs.\nThus it allows the Desert Eagle to compete in an area that had previously been dominated by magnum revolvers."
ITEM.model = "models/cotz/gamma/world/w_desert_eagle.mdl"
ITEM.exRender = true
ITEM.class = "cw_deagle"
ITEM.weaponCategory = "secondary"
ITEM.price = 14000
ITEM.width = 2
ITEM.height = 1

ITEM.bulletweight = 0.028
ITEM.unloadedweight = 1.995




function ITEM:GetWeight()
  return self:GetData("weight", self.unloadedweight) + (self.bulletweight * self:GetData("ammo", 0))
end

ITEM.iconCam = {
	pos = Vector(3.16818, -234.88638, 0.6833),
	ang = Angle(0, 90, 0),
	fov = 3.298,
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
						["Angles"] = Angle(-16.447, -95.444, -31.473),
						["Model"] = "models/cotz/gamma/world/w_desert_eagle.mdl",
						["ClassName"] = "model",
						["Position"] = Vector(-8.276, 6.577, 1.809),
						["UniqueID"] = "1009502829",
						["Bone"] = "pelvis",
						["Name"] = "desert_eagle",
					},
				},
			},
			["self"] = {
				["AffectChildrenOnly"] = true,
				["ClassName"] = "event",
				["UniqueID"] = "1261239035",
				["Event"] = "weapon_class",
				["Invert"] = false,
				["Name"] = "weapon class find simple\"@@1\"",
				["Arguments"] = "cw_deagle@@0",
			},
		},
	},
	["self"] = {
		["ClassName"] = "group",
		["UniqueID"] = "3525684033",
	},
},
}
