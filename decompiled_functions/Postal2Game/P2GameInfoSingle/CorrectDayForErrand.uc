Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CorrectDayForErrand'
function CorrectDayForErrand()
{
	local string UniqueName;

	Day = 0;
	J0x07:

	// End:0x93 [Loop If]
	if(__NFUN_150__(Day, Days.Length))
	{
		// End:0x89
		if(__NFUN_122__(Days[Day].UniqueName, DayName))
		{
			Errand = Days[Day].FindErrand(UniqueName);
			// End:0x89
			if(__NFUN_153__(Errand, 0))
			{
				// End:0x87
				if(bCheckForCompletion)
				{
					return Days[Day].IsErrandComplete(Errand);
					// [Explicit Continue]
					goto J0x89;
				}
				return true;
			}
		}
		J0x89:

		__NFUN_165__(Day);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}
