Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.PlayExitSplash'
function PlayExitSplash()
{
	local @NULL Other;

	SplashSize = __NFUN_246__(__NFUN_171__(0.0030000, Other.Mass), 0.1000000, 1.0000000);
	// End:0x50
	if(__NFUN_119__(ExitSound, none))
	{
		Other.__NFUN_264__(ExitSound, 3, SplashSize,, TransientSoundRadius);
	}
	// End:0x91
	if(__NFUN_119__(ExitActor, none))
	{
		splash = Other.__NFUN_278__(ExitActor);
		// End:0x91
		if(__NFUN_119__(splash, none))
		{
			splash.SetDrawScale(SplashSize);
		}
	}
	return;
}
