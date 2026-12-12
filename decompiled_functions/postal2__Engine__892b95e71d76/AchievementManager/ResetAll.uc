Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.ResetAll'
function ResetAll()
{
	local name OnlyThis;

	// End:0x22
	if(__NFUN_254__(OnlyThis, 'None'))
	{
		Level.SteamResetStats(true);		
	}
	else
	{
		Level.LockAchievement(OnlyThis);
	}
	StatValues.Length = Stats.Length;
	AchievementValues.Length = Achievements.Length;
	i = 0;
	J0x57:

	// End:0x313 [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		// End:0x309
		if(__NFUN_132__(__NFUN_254__(OnlyThis, 'None'), __NFUN_254__(Stats[i].APIName, OnlyThis)))
		{
			Stats[i].StatType = default.Stats[i].StatType;
			Stats[i].APIName = default.Stats[i].APIName;
			Stats[i].bIncrementOnly = default.Stats[i].bIncrementOnly;
			Stats[i].MaxChange_int = default.Stats[i].MaxChange_int;
			Stats[i].MaxChange_float = default.Stats[i].MaxChange_float;
			Stats[i].MinValue_int = default.Stats[i].MinValue_int;
			Stats[i].MinValue_float = default.Stats[i].MinValue_float;
			Stats[i].MaxValue_int = default.Stats[i].MaxValue_int;
			Stats[i].MaxValue_float = default.Stats[i].MaxValue_float;
			Stats[i].DefaultValue_int = default.Stats[i].DefaultValue_int;
			Stats[i].DefaultValue_float = default.Stats[i].DefaultValue_float;
			Stats[i].DisplayName = default.Stats[i].DisplayName;
			Stats[i].Window = default.Stats[i].Window;
			Stats[i].StatValue_int = Stats[i].DefaultValue_int;
			Stats[i].StatValue_float = Stats[i].DefaultValue_float;
			Stats[i].bIgnore = default.Stats[i].bIgnore;
			Stats[i].RelatedAchievementName = default.Stats[i].RelatedAchievementName;
			StatValues[i].StatValue_int = Stats[i].StatValue_int;
			StatValues[i].StatValue_float = Stats[i].StatValue_float;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x57;
	}
	i = 0;
	J0x31A:

	// End:0x4E7 [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x4DD
		if(__NFUN_132__(__NFUN_254__(OnlyThis, 'None'), __NFUN_254__(Achievements[i].APIName, OnlyThis)))
		{
			Achievements[i].APIName = default.Achievements[i].APIName;
			Achievements[i].ProgressStat = default.Achievements[i].ProgressStat;
			Achievements[i].UnlockValue_int = default.Achievements[i].UnlockValue_int;
			Achievements[i].UnlockValue_float = default.Achievements[i].UnlockValue_float;
			AchievementsDisplayName[i] = default.AchievementsDisplayName[i];
			AchievementsDescription[i] = default.AchievementsDescription[i];
			Achievements[i].bHidden = default.Achievements[i].bHidden;
			Achievements[i].bUnlocked = false;
			Achievements[i].bIgnore = default.Achievements[i].bIgnore;
			Achievements[i].bGrindy = default.Achievements[i].bGrindy;
			AchievementValues[i].bUnlocked = Achievements[i].bUnlocked;
			// End:0x4DD
			if(__NFUN_151__(Achievements[i].ProgressStat, 0))
			{
				ResetAll(Stats[Achievements[i].ProgressStat].APIName);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x31A;
	}
	__NFUN_536__();
	return;
}
