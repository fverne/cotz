-- Underbarrel launchers from the GAMMA attachment set use CW's M203 controls without the M203 viewmodel.
local LAUNCHER_AMMO = "40MM"

function SWEP:AttachCotzLauncher(attachment)
	attachment.ammo = attachment.ammo or LAUNCHER_AMMO
	self.cotzLauncher = attachment
	self.M203Chamber = false
	self:RefreshInventoryAmmo()
end

function SWEP:DetachCotzLauncher()
	self.cotzLauncher = nil
	self.M203Chamber = false
	self.m203ReloadAt = nil
	self.dt.M203Active = false
end

function SWEP:FireCotzLauncher()
	local owner = self:GetOwner()
	local ammoType = self.cotzLauncher.ammo or LAUNCHER_AMMO
	if owner:GetAmmoCount(ammoType) < 1 then
		if SERVER then self:setM203Chamber(false) end
		return false
	end

	if SERVER then
		local grenade = CustomizableWeaponry.grenadeTypes.createGrenadeEntity(self, self.cotzLauncher.projectile)
		if not IsValid(grenade) then return false end

		owner:RemoveAmmo(1, ammoType)
		-- The round stays in the inventory until it is fired, so the ammo plugin removes it here.
		hook.Run("CotzLauncherFired", owner, self, ammoType)
	end
	if self:filterPrediction() then
		self:EmitSound("CW_M203_FIRE")
	end
	self.dt.State = CW_IDLE

	return true
end
