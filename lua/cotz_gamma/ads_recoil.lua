-- GAMMA and ZONA viewmodels carry X-Ray's own aimed shot in fire_aim, so the gun already kicks back as it does there.
-- cw_base adds a "fake" pull-back of clamp(Recoil * FireMoveMod, 1, 3) units on top of it while aiming, usually more
-- than the clip's own kick (median 0.85 units on GAMMA guns, 0.44 on ZONA's), which drives a scope's eyepiece through
-- the viewmodel near plane. Hip fire keeps CW's small 0.4 pull.
return function(weapon)
	if not CLIENT then return end

	function weapon:simulateRecoil()
		baseclass.Get("cw_base").simulateRecoil(self)

		if self.dt.State == CW_AIMING or self.dt.BipodDeployed then
			self.FireMove = 0
		end
	end
end
