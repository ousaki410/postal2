Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetThisErrandComplete'
exec function SetThisErrandComplete()
{
	local string UniqueName;

	// End:0x43
	if(TheGameState.bStartDayPostTravel)
	{
		__NFUN_231__(__NFUN_112__("SetThisErrandComplete() UniqueName=", UniqueName));		
	}
	else
	{
		// End:0x5A
		if(__NFUN_129__(GetPlayer().DebugEnabled()))
		{
			return;
		}
		__NFUN_231__(__NFUN_112__("CHEAT: SetThisErrandComplete() UniqueName=", UniqueName));
	}
	FindErrand(UniqueName, DayI, ErrandI);
	// End:0x187
	if(__NFUN_130__(__NFUN_153__(DayI, 0), __NFUN_153__(ErrandI, 0)))
	{
		// End:0x145
		if(__NFUN_129__(Days[DayI].IsErrandComplete(ErrandI)))
		{
			Days[DayI].Errands[ErrandI].ForceCompletion(TheGameState, GetPlayer());
			SaveCompletedErrand(DayI, ErrandI);
			// End:0x142
			if(__NFUN_154__(DayI, TheGameState.CurrentDay))
			{
				__NFUN_165__(TheGameState.ErrandsCompletedToday);
			}			
		}
		else
		{
			__NFUN_231__("SetThisErrandComplete(): errand already complete -- ignored");
		}		
	}
	else
	{
		__NFUN_231__("SetThisErrandComplete(): errand not found -- ignored");
	}
	return;
}
