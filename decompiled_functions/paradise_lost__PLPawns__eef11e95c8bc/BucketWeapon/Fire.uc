Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x29
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ForceFinish();
		return;
	}
	// End:0x54
	if(__NFUN_177__(__NFUN_225__(Instigator.Velocity), float(0)))
	{
		HintStatus = 3;
		UpdateHudHints();
		return;		
	}
	else
	{
		HintStatus = 0;
		UpdateHudHints();
	}
	ServerFire();
	// End:0x84
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		PrepStreaming();
		__NFUN_113__('StartStream');
	}
	return;
}
