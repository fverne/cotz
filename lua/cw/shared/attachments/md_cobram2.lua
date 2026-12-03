local att = {}
att.name = "md_cobram2"
att.displayName = ".45 ACP Suppressor"
att.displayNameShort = ".45 ACP"
att.isSuppressor = true

att.statModifiers = {RecoilMult = -0.15,
DamageMult = -0.08}

if CLIENT then
	att.displayIcon = surface.GetTextureID("atts/cobra_m2")
	att.description = {[1] = {t = "Decreases firing noise.", c = CustomizableWeaponry.textColors.POSITIVE}}
end

function att:attachFunc()
	self.dt.Suppressed = true
end

function att:detachFunc()
	self:resetSuppressorStatus()
end

CustomizableWeaponry:registerAttachment(att)
