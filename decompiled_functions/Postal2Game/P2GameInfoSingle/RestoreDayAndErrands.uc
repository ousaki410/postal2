Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.RestoreDayAndErrands'
function RestoreDayAndErrands()
{
	local int i;

	Days[TheGameState.CurrentDay].PostTravelReset();
	i = 0;
	J0x25:

	// End:0x84 [Loop If]
	if(__NFUN_150__(i, Days[TheGameState.CurrentDay].Errands.Length))
	{
		Days[TheGameState.CurrentDay].Errands[i].PostTravelReset();
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x25;
	}
	TheGameState.ErrandsCompletedToday = 0;
	i = 0;
	J0x9B:

	// End:0x146 [Loop If]
	if(__NFUN_150__(i, TheGameState.CompletedErrands.Length))
	{
		Days[TheGameState.CompletedErrands[i].Day].Errands[TheGameState.CompletedErrands[i].Errand].PostTravelSetComplete();
		// End:0x13C
		if(__NFUN_154__(TheGameState.CompletedErrands[i].Day, TheGameState.CurrentDay))
		{
			__NFUN_165__(TheGameState.ErrandsCompletedToday);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x9B;
	}
	i = 0;
	J0x14D:

	// End:0x1B2 [Loop If]
	if(__NFUN_150__(i, TheGameState.ActivatedErrands.Length))
	{
		Days[TheGameState.ActivatedErrands[i].Day].ActivateErrand(TheGameState.ActivatedErrands[i].Errand);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14D;
	}
	i = 0;
	J0x1B9:

	// End:0x21E [Loop If]
	if(__NFUN_150__(i, TheGameState.DeActivatedErrands.Length))
	{
		Days[TheGameState.DeActivatedErrands[i].Day].DeActivateErrand(TheGameState.DeActivatedErrands[i].Errand);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1B9;
	}
	return;
}
