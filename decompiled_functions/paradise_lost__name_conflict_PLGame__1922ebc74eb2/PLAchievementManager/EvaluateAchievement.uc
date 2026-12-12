Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLAchievementManager.EvaluateAchievement'
function EvaluateAchievement()
{
	local @NULL Achiever;

	// End:0x11
	if(__NFUN_254__(AchievementName, 'PetitionKill'))
	{
		return false;
	}
	return super.EvaluateAchievement(Achiever, AchievementName, bDisplayInConsole);
	return;
}
