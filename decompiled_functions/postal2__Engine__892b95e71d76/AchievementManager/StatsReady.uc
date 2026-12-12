Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AchievementManager.StatsReady'
event StatsReady()
{
	local int i;

	StatValues.Length = Stats.Length;
	AchievementValues.Length = Achievements.Length;
	__NFUN_536__();
	i = 0;
	J0x24:

	// End:0x198 [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		// End:0x18E
		if(__NFUN_129__(Stats[i].bIgnore))
		{
			// End:0xFA
			if(__NFUN_154__(int(Stats[i].StatType), int(1)))
			{
				// End:0xAA
				if(Level.IsSteamBuild())
				{
					Stats[i].StatValue_int = Level.RequestSteamStatInt(Stats[i].APIName);					
				}
				else
				{
					Stats[i].StatValue_int = StatValues[i].StatValue_int;
				}
				debuglog(__NFUN_168__(string(Stats[i].APIName), string(Stats[i].StatValue_int)));
				// [Explicit Continue]
				goto J0x18E;
			}
			// End:0x141
			if(Level.IsSteamBuild())
			{
				Stats[i].StatValue_float = float(Level.RequestSteamStatFloat(Stats[i].APIName));				
			}
			else
			{
				Stats[i].StatValue_float = StatValues[i].StatValue_float;
			}
			debuglog(__NFUN_168__(string(Stats[i].APIName), string(Stats[i].StatValue_float)));
		}
		J0x18E:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x24;
	}
	i = 0;
	J0x19F:

	// End:0x265 [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x25B
		if(__NFUN_129__(Achievements[i].bIgnore))
		{
			// End:0x20B
			if(Level.IsSteamBuild())
			{
				Achievements[i].bUnlocked = Level.RequestAchievementStatus(Achievements[i].APIName);				
			}
			else
			{
				Achievements[i].bUnlocked = AchievementValues[i].bUnlocked;
			}
			debuglog(__NFUN_168__(string(Achievements[i].APIName), string(Achievements[i].bUnlocked)));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x19F;
	}
	return;
}
