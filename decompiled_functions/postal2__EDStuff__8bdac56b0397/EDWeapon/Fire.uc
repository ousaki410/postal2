Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x18
	if(__NFUN_129__(bReloadableWeapon))
	{
		super(P2Weapon).Fire(Value);
		return;
	}
	// End:0x33
	if(__NFUN_154__(int(ReloadCount), 0))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	// End:0x47
	if(__NFUN_129__(RepeatFire()))
	{
		ServerFire();		
	}
	else
	{
		// End:0x87
		if(__NFUN_176__(StopFiringTime, __NFUN_174__(Level.TimeSeconds, 0.3000000)))
		{
			StopFiringTime = __NFUN_174__(Level.TimeSeconds, 0.6000000);
			ServerRapidFire();
		}
	}
	// End:0xA4
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		LocalFire();
		__NFUN_113__('ClientFiring');
	}
	return;
}
