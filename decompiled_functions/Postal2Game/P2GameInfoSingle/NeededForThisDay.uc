Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.NeededForThisDay'
function NeededForThisDay()
{
	local @NULL CheckA;

	Needed = 0;
	SpecifiedDay = 0;
	GroupString = __NFUN_235__(string(CheckA.Group));
	// End:0xB0
	if(__NFUN_151__(Days.Length, 0))
	{
		DayI = 0;
		J0x3B:

		// End:0xB0 [Loop If]
		if(__NFUN_150__(DayI, Days[TheGameState.CurrentDay].ExcludeDays.Length))
		{
			i = __NFUN_126__(GroupString, Days[TheGameState.CurrentDay].ExcludeDays[DayI]);
			// End:0xA6
			if(__NFUN_153__(i, 0))
			{
				bExcluded = true;
			}
			__NFUN_165__(DayI);
			// [Loop Continue]
			goto J0x3B;
		}
	}
	DayI = 0;
	J0xB7:

	// End:0x125 [Loop If]
	if(__NFUN_150__(DayI, Days.Length))
	{
		i = __NFUN_126__(GroupString, Days[DayI].UniqueName);
		// End:0x11B
		if(__NFUN_153__(i, 0))
		{
			SpecifiedDay = 1;
			// End:0x11B
			if(__NFUN_154__(TheGameState.CurrentDay, DayI))
			{
				Needed = 1;
			}
		}
		__NFUN_165__(DayI);
		// [Loop Continue]
		goto J0xB7;
	}
	// End:0x147
	if(__NFUN_130__(__NFUN_154__(int(SpecifiedDay), 0), __NFUN_129__(bExcluded)))
	{
		Needed = 1;
	}
	return;
}
