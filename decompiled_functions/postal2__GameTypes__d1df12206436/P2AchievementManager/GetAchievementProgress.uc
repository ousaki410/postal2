Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.GetAchievementProgress'
function GetAchievementProgress()
{
	local int i;

	J0x00:
	// End:0x15A [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		// End:0x2E
		if(Achievements[i].bIgnore)
		{
			__NFUN_165__(i);			
		}
		else
		{
			// End:0x48
			if(Achievements[i].bUnlocked)
			{
				return "";				
			}
			else
			{
				// End:0x7B
				if(__NFUN_254__(Stats[Achievements[i].ProgressStat].APIName, 'None'))
				{
					return "(LOCKED)";					
				}
				else
				{
					// End:0xE5
					if(__NFUN_154__(int(Stats[Achievements[i].ProgressStat].StatType), int(1)))
					{
						return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("(", string(Stats[Achievements[i].ProgressStat].StatValue_int)), "/"), string(Achievements[i].UnlockValue_int)), ")");						
					}
					else
					{
						// End:0x14F
						if(__NFUN_154__(int(Stats[Achievements[i].ProgressStat].StatType), int(2)))
						{
							return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("(", string(Stats[Achievements[i].ProgressStat].StatValue_float)), "/"), string(Achievements[i].UnlockValue_float)), ")");							
						}
						else
						{
							return "(???)";
						}
					}
				}
			}
		}
		// [Loop Continue]
		goto J0x00;
	}
	return "";
	return;
}
