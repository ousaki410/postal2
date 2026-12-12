Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.PlayCharging'
simulated function PlayCharging()
{
	// End:0x21
	if(__NFUN_178__(__NFUN_195__(), 0.5000000))
	{
		__NFUN_259__('Shoot2Prep', WeaponSpeedCharge, 0.0500000);		
	}
	else
	{
		__NFUN_259__('Shoot1Prep', WeaponSpeedCharge, 0.0500000);
	}
	return;
}
