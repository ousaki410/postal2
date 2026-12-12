Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.CheckForErrandCompletion'
function CheckForErrandCompletion()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(TheGameState, none))
	{
		return false;
	}
	bCompleted = Days[TheGameState.CurrentDay].CheckForErrandCompletion(Other, Another, ActionPawn, bPremature, TheGameState, Errand, CompletionTrigger, SendPlayerURL);
	// End:0x80
	if(__NFUN_130__(__NFUN_122__(SendToURL, ""), __NFUN_123__(SendPlayerURL, "")))
	{
		SendToURL = SendPlayerURL;
	}
	// End:0xDB
	if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 0), __NFUN_154__(Errand, 1)))
	{
		PLGameState(TheGameState).bWiseWangHack = true;
		Days[0].Errands[3].Goals[0] = WiseWangGoalAfterKennel;
	}
	// End:0x136
	if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 0), __NFUN_154__(Errand, 3)))
	{
		PLGameState(TheGameState).bKennelHack = true;
		Days[0].Errands[1].Goals[0] = KennelGoalAfterWiseWang;
	}
	// End:0x1F9
	if(bCompleted)
	{
		__NFUN_165__(TheGameState.ErrandsCompletedToday);
		SaveCompletedErrand(TheGameState.CurrentDay, Errand);
		// End:0x17F
		if(__NFUN_114__(ThisPlayer, none))
		{
			ThisPlayer = GetPlayer();
		}
		// End:0x1D5
		if(__NFUN_129__(IsWeekend()))
		{
			// End:0x1BC
			if(__NFUN_123__(SendToURL, ""))
			{
				bCrossOutErrandDuringLoad = true;
				ErrandCompletedDuringLoad = Errand;
				SendPlayerTo(ThisPlayer, SendToURL);				
			}
			else
			{
				ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);
			}
		}
		CheckForErrandCompletion(ThisPlayer, ThisPlayer, ThisPlayer.Pawn, ThisPlayer, false);
	}
	return bCompleted;
	return;
}
