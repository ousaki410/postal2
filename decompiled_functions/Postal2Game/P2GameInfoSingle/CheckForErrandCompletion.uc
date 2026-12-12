Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.CheckForErrandCompletion'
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
	// End:0x143
	if(bCompleted)
	{
		__NFUN_165__(TheGameState.ErrandsCompletedToday);
		SaveCompletedErrand(TheGameState.CurrentDay, Errand);
		// End:0xC9
		if(__NFUN_114__(ThisPlayer, none))
		{
			ThisPlayer = GetPlayer();
		}
		// End:0x11F
		if(__NFUN_129__(IsWeekend()))
		{
			// End:0x106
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
