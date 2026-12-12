Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.Finish'
function Finish()
{
	local bool bForce;

	// End:0x26
	if(__NFUN_130__(NeedsToReload(), AmmoType.HasAmmo()))
	{
		__NFUN_113__('Reloading');
		return;
	}
	bForce = bForceFire;
	bForceAlt = bForceAltFire;
	bForceFire = false;
	bForceAltFire = false;
	// End:0x62
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');
		return;
	}
	// End:0x8C
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x14E
	if(__NFUN_129__(Instigator.IsHumanControlled()))
	{
		// End:0xE8
		if(__NFUN_129__(AmmoType.HasAmmo()))
		{
			Instigator.Controller.SwitchToBestWeapon();
			// End:0xDF
			if(bChangeWeapon)
			{
				__NFUN_113__('DownWeapon');				
			}
			else
			{
				__NFUN_113__('Idle');
			}
			return;
		}
		// End:0x14E
		if(__NFUN_119__(AIController(Instigator.Controller), none))
		{
			// End:0x14C
			if(__NFUN_129__(AIController(Instigator.Controller).WeaponFireAgain(AmmoType.RefireRate, true)))
			{
				// End:0x145
				if(bChangeWeapon)
				{
					__NFUN_113__('DownWeapon');					
				}
				else
				{
					__NFUN_113__('Idle');
				}
			}
			return;
		}
	}
	// End:0x17E
	if(__NFUN_130__(__NFUN_129__(AmmoType.HasAmmo()), Instigator.IsLocallyControlled()))
	{
		SwitchToWeaponWithAmmo();
		return;
	}
	// End:0x19C
	if(__NFUN_119__(Instigator.Weapon, self))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x1DC
		if(__NFUN_132__(__NFUN_132__(__NFUN_177__(StopFiringTime, Level.TimeSeconds), bForce), Instigator.PressingFire()))
		{
			global.ServerFire();			
		}
		else
		{
			// End:0x202
			if(__NFUN_132__(bForceAlt, Instigator.PressingAltFire()))
			{
				CauseAltFire();				
			}
			else
			{
				__NFUN_113__('Idle');
			}
		}
	}
	return;
}
