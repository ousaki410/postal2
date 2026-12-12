Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ErrandBase.CheckForCompletion'
function CheckForCompletion()
{
	local @NULL Other;

	// End:0x2B7
	if(__NFUN_130__(IsActive(), __NFUN_129__(bCompleted)))
	{
		i = 0;
		J0x1D:

		// End:0x2B7 [Loop If]
		if(__NFUN_150__(i, Goals.Length))
		{
			// End:0x2AD
			if(Goals[i].CheckForCompletion(Other, Another, ActionPawn))
			{
				CompletionTrigger = Goals[i].TriggerOnCompletionTag;
				// End:0xEB
				if(__NFUN_255__(Goals[i].HateClass, 'None'))
				{
					CurGameState.AddHaters(Goals[i].HateClass, Goals[i].HateDesTex, Goals[i].HatePicTex, Goals[i].HateComment);
				}
				// End:0x140
				if(__NFUN_123__(Goals[i].ActivateErrandName, ""))
				{
					P2GameInfoSingle(CurGameState.Level.Game).ActivateErrand(Goals[i].ActivateErrandName);
				}
				// End:0x178
				if(__NFUN_255__(Goals[i].DudeCompletedComment, 'None'))
				{
					DudeCompletedComment = Goals[i].DudeCompletedComment;
				}
				// End:0x22C
				if(__NFUN_255__(Goals[i].UnlockAchievement, 'None'))
				{
					// End:0x22C
					if(__NFUN_155__(int(CurGameState.Level.NetMode), int(NM_DedicatedServer)))
					{
						P2GameInfoSingle(CurGameState.Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2GameInfoSingle(CurGameState.Level.Game).GetPlayer(), Goals[i].UnlockAchievement);
					}
				}
				// End:0x264
				if(__NFUN_123__(Goals[i].SendPlayerURL, ""))
				{
					SendPlayerTo = Goals[i].SendPlayerURL;					
				}
				else
				{
					// End:0x27B
					if(__NFUN_123__(SendPlayerURL, ""))
					{
						SendPlayerTo = SendPlayerURL;
					}
				}
				// End:0x2AB
				if(bCompletionCallsTime)
				{
					CurGameState.TimeStop = CurGameState.Level.GetMillisecondsNow();
				}
				return true;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1D;
		}
	}
	return false;
	return;
}
