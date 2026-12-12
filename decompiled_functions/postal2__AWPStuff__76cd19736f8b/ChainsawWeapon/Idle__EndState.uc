Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.Idle.EndState'
simulated event EndState()
{
	super.EndState();
	// End:0x38
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Class, Class'AWPStuff.ChainsawWeapon'), bAltFiring), __NFUN_151__(AmmoType.AmmoAmount, 1)))
	{
		return;
	}
	Instigator.AmbientSound = none;
	return;
}
