Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Spawner.InitMonitor'
function InitMonitor()
{
	local @NULL CheckA;

	TotalSpawned = 0;
	// End:0x59
	foreach __NFUN_313__(Class'Engine.Actor', CheckA, SpawnTag)
	{
		CheckA.Event = Tag;
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " initting with "), string(CheckA)));
		__NFUN_165__(TotalSpawned);		
	}	
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " total already is "), string(TotalSpawned)));
	// End:0xA2
	if(__NFUN_130__(__NFUN_155__(MaxSpawned, 0), __NFUN_153__(TotalSpawned, MaxSpawned)))
	{
		bDisabled = true;
	}
	return;
}
