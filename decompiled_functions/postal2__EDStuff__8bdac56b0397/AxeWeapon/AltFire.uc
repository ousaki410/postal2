Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.AxeWeapon.AltFire'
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
		PrepSwing();
		__NFUN_113__('PullBackSwing');
	}
	return;
}
