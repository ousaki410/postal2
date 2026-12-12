Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.Startup.PrepPlayerStartup'
function PrepPlayerStartup()
{
	local @NULL p2p;

	p2p = GetPlayer();
	// End:0x5E
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_129__(bTesting)), __NFUN_114__(p2p.GetCurrentSceneManager(), none)))
	{
		p2p.ForceMapUp();
	}
	// End:0x9A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_154__(TheGameState.CurrentDay, 4)))
	{
		C4ErrandFix();
	}
	super.PrepPlayerStartup();
	return;
}
