Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Spawner.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	SetDrawType(8);
	// End:0x1F
	if(bSetActiveAfterTrigger)
	{
		bActive = false;
	}
	// End:0x41
	if(__NFUN_130__(__NFUN_177__(SpawnRate, float(0)), bActive))
	{
		__NFUN_280__(GetRate(), false);
	}
	// End:0x7B
	if(__NFUN_114__(GetSpawnClass(), Class'Engine.Pawn'))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ERROR, pawn won't spawn anything"));
	}
	// End:0x95
	if(__NFUN_130__(bMonitorWorld, bActive))
	{
		InitMonitor();
	}
	return;
}
