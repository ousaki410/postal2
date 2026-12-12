Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BigMcWillis.PlayMoving'
simulated function PlayMoving()
{
	// End:0x3A
	if(__NFUN_132__(__NFUN_154__(int(Physics), int(0)), __NFUN_130__(__NFUN_119__(Controller, none), Controller.bPreparingMove)))
	{
		PlayWaiting();		
	}
	else
	{
		// End:0x4C
		if(bIsWalking)
		{
			SetAnimWalking();			
		}
		else
		{
			SetAnimRunning();
		}
	}
	return;
}
