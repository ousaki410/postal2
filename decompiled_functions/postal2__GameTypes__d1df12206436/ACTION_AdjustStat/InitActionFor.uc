Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ACTION_AdjustStat.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xC7
	if(__NFUN_155__(int(C.Level.NetMode), int(NM_DedicatedServer)))
	{
		OurPlayer = GetPlayer(C);
		AM = OurPlayer.GetEntryLevel().GetAchievementManager();
		// End:0xC5
		if(__NFUN_119__(AM, none))
		{
			// End:0x8F
			if(__NFUN_155__(Delta_int, 0))
			{
				AM.UpdateStatInt(OurPlayer, StatAPIName, Delta_int, bUnlockRelatedAchievement);				
			}
			else
			{
				// End:0xC0
				if(__NFUN_181__(Delta_float, float(0)))
				{
					AM.UpdateStatFloat(OurPlayer, StatAPIName, Delta_float, bUnlockRelatedAchievement);
				}
			}
			return true;			
		}
		else
		{
			return false;
		}
	}
	return false;
	return;
}
