Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.UpdateStatInt'
function UpdateStatInt()
{
	local @NULL Statter;

	i = 0;
	J0x07:

	// End:0x2C8 [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		// End:0x2BE
		if(__NFUN_130__(__NFUN_130__(__NFUN_254__(Stats[i].APIName, StatName), __NFUN_132__(__NFUN_129__(Stats[i].bIncrementOnly), __NFUN_151__(Delta, 0))), __NFUN_129__(Stats[i].bIgnore)))
		{
			AchNum = GetAchievementNum(Stats[i].RelatedAchievementName);
			// End:0x22C
			if(__NFUN_130__(__NFUN_155__(AchNum, -1), IsGrindy(AchNum)))
			{
				Mark1 = int(__NFUN_171__(float(Achievements[AchNum].UnlockValue_int), 0.0100000));
				// End:0xDC
				if(__NFUN_152__(Mark1, 0))
				{
					Mark1 = 1;
				}
				Mark2 = int(__NFUN_171__(float(Achievements[AchNum].UnlockValue_int), 0.5000000));
				Mark3 = int(__NFUN_171__(float(Achievements[AchNum].UnlockValue_int), 0.7500000));
				// End:0x22C
				if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_150__(Stats[i].StatValue_int, Mark1), __NFUN_153__(__NFUN_146__(Stats[i].StatValue_int, Delta), Mark1)), __NFUN_130__(__NFUN_150__(Stats[i].StatValue_int, Mark2), __NFUN_153__(__NFUN_146__(Stats[i].StatValue_int, Delta), Mark2))), __NFUN_130__(__NFUN_150__(Stats[i].StatValue_int, Mark3), __NFUN_153__(__NFUN_146__(Stats[i].StatValue_int, Delta), Mark3))))
				{
					Level.SteamIndicateAchievementProgress(string(Achievements[AchNum].APIName), __NFUN_146__(Stats[i].StatValue_int, Delta), Achievements[AchNum].UnlockValue_int);
					CommentOnGrinding(Statter);
				}
			}
			__NFUN_161__(Stats[i].StatValue_int, Delta);
			StatValues[i].StatValue_int = Stats[i].StatValue_int;
			__NFUN_536__();
			Level.RequestUpdateStatInt(Stats[i].APIName, Stats[i].StatValue_int);
			// End:0x2BE
			if(bUnlockAchievement)
			{
				Level.EvaluateAchievement(Statter, GetRelatedAchievement(StatName));
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
