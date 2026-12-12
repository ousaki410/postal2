Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Splat.PostBeginPlay'
simulated function PostBeginPlay()
{
	// End:0x27
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), __NFUN_129__(bUseProjectors)))
	{
		__NFUN_279__();		
	}
	else
	{
		AttachProjector();
		// End:0x7C
		if(__NFUN_119__(FPSGameInfo(Level.Game), none))
		{
			UseLife = __NFUN_174__(2.0000000, __NFUN_171__(Lifetime, float(FPSGameInfo(Level.Game).GetSplatDetail())));			
		}
		else
		{
			UseLife = __NFUN_174__(2.0000000, Lifetime);
		}
		AbandonProjector(UseLife);
		bReprojectAfterLoad = true;
		__NFUN_280__(UseLife, false);
		StartTime = Level.TimeSeconds;
	}
	return;
}
