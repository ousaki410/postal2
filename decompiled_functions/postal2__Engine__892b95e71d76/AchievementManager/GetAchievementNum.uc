Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.GetAchievementNum'
function GetAchievementNum()
{
	local name AchName;

	i = 0;
	J0x07:

	// End:0x41 [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x37
		if(__NFUN_254__(Achievements[i].APIName, AchName))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
