Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheWeapon.Finish'
function Finish()
{
	local bool bForce;

	bForce = bForceFire;
	bForceAlt = bForceAltFire;
	bForceFire = false;
	bForceAltFire = false;
	// End:0x3C
	if(bChangeWeapon)
	{
		__NFUN_113__('DownWeapon');
		return;
	}
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		__NFUN_113__('None');
		return;
	}
	// End:0xE6
	if(__NFUN_129__(Instigator.IsHumanControlled()))
	{
		// End:0xC5
		if(__NFUN_129__(P2AmmoInv(AmmoType).HasAmmoFinished()))
		{
			Instigator.Controller.SwitchToBestWeapon();
			// End:0xBE
			if(bChangeWeapon)
			{
				__NFUN_113__('DownWeapon');				
			}
			else
			{
				__NFUN_113__('Idle');
			}
		}
		Instigator.Controller.StopFiring();
		__NFUN_113__('Idle');
		return;
	}
	// End:0x1C1
	if(__NFUN_130__(__NFUN_129__(P2AmmoInv(AmmoType).HasAmmoFinished()), Instigator.IsLocallyControlled()))
	{
		// End:0x16E
		if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).bAutoSwitchOnEmpty))
		{
			P2Player(Instigator.Controller).SwitchAfterOutOfAmmo();			
		}
		else
		{
			// End:0x1A5
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToHands(true);
			}
		}
		// End:0x1BA
		if(bChangeWeapon)
		{
			__NFUN_113__(NoAmmoChangeState);
			return;			
		}
		else
		{
			__NFUN_113__('Idle');
		}
	}
	__NFUN_113__('Idle');
	return;
}
