local att = {}
att.name = "md_tundra9mm"
att.displayName = "9mm Suppressor"
att.displayNameShort = "9mm Suppressor"
att.isSuppressor = true

att.statModifiers = {RecoilMult = -0.15,
DamageMult = -0.08}

if CLIENT then
	att.displayIcon = surface.GetTextureID("atts/saker")
	att.description = {[1] = {t = "Decreases firing noise.", c = CustomizableWeaponry.textColors.POSITIVE}}
end

function att:attachFunc()
	self.dt.Suppressed = true
end

function att:detachFunc()
	self:resetSuppressorStatus()
end

CustomizableWeaponry:registerAttachment(att)
