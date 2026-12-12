Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentConsoleLog'
function QueryCurrentConsoleLog()
{
	local @NULL Request;

	i = Spectator.LastMessage();
	LogStr = HtmlEncode(Spectator.NextMessage(i));
	J0x35:

	// End:0x87 [Loop If]
	if(__NFUN_123__(LogStr, ""))
	{
		LogSubst = __NFUN_112__(__NFUN_112__(__NFUN_112__(LogSubst, "&gt; "), LogStr), "<br>");
		LogStr = HtmlEncode(Spectator.NextMessage(i));
		// [Loop Continue]
		goto J0x35;
	}
	Response.Subst("LogRefresh", __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(WebServer.ServerURL, Path), "/"), CurrentConsoleLogPage), "#END"));
	Response.Subst("LogText", LogSubst);
	Response.IncludeUHTM(__NFUN_112__(CurrentConsoleLogPage, htm));
	return;
}
