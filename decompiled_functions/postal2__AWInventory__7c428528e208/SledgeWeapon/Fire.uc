Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeWeapon.Fire'
simulated function Fire()
{
	local float Value;

	bAltFiring = false;
	// End:0x37
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	ServerFire();
	// End:0x5A
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		PrepSwing();
		__NFUN_113__('PullBackSwing');
	}
	return;
}
