Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTStartGameCW.DedicatedPressed'
function DedicatedPressed()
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
	ParentWindow.Close();
	GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_112__(__NFUN_112__("RELAUNCH ", URL), LanPlay), " -server -log=Server.log"));
	return;
}
