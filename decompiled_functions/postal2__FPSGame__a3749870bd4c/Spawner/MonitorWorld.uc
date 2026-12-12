Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Spawner.MonitorWorld'
function MonitorWorld()
{
	local @NULL CheckA;

	TotalAlive = 0;
	// End:0x56
	foreach __NFUN_313__(Class'Engine.Actor', CheckA, SpawnTag)
	{
		CheckA.Event = Tag;
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " monitoring "), string(CheckA)));
		__NFUN_165__(TotalAlive);		
	}	
	return;
}
