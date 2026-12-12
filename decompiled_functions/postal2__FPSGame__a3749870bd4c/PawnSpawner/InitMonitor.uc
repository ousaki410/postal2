Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.PawnSpawner.InitMonitor'
function InitMonitor()
{
	local @NULL CheckA;

	TotalSpawned = 0;
	// End:0x63
	foreach __NFUN_313__(Class'Engine.Actor', CheckA, SpawnTag)
	{
		// End:0x62
		if(__NFUN_130__(__NFUN_119__(Pawn(CheckA), none), __NFUN_151__(Pawn(CheckA).Health, 0)))
		{
			CheckA.Event = Tag;
			__NFUN_165__(TotalSpawned);
		}		
	}	
	// End:0x83
	if(__NFUN_130__(__NFUN_155__(MaxSpawned, 0), __NFUN_153__(TotalSpawned, MaxSpawned)))
	{
		__NFUN_279__();
	}
	return;
}
