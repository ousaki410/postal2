Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.GetDayName'
function GetDayName()
{
	local string ReturnValue;

	DayDescription = GetCurrentDayBase().Description;
	i = 0;
	J0x1C:

	// End:0x65 [Loop If]
	if(__NFUN_150__(i, DayNames.Length))
	{
		strcheck = __NFUN_126__(DayDescription, DayNames[i]);
		// End:0x5B
		if(__NFUN_153__(strcheck, 0))
		{
			return DayNames[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1C;
	}
	return DayDescription;
	return;
}
