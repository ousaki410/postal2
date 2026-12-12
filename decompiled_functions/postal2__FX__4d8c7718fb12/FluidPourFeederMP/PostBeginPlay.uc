Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeederMP.PostBeginPlay'
simulated function PostBeginPlay()
{
	local int i;

	// End:0x70
	if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(int(Role), int(ROLE_Authority))), __NFUN_129__(IsListenViewport())))
	{
		i = 0;
		J0x3F:

		// End:0x70 [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			Emitters[i].Disabled = true;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3F;
		}
	}
	super(FluidFeeder).PostBeginPlay();
	return;
}
