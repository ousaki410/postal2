Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.ReallyJoinServer'
function ReallyJoinServer()
{
	local @NULL Server;

	Root.GoToConnectingWindow(Localize("Progress", "ConnectingText", "Engine"), __NFUN_112__(__NFUN_112__(__NFUN_112__("postal2://", Server.IP), "/"), Server.MapName), false);
	// End:0x8D
	if(bPlayAsSpectator)
	{
		specstring = "?SpectatorOnly=true";
	}
	// End:0xB2
	if(__NFUN_123__(JoinPassword, ""))
	{
		joinstring = __NFUN_112__("?Password=", JoinPassword);
	}
	JoinAddress = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("postal2://", Server.IP), ":"), string(Server.GamePort)), UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).URLAppend), specstring);
	// End:0x16C
	if(__NFUN_130__(__NFUN_123__(ReallyJoinStatsPass, ""), __NFUN_132__(UTBrowserServerList(Server).bNGWorldStats, UTBrowserServerList(Server).bNGWorldStatsActive)))
	{
		joinstring = __NFUN_112__(__NFUN_112__(joinstring, "?StatsPass="), ReallyJoinStatsPass);
	}
	// End:0x191
	if(bAdmin)
	{
		P2RootWindow(Root).GoToPasswordWindow(JoinAddress);		
	}
	else
	{
		GetPlayerOwner().ClientTravel(__NFUN_112__(JoinAddress, joinstring), 0, false);
	}
	Root.ConsoleClose();
	return;
}
