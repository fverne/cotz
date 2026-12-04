local att = {}
att.name = "am_20gaugebuck"
att.displayName = "20-gauge Buckshot"
att.displayNameShort = "20 Gauge"
att.isBG = true

att.statModifiers = {DamageMult = -0.5, AimSpreadMult = 0.25, RecoilMult = -0.25}

function att:attachFunc()
	self:unloadWeapon()
	self.Shots = 5
	self.ClumpSpread_Orig = 0.03
	self.ClumpSpread = 0.03
	self.Primary.Ammo = "20x70MM"
end

function att:detachFunc()
	self:unloadWeapon()
	self.Shots = self.Shots_Orig
	self.ClumpSpread_Orig = nil
	self.ClumpSpread = nil
	self.Primary.Ammo = ".45 ACP"
end

CustomizableWeaponry:registerAttachment(att)
