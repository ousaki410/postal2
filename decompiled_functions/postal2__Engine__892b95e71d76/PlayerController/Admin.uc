Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Admin'
exec function Admin()
{
	local string CommandLine;

	// End:0xAE
	if(__NFUN_119__(AdminManager, none))
	{
		// End:0x35
		if(__NFUN_132__(__NFUN_124__(__NFUN_128__(CommandLine, 3), "get"), __NFUN_124__(__NFUN_128__(CommandLine, 3), "set")))
		{
			return;
		}
		Result = ConsoleCommand(CommandLine);
		// End:0x97
		if(__NFUN_130__(__NFUN_119__(Level.Game.AccessControl, none), Level.Game.AccessControl.bReplyToGUI))
		{
			AdminReply(Result);			
		}
		else
		{
			// End:0xAE
			if(__NFUN_123__(Result, ""))
			{
				ClientMessage(Result);
			}
		}
	}
	return;
}
