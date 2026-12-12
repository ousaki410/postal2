Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.GetAchievementDescription'
function GetAchievementDescription()
{
	local int i;

	J0x00:
	// End:0x72 [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x2E
		if(Achievements[i].bIgnore)
		{
			__NFUN_165__(i);			
		}
		else
		{
			// End:0x63
			if(__NFUN_130__(Achievements[i].bHidden, __NFUN_129__(Achievements[i].bUnlocked)))
			{
				return HiddenAchievementString;				
			}
			else
			{
				return AchievementsDescription[i];
			}
		}
		// [Loop Continue]
		goto J0x00;
	}
	return "";
	return;
}
