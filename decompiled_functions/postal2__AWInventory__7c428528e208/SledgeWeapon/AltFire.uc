Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeWeapon.AltFire'
simulated function AltFire()
{
	local float Value;

	// End:0x2F
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	ServerAltFire();
	// End:0x52
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		prepthrow();
		__NFUN_113__('PullBackThrow');
	}
	return;
}
