Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.JoinServer'
function JoinServer()
{
	local @NULL Server;

	// End:0xFA
	if(__NFUN_130__(__NFUN_119__(Server, none), __NFUN_155__(Server.GamePort, 0)))
	{
		// End:0xE3
		if(__NFUN_130__(__NFUN_129__(bPlayAsSpectator), __NFUN_132__(UTBrowserServerList(Server).bNGWorldStats, UTBrowserServerList(Server).bNGWorldStatsActive)))
		{
			ConnectToServer = Server;
			bReallyJoinAdmin = bAdmin;
			bGotStatsPass = false;
			MainWindow.ShowModal(Root.CreateWindow(Class<UWindowWindow>(DynamicLoadObject("UTBrowser.ngWorldSecretWindow", Class'Core.Class')), 100.0000000, 100.0000000, 200.0000000, 200.0000000, self));			
		}
		else
		{
			ReallyJoinServer(Server, bPlayAsSpectator, bAdmin);
		}
	}
	return;
}
