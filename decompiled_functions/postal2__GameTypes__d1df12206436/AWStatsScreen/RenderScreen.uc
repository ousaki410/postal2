Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWStatsScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	newgs = AWGameState(gamest);
	// End:0x2A
	if(__NFUN_132__(__NFUN_129__(bEnableRender), __NFUN_114__(newgs, none)))
	{
		return;
	}
	// End:0x39
	if(bMPupdate)
	{
		DoMPupdate();
	}
	super(P2Screen).RenderScreen(Canvas);
	// End:0xAC
	if(__NFUN_129__(bTest))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(MsgX, Canvas.ClipX), __NFUN_171__(MsgY, Canvas.ClipY), Message, 0, false, 2);
		bTest = true;
	}
	useinfo = GetGameSingle();
	NearestFourByThree = GetPlayer().GetFourByThreeResolution(Canvas);
	offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
	sxl = 0.2000000;
	sxr = 0.7000000;
	CheckStatNum = 0;
	sy = 0.0600000;
	// End:0x12D
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeopleKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.PeopleKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1F7
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ZombiesKilledOverall, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ZombiesKilledOverall)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x2C1
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	// End:0x459
	if(__NFUN_155__(newgs.BryanSurvived, 0))
	{
		// End:0x3BB
		if(bMP1)
		{
			MyFont.TextColor = YellowC;
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(BryanSurvived, NewC1), 0, false, 0);
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, YesStr), 0, false, 0);
			MyFont.TextColor = MyFont.default.TextColor;			
		}
		else
		{
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), BryanSurvived, 0, false, 0);
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, YesStr), 0, false, 0);
		}		
	}
	else
	{
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), BryanSurvived, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, NoStr), 0, false, 0);
	}
	__NFUN_184__(sy, 0.0250000);
	// End:0x511
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), FanaticsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.FanaticsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x5DB
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ArmyKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ArmyKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x6A5
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), LostSledgeInCow, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.LostSledgeInCow)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x76F
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	// End:0x907
	if(__NFUN_155__(newgs.KillElephantsScythe, 0))
	{
		// End:0x869
		if(bMP2)
		{
			MyFont.TextColor = YellowC;
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(KillElephantsScythe, NewC2), 0, false, 0);
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, YesStr), 0, false, 0);
			MyFont.TextColor = MyFont.default.TextColor;			
		}
		else
		{
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), KillElephantsScythe, 0, false, 0);
			MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, YesStr), 0, false, 0);
		}		
	}
	else
	{
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), KillElephantsScythe, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, NoStr), 0, false, 0);
	}
	__NFUN_184__(sy, 0.0250000);
	// End:0x9BF
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), RifleHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.RifleHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xA89
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ShotgunHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ShotgunHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xB53
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsUsed, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.CatsUsed)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xC1D
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.CatsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xCE7
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeeTotal, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(__NFUN_171__(0.1000000, float(newgs.PeeTotal)))), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xDBA
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), LimbsHacked, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.LimbsHacked)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xE84
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsLopped, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.HeadsLopped)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x11B0
	if(__NFUN_129__(GetGameSingle().InClassicMode()))
	{
		// End:0xF63
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsBattedOff, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.BaseballHeads)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0x102D
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), BaliStabs, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.BaliStabs)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0x10F7
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ChainsawKills, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ChainsawKills)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x11C1
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	// End:0x12C8
	if(__NFUN_130__(__NFUN_151__(newgs.ZombiesResurrected, 0), bMP3))
	{
		MyFont.TextColor = YellowC;
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ZombiesResurrected, NewC3), 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ZombiesResurrected)), 0, false, 0);
		MyFont.TextColor = MyFont.default.TextColor;		
	}
	else
	{
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ZombiesResurrected, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ZombiesResurrected)), 0, false, 0);
	}
	__NFUN_184__(sy, 0.0250000);
	// End:0x138B
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), GameMode, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(ustr, GetGameSingle().GameName), classicmode), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x145B
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), Difficulty, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, GetGameSingle().GetDiffName(gamest.GameDifficulty)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x15ED
	if(__NFUN_123__(DayName, ""))
	{
		// End:0x153F
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), startday, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, DayName), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x15FB
	if(__NFUN_122__(URL, ""))
	{
		return;
	}
	// End:0x1753
	if(__NFUN_129__(gamest.DidPlayerCheat()))
	{
		// End:0x164D
		if(P2GameInfoSingle(GetPlayer().Level.Game).bStrictTime)
		{
			MyFont.TextColor = GreenC;
		}
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), TimeElapsed, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ustr, newgs.HoursPlayed()), ":"), newgs.MinutesPlayed()), ":"), newgs.SecondsPlayed()), newgs.GetSingleSegmentString()), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0x174C
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
	}
	// End:0x1764
	if(__NFUN_150__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	Mods = newgs.GetModList();
	// End:0x17E8
	if(__NFUN_123__(Mods, ""))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(ModsUsed, Mods), 0, false, 2);
	}
	__NFUN_184__(sy, 0.0250000);
	__NFUN_184__(sy, 0.0250000);
	MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), Ranking, 2, false, 2);
	__NFUN_184__(sy, 0.0250000);
	MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, PlayerRank), 3, false, 2);
	__NFUN_184__(sy, 0.0250000);
	__NFUN_184__(sy, 0.0250000);
	// End:0x193E
	if(useinfo.FinallyOver())
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), CheatsNow, 1, false, 2);
	}
	// End:0x194F
	if(__NFUN_150__(StatNum, CheckStatNum))
	{
		return;
	}
	// End:0x1A07
	if(__NFUN_130__(useinfo.VerifyGH(), useinfo.SeqTimeVerified()))
	{
		__NFUN_184__(sy, 0.0250000);
		MyFont.TextColor = YellowC;
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), NewItemNow, 1, false, 2);
		MyFont.TextColor = MyFont.default.TextColor;
	}
	return;
}
