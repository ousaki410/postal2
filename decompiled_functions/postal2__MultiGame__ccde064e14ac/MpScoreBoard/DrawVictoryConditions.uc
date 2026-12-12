Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawVictoryConditions'
function DrawVictoryConditions()
{
	local @NULL Canvas;

	// End:0x43
	if(__NFUN_151__(PlayerOwner.GameReplicationInfo.GoalScore, 0))
	{
		Cond1 = __NFUN_168__(ScoreGoalString, string(PlayerOwner.GameReplicationInfo.GoalScore));
	}
	// End:0x11C
	if(__NFUN_132__(bTimeDown, __NFUN_151__(PlayerOwner.GameReplicationInfo.RemainingTime, 0)))
	{
		bTimeDown = true;
		// End:0xA7
		if(__NFUN_152__(PlayerOwner.GameReplicationInfo.RemainingTime, 0))
		{
			Cond2 = __NFUN_168__(RemainingTimeString, "00:00");			
		}
		else
		{
			Minutes = __NFUN_145__(PlayerOwner.GameReplicationInfo.RemainingTime, 60);
			Seconds = int(__NFUN_173__(float(PlayerOwner.GameReplicationInfo.RemainingTime), float(60)));
			Cond2 = __NFUN_112__(__NFUN_112__(__NFUN_168__(RemainingTimeString, TwoDigitString(Minutes)), ":"), TwoDigitString(Seconds));
		}		
	}
	else
	{
		Seconds = PlayerOwner.GameReplicationInfo.ElapsedTime;
		Minutes = __NFUN_145__(Seconds, 60);
		Hours = __NFUN_145__(Minutes, 60);
		Seconds = __NFUN_147__(Seconds, __NFUN_144__(Minutes, 60));
		Minutes = __NFUN_147__(Minutes, __NFUN_144__(Hours, 60));
		Cond2 = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(ElapsedTimeString, TwoDigitString(Hours)), ":"), TwoDigitString(Minutes)), ":"), TwoDigitString(Seconds));
	}
	// End:0x202
	if(__NFUN_151__(PlayerOwner.GameReplicationInfo.MaxLives, 0))
	{
		Cond3 = __NFUN_168__(MaxLivesString, string(PlayerOwner.GameReplicationInfo.MaxLives));
	}
	Str = CombineConditions(CombineConditions(Cond1, Cond2), Cond3);
	Canvas.Style = 1;
	Canvas.bCenter = true;
	Canvas.Font = MyFont.GetFont(3, false, Canvas.ClipX);
	Canvas.DrawColor = GeneralTextColor;
	Canvas.SetPos(0.0000000, Y);
	Canvas.__NFUN_464__(Str, XL, YL);
	// End:0x303
	if(__NFUN_177__(XL, Canvas.ClipX))
	{
		Canvas.Font = MyFont.GetFont(2, false, Canvas.ClipX);
	}
	MyFont.DrawText(Canvas, Str);
	return;
}
