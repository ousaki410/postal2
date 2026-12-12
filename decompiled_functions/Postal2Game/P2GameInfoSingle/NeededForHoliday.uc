Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.NeededForHoliday'
function NeededForHoliday()
{
	local @NULL CheckA;

	GroupString = __NFUN_235__(string(CheckA.Group));
	Needed = 1;
	i = 0;
	J0x27:

	// End:0x87 [Loop If]
	if(__NFUN_150__(i, Holidays.Length))
	{
		// End:0x7D
		if(__NFUN_153__(__NFUN_126__(GroupString, __NFUN_235__(string(Holidays[i].HolidayName))), 0))
		{
			// End:0x7D
			if(__NFUN_129__(IsHoliday(Holidays[i].HolidayName)))
			{
				Needed = 0;
				return;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x27;
	}
	return;
}
