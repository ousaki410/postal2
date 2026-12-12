Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.Scripting.WeaponFireAgain'
function WeaponFireAgain()
{
	local float RefireRate;

	// End:0x25
	if(Pawn.bIgnorePlayFiring)
	{
		Pawn.bIgnorePlayFiring = false;
		return false;
	}
	// End:0x48
	if(__NFUN_150__(NumShots, 0))
	{
		bShootTarget = false;
		bShootSpray = false;
		StopFiring();
		return false;
	}
	// End:0x137
	if(__NFUN_130__(__NFUN_130__(bShootTarget, __NFUN_119__(ScriptedFocus, none)), __NFUN_129__(ScriptedFocus.bDeleteMe)))
	{
		Target = ScriptedFocus;
		// End:0x10D
		if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bShootSpray), __NFUN_130__(__NFUN_176__(Pawn.Weapon.RefireRate(), 0.9900000), __NFUN_129__(Pawn.Weapon.CanAttack(Target)))), __NFUN_129__(Pawn.Weapon.BotFire(bFinishedFire, FiringMode))))
		{
			__NFUN_117__('Tick');
			bPendingShoot = true;
			return false;
		}
		// End:0x135
		if(__NFUN_151__(NumShots, 0))
		{
			__NFUN_166__(NumShots);
			// End:0x135
			if(__NFUN_154__(NumShots, 0))
			{
				NumShots = -1;
			}
		}
		return true;
	}
	StopFiring();
	return false;
	return;
}
