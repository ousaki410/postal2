Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x26
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(HasAmmo())))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	// End:0x3A
	if(__NFUN_129__(RepeatFire()))
	{
		ServerFire();		
	}
	else
	{
		// End:0x7A
		if(__NFUN_176__(StopFiringTime, __NFUN_174__(Level.TimeSeconds, 0.3000000)))
		{
			StopFiringTime = __NFUN_174__(Level.TimeSeconds, 0.6000000);
			ServerRapidFire();
		}
	}
	// End:0xA7
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		// End:0x9A
		if(bReloadableWeapon)
		{
			__NFUN_140__(ReloadCount);
		}
		LocalFire();
		__NFUN_113__('ClientFiring');
	}
	return;
}
