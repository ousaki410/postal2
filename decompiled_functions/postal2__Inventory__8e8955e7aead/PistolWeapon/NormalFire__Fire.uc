Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PistolWeapon.NormalFire.Fire'
simulated function Fire()
{
	local float Value;

	// End:0xCD
	if(__NFUN_130__(FPSPawn(Instigator).bPlayer, bCanFireAgain))
	{
		// End:0x51
		if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
		{
			ClientForceFinish();
			ServerForceFinish();
			return;
		}
		// End:0x65
		if(__NFUN_129__(RepeatFire()))
		{
			ServerFire();			
		}
		else
		{
			// End:0xA5
			if(__NFUN_176__(StopFiringTime, __NFUN_174__(Level.TimeSeconds, 0.3000000)))
			{
				StopFiringTime = __NFUN_174__(Level.TimeSeconds, 0.6000000);
				ServerRapidFire();
			}
		}
		// End:0xCA
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			bCanFireAgain = false;
			LocalFire();
			__NFUN_113__('ClientFiring');
		}		
	}
	else
	{
		super.Fire(Value);
	}
	return;
}
