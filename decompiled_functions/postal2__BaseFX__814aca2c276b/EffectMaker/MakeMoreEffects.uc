Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.EffectMaker.MakeMoreEffects'
simulated function MakeMoreEffects()
{
	// End:0x6B
	if(__NFUN_130__(__NFUN_119__(myemitterclassMP, none), __NFUN_132__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), bSTPBloodFX)))
	{
		__NFUN_278__(myemitterclassMP, Owner,, Location, Rotation);		
	}
	else
	{
		// End:0x8A
		if(__NFUN_119__(myemitterclass, none))
		{
			__NFUN_278__(myemitterclass,,, Location, Rotation);
		}
	}
	return;
}
