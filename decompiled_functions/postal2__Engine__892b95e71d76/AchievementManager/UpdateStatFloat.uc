Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.UpdateStatFloat'
function UpdateStatFloat()
{
	local @NULL Statter;

	i = 0;
	J0x07:

	// End:0x2B7 [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		// End:0x2AD
		if(__NFUN_130__(__NFUN_130__(__NFUN_254__(Stats[i].APIName, StatName), __NFUN_132__(__NFUN_129__(Stats[i].bIncrementOnly), __NFUN_177__(Delta, float(0)))), __NFUN_129__(Stats[i].bIgnore)))
		{
			AchNum = GetAchievementNum(Stats[i].RelatedAchievementName);
			// End:0x21B
			if(IsGrindy(AchNum))
			{
				Mark1 = __NFUN_171__(Achievements[AchNum].UnlockValue_float, 0.0100000);
				// End:0xCF
				if(__NFUN_178__(Mark1, float(1)))
				{
					Mark1 = 1.0000000;
				}
				Mark2 = __NFUN_171__(Achievements[AchNum].UnlockValue_float, 0.5000000);
				Mark3 = __NFUN_171__(Achievements[AchNum].UnlockValue_float, 0.7500000);
				// End:0x21B
				if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_176__(Stats[i].StatValue_float, Mark1), __NFUN_179__(__NFUN_174__(Stats[i].StatValue_float, Delta), Mark1)), __NFUN_130__(__NFUN_176__(Stats[i].StatValue_float, Mark2), __NFUN_179__(__NFUN_174__(Stats[i].StatValue_float, Delta), Mark2))), __NFUN_130__(__NFUN_176__(Stats[i].StatValue_float, Mark3), __NFUN_179__(__NFUN_174__(Stats[i].StatValue_float, Delta), Mark3))))
				{
					Level.SteamIndicateAchievementProgress(string(Achievements[AchNum].APIName), int(__NFUN_174__(Stats[i].StatValue_float, Delta)), int(Achievements[AchNum].UnlockValue_float));
					CommentOnGrinding(Statter);
				}
			}
			__NFUN_184__(Stats[i].StatValue_float, Delta);
			StatValues[i].StatValue_float = Stats[i].StatValue_float;
			__NFUN_536__();
			Level.RequestUpdateStatFloat(Stats[i].APIName, Stats[i].StatValue_float);
			// End:0x2AD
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
