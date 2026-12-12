Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.JoinServer'
function JoinServer()
{
	local @NULL Server;

	// End:0x111
	if(__NFUN_130__(__NFUN_119__(Server, none), __NFUN_155__(Server.GamePort, 0)))
	{
		// End:0x45
		if(bPlayAsSpectator)
		{
			specstring = "?SpectatorOnly=true";
		}
		// End:0x6A
		if(__NFUN_123__(JoinPassword, ""))
		{
			joinstring = __NFUN_112__("?Password=", JoinPassword);
		}
		GetPlayerOwner().ClientTravel(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("postal2://", Server.IP), ":"), string(Server.GamePort)), UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).URLAppend), specstring), joinstring), 0, false);
		GetParent(Class'UWindow.UWindowFramedWindow').Close();
		Root.ConsoleClose();
		P2RootWindow(Root).DisableMenu();
	}
	return;
}
