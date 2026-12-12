Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.StatsScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bEnableRender), __NFUN_114__(gamest, none)))
	{
		return;
	}
	super.RenderScreen(Canvas);
	// End:0x8D
	if(__NFUN_129__(bTest))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(MsgX, Canvas.ClipX), __NFUN_171__(MsgY, Canvas.ClipY), Message, 0, false, 2);
		bTest = true;
	}
	NearestFourByThree = GetPlayer().GetFourByThreeResolution(Canvas);
	offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
	sxl = 0.2000000;
	sxr = 0.7000000;
	sy = 0.0600000;
	CheckStatNum = 0;
	// End:0x102
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeopleKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.PeopleKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1CC
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CopsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CopsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x296
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeopleRoasted, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.PeopleRoasted)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x360
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ElephantsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.ElephantsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x42A
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DogsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DogsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x4F4
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CatsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x5BE
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PistolHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.PistolHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x688
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ShotgunHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.ShotgunHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x752
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), RifleHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.RifleHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x81C
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsUsed, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CatsUsed)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x8E6
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), MoneySpent, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.MoneySpent)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x9B0
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeeTotal, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(__NFUN_171__(0.1000000, float(gamest.PeeTotal)))), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xA83
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), LimbsHacked, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.LimbsHacked)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xB4D
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsLopped, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.HeadsLopped)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xE79
	if(__NFUN_129__(GetGameSingle().InClassicMode()))
	{
		// End:0xC2C
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsBattedOff, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.BaseballHeads)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0xCF6
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), BaliStabs, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.BaliStabs)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0xDC0
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ChainsawKills, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.ChainsawKills)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0xE8A
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DoorsKicked, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DoorsKicked)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xF54
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), TimesArrested, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.TimesArrested)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x101E
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DressedAsCop, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DressedAsCop)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x10E8
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DogsTrained, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DogsTrained)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x11B2
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CopsLuredByDonuts, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CopsLuredByDonuts)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x127C
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), GameMode, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(ustr, GetGameSingle().GameName), classicmode), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x134C
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), Difficulty, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, GetGameSingle().GetDiffName(gamest.GameDifficulty)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x14DE
	if(__NFUN_123__(DayName, ""))
	{
		// End:0x1430
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), startday, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, DayName), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x14EC
	if(__NFUN_122__(URL, ""))
	{
		return;
	}
	// End:0x15D4
	if(__NFUN_151__(gamest.CheatCodesUsed, 0))
	{
		// End:0x1511
		if(__NFUN_150__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CheatsUsed, 0, false, 0, PinkC);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CheatCodesUsed)), 0, false, 0, PinkC);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x1784
	if(__NFUN_129__(gamest.DidPlayerCheat()))
	{
		// End:0x1612
		if(__NFUN_123__(gamest.GetPlayerRankingSpeedRun(), ""))
		{
			MyFont.TextColor = YellowC;
		}
		// End:0x1650
		if(P2GameInfoSingle(GetPlayer().Level.Game).bStrictTime)
		{
			MyFont.TextColor = GreenC;
		}
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(TimeElapsed, gamest.GetPlayerRankingSpeedRun()), 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ustr, gamest.HoursPlayed()), ":"), gamest.MinutesPlayed()), ":"), gamest.SecondsPlayed()), gamest.GetSingleSegmentString()), 0, false, 0);
		MyFont.TextColor = MyFont.default.TextColor;
		__NFUN_184__(sy, 0.0250000);
		// End:0x177D
		if(__NFUN_150__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
	}
	// End:0x1795
	if(__NFUN_150__(StatNum, CheckStatNum))
	{
		return;
	}
	Mods = gamest.GetModList();
	// End:0x1812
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
	// End:0x1969
	if(GetGameSingle().FinallyOver())
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), CheatsNow, 1, false, 2);
	}
	return;
}
