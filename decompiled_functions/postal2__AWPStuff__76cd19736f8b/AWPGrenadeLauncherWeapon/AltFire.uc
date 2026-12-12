Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.AltFire'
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
	bAltFiring = true;
	bWasAltFiring = true;
	// End:0x50
	if(__NFUN_129__(bShowMainHints))
	{
		TurnOffHint();
	}
	ServerAltFire();
	// End:0x73
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		PrepCharge();
		__NFUN_113__('Charging');
	}
	return;
}
