Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LevelInfo.RequestStats'
final function RequestStats()
{
	// End:0x35
	if(__NFUN_130__(__NFUN_119__(AchievementManager, none), __NFUN_129__(bStatsValid)))
	{
		// End:0x2C
		if(__NFUN_129__(IsSteamBuild()))
		{
			SteamStatsReady();			
		}
		else
		{
			SteamRequestStats();
		}		
	}
	else
	{
		__NFUN_232__("TRIED TO DOWNLOAD STEAM ACHIEVEMENTS WHEN NOT READY!!!");
	}
	return;
}
