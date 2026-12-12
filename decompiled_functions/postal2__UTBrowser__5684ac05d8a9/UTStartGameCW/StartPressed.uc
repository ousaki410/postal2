Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTStartGameCW.StartPressed'
function StartPressed()
{
	local string URL;

	// End:0x3F
	if(UTServerSetupPage(UTServerSetupSC(ServerTab.Page).ClientArea).bLanPlay)
	{
		LanPlay = " -lanplay";
	}
	URL = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(Map, "?Game="), GameType), "?Mutator="), MutatorList);
	AdminPW = Class'UTBrowser.UMenuBotmatchClientWindow'.default.AdminPassword;
	// End:0xB4
	if(__NFUN_123__(AdminPW, ""))
	{
		URL = __NFUN_112__(__NFUN_112__(URL, "?AdminPassword="), AdminPW);
	}
	URL = __NFUN_112__(URL, "?Listen");
	// End:0x12C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GetLevel().Game, none), GetLevel().Game.default.bEnableStatLogging), __NFUN_123__(JoinStatsPass, "")))
	{
		URL = __NFUN_112__(__NFUN_112__(URL, "?StatsPass="), JoinStatsPass);
	}
	Root.SetLoadingTexture(Map);
	ParentWindow.Close();
	P2RootWindow(Root).HideMenu();
	GetPlayerOwner().ClientTravel(__NFUN_112__(URL, LanPlay), 0, false);
	return;
}
