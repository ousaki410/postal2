Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawOwnScore'
simulated function DrawOwnScore()
{
	local @NULL Canvas;

	// End:0x0D
	if(__NFUN_114__(PawnOwnerPRI, none))
	{
		return;
	}
	Canvas.DrawColor = WhiteColor;
	Canvas.DrawColor.A = 128;
	Canvas.Style = 1;
	Canvas.bCenter = false;
	X = __NFUN_171__(OwnScoreWindowPX, Canvas.ClipX);
	Y = __NFUN_171__(OwnScoreWindowPY, Canvas.ClipY);
	W = __NFUN_171__(OwnScoreWindowPW, Canvas.ClipX);
	Scale = __NFUN_172__(W, float(ScoreWindow.USize));
	H = __NFUN_171__(float(ScoreWindow.VSize), Scale);
	Canvas.SetPos(X, Y);
	Canvas.DrawIcon(ScoreWindow, Scale);
	Y = __NFUN_171__(OwnScoreInfoPY, Canvas.ClipY);
	// End:0x30D
	if(bPlayersSorted)
	{
		Canvas.Font = MyFont.GetFont(1, false, Canvas.ClipX);
		Value = MpPlayerReplicationInfo(PawnOwnerPRI).Ranking;
		// End:0x1D4
		if(__NFUN_155__(Value, PrevRanking))
		{
			bBlinkRanking = true;
			RankingBlinkExpiration = __NFUN_174__(Level.TimeSeconds, RankingBlinkDuration);
			BlinkVal = 1.0000000;
			BlinkDir = -2.0000000;
			PrevRanking = Value;
		}
		// End:0x1F4
		if(__NFUN_176__(RankingBlinkExpiration, Level.TimeSeconds))
		{
			bBlinkRanking = false;
		}
		Str = GetRankingString(Value);
		Canvas.__NFUN_464__(Str, XL, YL);
		Canvas.SetPos(__NFUN_175__(__NFUN_174__(X, __NFUN_171__(OwnScoreRankPX, W)), __NFUN_172__(XL, float(2))), __NFUN_175__(Y, __NFUN_172__(YL, float(2))));
		// End:0x2C1
		if(bBlinkRanking)
		{
			Canvas.Style = 3;
			Canvas.DrawColor = __NFUN_552__(MyFont.TextColor, BlinkVal);
			MyFont.DrawText(Canvas, Str, BlinkVal);			
		}
		else
		{
			Canvas.DrawColor = MyFont.TextColor;
			Canvas.Style = 1;
			MyFont.DrawText(Canvas, Str, 1.0000000);
		}
	}
	return;
}
