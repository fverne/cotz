local att = {}
att.name = "am_slugrounds"
att.displayName = "Slug rounds"
att.displayNameShort = "Slug"

att.statModifiers = {DamageMult = 5, ClumpSpreadMult = -0.4}
	-- AimSpreadMult = 2}

if CLIENT then
	att.displayIcon = surface.GetTextureID("atts/slugrounds")
	att.description = {{t = "Greatly increases accuracy.", c = CustomizableWeaponry.textColors.POSITIVE},
	{t = "Fires out only 1 pellet.", c = CustomizableWeaponry.textColors.NEGATIVE}}
end

function att:attachFunc()
	self.Shots_Base = 1
	self.Shots = 1
	self:unloadWeapon()
	self.Primary.Ammo = self.Primary.Ammo .. " -SG-"
end

function att:detachFunc()
	self:unloadWeapon()
	self.Shots = self.Shots_Orig
	self.Shots_Base = self.Shots_Orig
	self.Primary.Ammo = self.Primary.Ammo:sub(1, -6)
end

CustomizableWeaponry:registerAttachment(att)
