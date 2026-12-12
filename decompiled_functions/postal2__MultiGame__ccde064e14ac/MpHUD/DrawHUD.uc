Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawHUD'
simulated function DrawHUD()
{
	local @NULL Canvas;

	HUDSetup(Canvas);
	bPlayersSorted = false;
	// End:0x3E
	if(__NFUN_119__(MpScoreBoard(ScoreBoard), none))
	{
		bPlayersSorted = MpScoreBoard(ScoreBoard).UpdateGRI();
	}
	// End:0x85
	if(IsMatchIntroRunning())
	{
		// End:0x77
		if(__NFUN_130__(bShowScores, bPlayersSorted))
		{
			MpScoreBoard(ScoreBoard).DrawScoreboard(Canvas);			
		}
		else
		{
			UpdateMatchIntro(Canvas);
		}		
	}
	else
	{
		// End:0x2E9
		if(__NFUN_130__(__NFUN_129__(bHideHUD), __NFUN_119__(PawnOwnerPRI, none)))
		{
			// End:0xFA
			if(__NFUN_130__(bShowScores, bPlayersSorted))
			{
				MpScoreBoard(ScoreBoard).DrawScoreboard(Canvas);
				// End:0xF7
				if(__NFUN_130__(__NFUN_129__(PawnOwnerPRI.bIsSpectator), __NFUN_119__(PawnOwner, none)))
				{
					DrawPlayerStatus(Canvas, true);
				}				
			}
			else
			{
				// End:0x1A9
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(PlayerOwner.ViewTarget), none), __NFUN_119__(Pawn(PlayerOwner.ViewTarget), PlayerOwner.Pawn)), __NFUN_119__(Pawn(PlayerOwner.ViewTarget).PlayerReplicationInfo, none)))
				{
					DrawViewFrom(Canvas, Pawn(PlayerOwner.ViewTarget).PlayerReplicationInfo, __NFUN_171__(MpScoreBoard(ScoreBoard).MatchStatusPY, Canvas.ClipY));
				}
				DrawLocalMessages(Canvas);
				DrawPawnTrackers(Canvas);
				// End:0x21F
				if(__NFUN_129__(PawnOwnerPRI.bIsSpectator))
				{
					// End:0x1E9
					if(__NFUN_119__(PawnOwner, none))
					{
						DrawPlayerStatus(Canvas);
					}
					// End:0x1FF
					if(__NFUN_129__(bHideOwnScore))
					{
						DrawOwnScore(Canvas);
					}
					DrawMatchScore(Canvas, __NFUN_171__(MatchScorePY, Canvas.ClipY));
				}
				// End:0x259
				if(__NFUN_130__(__NFUN_177__(Canvas.ClipY, float(320)), TraceIdentity(Canvas)))
				{
					DrawIdentityInfo(Canvas, IdentityTarget);
				}
				NotifyRemainingTime();
				// End:0x2E9
				if(__NFUN_119__(MpScoreBoard(ScoreBoard), none))
				{
					MpScoreBoard(ScoreBoard).DrawMatchStatus(Canvas, __NFUN_171__(MpScoreBoard(ScoreBoard).MatchStatusPY, Canvas.ClipY), true);
					MpScoreBoard(ScoreBoard).DrawMatchHint(Canvas, __NFUN_171__(MpScoreBoard(ScoreBoard).MatchHintPY, Canvas.ClipY), true);
				}
			}
		}
	}
	return;
}
