Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedTrigger.ReadyToStart'
function ReadyToStart()
{
	// End:0x7D
	if(__NFUN_130__(__NFUN_129__(FPSGameInfo(Level.Game).bIsValid), bRequiresValidGameInfo))
	{
		FPSGameInfo(Level.Game).AddToWaitingList(self);
		// End:0x7A
		if(bLoggingEnabled)
		{
			__NFUN_231__(__NFUN_112__(GetLogPrefix(), "waiting for valid GameInfo"));
		}		
	}
	else
	{
		Startup();
	}
	return;
}
