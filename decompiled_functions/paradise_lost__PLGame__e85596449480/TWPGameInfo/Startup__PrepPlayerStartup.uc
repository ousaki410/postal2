Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.Startup.PrepPlayerStartup'
function PrepPlayerStartup()
{
	local @NULL p2p;

	p2p = GetPlayer();
	// End:0x67
	if(IsSecondWeek())
	{
		// End:0x67
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_129__(bTesting)), __NFUN_114__(p2p.GetCurrentSceneManager(), none)))
		{
			p2p.ForceMapUp();
		}
	}
	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), TheGameState.bFirstLevelOfDay), __NFUN_154__(TheGameState.CurrentDay, 4)))
	{
		C4ErrandFix();
	}
	super.PrepPlayerStartup();
	return;
}
