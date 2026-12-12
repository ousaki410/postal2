Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LevelInfo.RequestAchievementStatus'
final function RequestAchievementStatus()
{
	local name AchievementName;

	// End:0x47
	if(__NFUN_129__(bStatsValid))
	{
		__NFUN_232__("TRIED TO GET ACHIEVEMENT STATUS WITH INVALID STATS!!!");		
	}
	else
	{
		// End:0x61
		if(IsSteamBuild())
		{
			return SteamGetAchievement(string(AchievementName));			
		}
		else
		{
			return AchievementManager.GetAchievement(AchievementName);
		}
	}
	return;
}
