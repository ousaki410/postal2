Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.LevelInfo.LockAchievement'
final function LockAchievement()
{
	local name AchievementName;

	// End:0x53
	if(__NFUN_114__(AchievementManager, none))
	{
		__NFUN_232__("Tried to call EvaluateAchievement with no AchievementManager!!!");
		return false;		
	}
	else
	{
		// End:0x6C
		if(IsSteamBuild())
		{
			SteamLockAchievement(string(AchievementName));			
		}
		else
		{
			AchievementManager.LockAchievement(AchievementName);
		}
		return true;
	}
	return;
}
