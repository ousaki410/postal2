Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedTrigger.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x3A
	if(bWaitForTrigger)
	{
		// End:0x37
		if(bLoggingEnabled)
		{
			__NFUN_231__(__NFUN_112__(GetLogPrefix(), "waiting for trigger"));
		}		
	}
	else
	{
		ReadyToStart();
	}
	return;
}
