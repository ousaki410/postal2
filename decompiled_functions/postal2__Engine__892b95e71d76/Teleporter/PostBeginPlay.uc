Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Teleporter.PostBeginPlay'
function PostBeginPlay()
{
	// End:0x12
	if(__NFUN_124__(URL, ""))
	{
		__NFUN_262__(false, false, false);
	}
	// End:0x23
	if(__NFUN_129__(bEnabled))
	{
		FindTriggerActor();
	}
	super(Actor).PostBeginPlay();
	return;
}
