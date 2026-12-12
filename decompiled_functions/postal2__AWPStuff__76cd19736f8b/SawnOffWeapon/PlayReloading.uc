Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SawnOffWeapon.PlayReloading'
simulated function PlayReloading()
{
	// End:0x3A
	if(__NFUN_132__(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)), __NFUN_119__(RightWeapon, none)))
	{
		__NFUN_259__('DualReload', WeaponSpeedReload, 0.0500000);
		return;		
	}
	else
	{
		__NFUN_259__('Reload', WeaponSpeedReload, 0.0500000);
	}
	P2MoCapPawn(Instigator).PlayWeaponReload(self);
	return;
}
