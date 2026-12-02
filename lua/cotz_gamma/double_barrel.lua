local DOUBLE_SHOT_RECOIL = 1.75

return function(weapon)
	weapon.Shots_Base = weapon.Shots

	function weapon:IndividualThink()
		local bothBarrels = self.FireMode == "2burst" and self:Clip1() > 1
		self.AmmoPerShot = bothBarrels and 2 or 1
		self.Shots = self.Shots_Base * self.AmmoPerShot
		self.Recoil = bothBarrels and self.Recoil_Orig * DOUBLE_SHOT_RECOIL or self.Recoil_Orig
	end
end
