Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x28
	if(__NFUN_130__(__NFUN_129__(PersonPawn(Instigator).bPlayer), __NFUN_119__(FlyingNuke, none)))
	{
		return;
	}
	// End:0x57
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	bSeeking = false;
	bAltFiring = false;
	ShootIt();
	ClientShootIt();
	TurnOffHint();
	return;
}
