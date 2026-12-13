local playerMeta = FindMetaTable("Player")

-- Replaces Helix's SetWepRaised (core/meta/sh_player.lua) to add raiseDelay. Helix always waits one
-- second before attack input is enabled; CW 2.0 weapons gate attacks with their own deploy timer and
-- pass 0 from Schema:PlayerWeaponChanged/PlayerSwitchWeapon. Keep the rest in step with upstream.
-- @bool bState Whether or not to raise the weapon
-- @entity[opt=GetActiveWeapon()] weapon Weapon to raise or lower
-- @number[opt=1] raiseDelay Time before attack input is enabled; 0 enables it immediately
function playerMeta:SetWepRaised(bState, weapon, raiseDelay)
	weapon = weapon or self:GetActiveWeapon()

	if (IsValid(weapon)) then
		local bCanShoot = !bState and weapon.FireWhenLowered or bState
		self:SetNetVar("raised", bState)

		local timerName = "ixWeaponRaise" .. self:SteamID64()
		if bCanShoot and raiseDelay == 0 then
			timer.Remove(timerName)
			self:SetNetVar("canShoot", true)
		elseif (bCanShoot) then
			-- delay shooting while the raise animation is playing
			timer.Create(timerName, raiseDelay or 1, 1, function()
				if (IsValid(self)) then
					self:SetNetVar("canShoot", true)
				end
			end)
		else
			timer.Remove(timerName)
			self:SetNetVar("canShoot", false)
		end
	else
		timer.Remove("ixWeaponRaise" .. self:SteamID64())
		self:SetNetVar("raised", false)
		self:SetNetVar("canShoot", false)
	end
end
