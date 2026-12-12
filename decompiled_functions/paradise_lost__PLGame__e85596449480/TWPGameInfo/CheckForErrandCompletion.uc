Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.CheckForErrandCompletion'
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
	// End:0xDD
	if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), __NFUN_154__(Errand, 1)))
	{
		PLGameState(TheGameState).bWiseWangHack = true;
		Days[7].Errands[3].Goals[0] = WiseWangGoalAfterKennel;
	}
	// End:0x13A
	if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), __NFUN_154__(Errand, 3)))
	{
		PLGameState(TheGameState).bKennelHack = true;
		Days[7].Errands[1].Goals[0] = KennelGoalAfterWiseWang;
	}
	// End:0x1FD
	if(bCompleted)
	{
		__NFUN_165__(TheGameState.ErrandsCompletedToday);
		SaveCompletedErrand(TheGameState.CurrentDay, Errand);
		// End:0x183
		if(__NFUN_114__(ThisPlayer, none))
		{
			ThisPlayer = GetPlayer();
		}
		// End:0x1D9
		if(__NFUN_129__(IsWeekend()))
		{
			// End:0x1C0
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
