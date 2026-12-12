Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.GetAchievement'
function GetAchievement()
{
	local name AchievementName;

	i = 0;
	J0x07:

	// End:0x4D [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x43
		if(__NFUN_254__(Achievements[i].APIName, AchievementName))
		{
			return Achievements[i].bUnlocked;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
