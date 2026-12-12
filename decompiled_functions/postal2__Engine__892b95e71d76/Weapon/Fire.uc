Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x16
	if(__NFUN_129__(AmmoType.HasAmmo()))
	{
		return;
	}
	// End:0x2A
	if(__NFUN_129__(RepeatFire()))
	{
		ServerFire();		
	}
	else
	{
		// End:0x6A
		if(__NFUN_176__(StopFiringTime, __NFUN_174__(Level.TimeSeconds, 0.3000000)))
		{
			StopFiringTime = __NFUN_174__(Level.TimeSeconds, 0.6000000);
			ServerRapidFire();
		}
	}
	// End:0x8E
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_140__(ReloadCount);
		LocalFire();
		__NFUN_113__('ClientFiring');
	}
	return;
}
