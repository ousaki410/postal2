Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamIntro.Run'
function Run()
{
	local @NULL Canvas;

	super.Run(Canvas);
	Y = __NFUN_171__(MatchScorePY, Canvas.ClipY);
	InRangeTime(MatchScoreTime1, MatchScoreTime2, SubPercent);
	// End:0x73
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		MyScoreboard.DrawMatchScore(Canvas, SlideUpTo(Canvas, Y, SubPercent));
	}
	// End:0x8C
	if(IsAtTime(MatchScoreTime2))
	{
		DoPlaySound(MetalSound);
	}
	InRangeTime(MatchScoreTime2, MatchScoreTime3, SubPercent);
	// End:0xD9
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		MyScoreboard.DrawMatchScore(Canvas, Shake(Canvas, Y, SubPercent));
	}
	Y = __NFUN_174__(__NFUN_171__(TeamLogoPY, Canvas.ClipY), __NFUN_171__(TeamLogoPH, Canvas.ClipY));
	InRangeTime(Team1LogoTime1, Team1LogoTime2, SubPercent);
	// End:0x150
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawTeamLogo(Canvas, 0, SlideUpTo(Canvas, Y, SubPercent));
	}
	// End:0x169
	if(IsAtTime(Team1LogoTime2))
	{
		DoPlaySound(MetalSound);
	}
	InRangeTime(Team1LogoTime2, Team1LogoTime3, SubPercent);
	// End:0x1AE
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawTeamLogo(Canvas, 0, Shake(Canvas, Y, SubPercent));
	}
	InRangeTime(Team2LogoTime1, Team2LogoTime2, SubPercent);
	// End:0x1F3
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawTeamLogo(Canvas, 1, SlideUpTo(Canvas, Y, SubPercent));
	}
	// End:0x20C
	if(IsAtTime(Team2LogoTime2))
	{
		DoPlaySound(MetalSound);
	}
	InRangeTime(Team2LogoTime2, Team2LogoTime3, SubPercent);
	// End:0x251
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawTeamLogo(Canvas, 1, Shake(Canvas, Y, SubPercent));
	}
	Y = __NFUN_171__(PlayerTeamPY, Canvas.ClipY);
	InRangeTime(PlayerTeamTime1, PlayerTeamTime2, SubPercent);
	// End:0x2B0
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawPlayerTeam(Canvas, SlideUpTo(Canvas, Y, SubPercent));
	}
	InRangeTime(PlayerTeamTime2, PlayerTeamTime3, SubPercent);
	// End:0x2F4
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		DrawPlayerTeam(Canvas, Shake(Canvas, Y, SubPercent));
	}
	// End:0x441
	if(__NFUN_130__(__NFUN_119__(MPGameReplicationInfo(PlayerController(Owner).GameReplicationInfo), none), MPGameReplicationInfo(PlayerController(Owner).GameReplicationInfo).bGrudgeMatch))
	{
		GrudgeAdjust = 0.0000000;
		InRangeTime(GrudgeTime1, GrudgeTime2, SubPercent);
		// End:0x39E
		if(__NFUN_177__(SubPercent, 0.0000000))
		{
			GrudgeHeight = DrawGrudgeMatch(Canvas, SlideDownTo(Canvas, __NFUN_171__(GrudgeMatchPY, Canvas.ClipY), SubPercent));
		}
		// End:0x3B7
		if(IsAtTime(GrudgeTime1))
		{
			DoPlaySound(ExplosionSound);
		}
		InRangeTime(GrudgeTime2, GrudgeTime3, SubPercent);
		// End:0x411
		if(__NFUN_177__(SubPercent, 0.0000000))
		{
			GrudgeHeight = DrawGrudgeMatch(Canvas, Shake(Canvas, __NFUN_171__(GrudgeMatchPY, Canvas.ClipY), SubPercent));
		}
		// End:0x43E
		if(IsAtTime(GrudgeSoundTime))
		{
			DoPlaySound(MpPlayer(Owner).CustomizeAnnouncer(GrudgeSound));
		}		
	}
	else
	{
		GrudgeAdjust = GrudgeTotalTime;
		GrudgeHeight = 0.0000000;
	}
	InRangeTime(__NFUN_175__(MatchTime1, GrudgeAdjust), __NFUN_175__(MatchTime2, GrudgeAdjust), SubPercent);
	// End:0x4E0
	if(__NFUN_177__(SubPercent, 0.0000000))
	{
		MyScoreboard.DrawMatchTitle(Canvas, SlideDownTo(Canvas, __NFUN_171__(MyScoreboard.MatchTitlePY, Canvas.ClipY), SubPercent));
		// End:0x4E0
		if(__NFUN_179__(SubPercent, 1.0000000))
		{
			JumpToEnd();
		}
	}
	// End:0x521
	if(__NFUN_179__(Percent, 1.0000000))
	{
		MyScoreboard.DrawMatchStatus(Canvas, __NFUN_174__(__NFUN_171__(PressFirePY, Canvas.ClipY), GrudgeHeight), false, true);
	}
	return;
}
