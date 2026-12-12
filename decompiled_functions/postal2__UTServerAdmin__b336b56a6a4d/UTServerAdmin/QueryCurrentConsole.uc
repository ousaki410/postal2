Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentConsole'
function QueryCurrentConsole()
{
	local @NULL Request;

	SendStr = Request.GetVariable("SendText", "");
	// End:0xB5
	if(__NFUN_123__(SendStr, ""))
	{
		// End:0x75
		if(__NFUN_124__(__NFUN_128__(SendStr, 4), "say "))
		{
			Level.Game.Broadcast(Spectator, __NFUN_112__("Admin: ", __NFUN_127__(SendStr, 4)));			
		}
		else
		{
			OutStr = Level.ConsoleCommand(SendStr);
			// End:0xB5
			if(__NFUN_123__(OutStr, ""))
			{
				Spectator.AddMessage(none, OutStr, 'Console');
			}
		}
	}
	Response.Subst("LogURI", CurrentConsoleLogPage);
	Response.Subst("SayURI", CurrentConsoleSendPage);
	Response.IncludeUHTM(__NFUN_112__(CurrentConsolePage, htm));
	return;
}
