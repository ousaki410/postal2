Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.GetDayName'
function GetDayName()
{
	local string ReturnValue;

	DayDescription = GetCurrentDayBase().Description;
	// End:0x36
	if(IsSecondWeek())
	{
		return DayNames[TheGameState.CurrentDay];		
	}
	else
	{
		i = 0;
		J0x3D:

		// End:0x86 [Loop If]
		if(__NFUN_150__(i, DayNames.Length))
		{
			strcheck = __NFUN_126__(DayDescription, default.DayNames[i]);
			// End:0x7C
			if(__NFUN_153__(strcheck, 0))
			{
				return DayNames[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3D;
		}
	}
	return DayDescription;
	return;
}
