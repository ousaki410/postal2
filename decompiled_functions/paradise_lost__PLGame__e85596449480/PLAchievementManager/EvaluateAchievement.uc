Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLAchievementManager.EvaluateAchievement'
function EvaluateAchievement()
{
	local @NULL Achiever;

	// End:0x82
	if(__NFUN_254__(AchievementName, 'PetitionKill'))
	{
		// End:0x82
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(TWPGameInfo(Achiever.Level.Game), none), TWPGameInfo(Achiever.Level.Game).IsSecondWeek()), __NFUN_119__(PLGameInfo(Achiever.Level.Game), none)))
		{
			return false;
		}
	}
	return super.EvaluateAchievement(Achiever, AchievementName, bDisplayInConsole);
	return;
}
