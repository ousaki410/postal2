Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.PlayEntrySplash'
function PlayEntrySplash()
{
	local @NULL Other;

	SplashSize = __NFUN_246__(__NFUN_171__(__NFUN_171__(0.0000300, Other.Mass), __NFUN_175__(float(250), __NFUN_171__(0.5000000, __NFUN_245__(-600.0000000, Other.Velocity.Z)))), 0.1000000, 1.0000000);
	// End:0x95
	if(__NFUN_119__(EntrySound, none))
	{
		Other.__NFUN_264__(EntrySound, 1, SplashSize,, TransientSoundRadius);
		// End:0x95
		if(__NFUN_119__(Other.Instigator, none))
		{
			__NFUN_512__(SplashSize);
		}
	}
	// End:0xD6
	if(__NFUN_119__(EntryActor, none))
	{
		splash = Other.__NFUN_278__(EntryActor);
		// End:0xD6
		if(__NFUN_119__(splash, none))
		{
			splash.SetDrawScale(SplashSize);
		}
	}
	return;
}
