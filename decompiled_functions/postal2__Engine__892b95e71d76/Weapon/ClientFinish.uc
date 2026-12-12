Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.ClientFinish'
simulated function ClientFinish()
{
	// End:0x2A
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0x50
	if(__NFUN_130__(NeedsToReload(), AmmoType.HasAmmo()))
	{
		__NFUN_113__('Reloading');
		return;
	}
	// End:0x96
	if(__NFUN_129__(AmmoType.HasAmmo()))
	{
		Instigator.Controller.SwitchToBestWeapon();
		// End:0x96
		if(__NFUN_129__(bChangeWeapon))
		{
			PlayIdleAnim();
			__NFUN_113__('Idle');
			return;
		}
	}
	// End:0xA9
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');		
	}
	else
	{
		// End:0xC9
		if(Instigator.PressingFire())
		{
			global.Fire(0.0000000);			
		}
		else
		{
			// End:0xE9
			if(Instigator.PressingAltFire())
			{
				global.AltFire(0.0000000);				
			}
			else
			{
				PlayIdleAnim();
				__NFUN_113__('Idle');
			}
		}
	}
	return;
}
