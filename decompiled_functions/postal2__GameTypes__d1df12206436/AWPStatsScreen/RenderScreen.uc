Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPStatsScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bEnableRender), __NFUN_114__(gamest, none)))
	{
		return;
	}
	useinfo = GetGameSingle();
	newgs = AWGameState(gamest);
	super(P2Screen).RenderScreen(Canvas);
	// End:0xA9
	if(__NFUN_129__(bTest))
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(MsgX, Canvas.ClipX), __NFUN_171__(MsgY, Canvas.ClipY), Message, 0, false, 2);
		bTest = true;
	}
	NearestFourByThree = GetPlayer().GetFourByThreeResolution(Canvas);
	offsetX = __NFUN_172__(__NFUN_175__(Canvas.ClipX, NearestFourByThree), float(2));
	sxl = 0.2000000;
	sxr = 0.7000000;
	CheckStatNum = 0;
	sy = 0.0600000;
	// End:0x11E
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeopleKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.PeopleKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1E8
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ZombiesKilledOverall, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ZombiesKilledOverall)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x2B2
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ZombiesResurrected, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ZombiesResurrected)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x37C
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CopsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CopsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x446
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeopleRoasted, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.PeopleRoasted)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x510
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ElephantsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.ElephantsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x5DA
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DogsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DogsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x6A4
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CatsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x76E
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), FanaticsKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.FanaticsKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x838
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ArmyKilled, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ArmyKilled)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x902
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ShotgunHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.ShotgunHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x9CC
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), RifleHeadShot, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.RifleHeadShot)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xA96
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CatsUsed, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CatsUsed)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xB60
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), LostSledgeInCow, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.LostSledgeInCow)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xC2A
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), LimbsHacked, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.LimbsHacked)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0xCF4
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsLopped, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.HeadsLopped)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1020
	if(__NFUN_129__(GetGameSingle().InClassicMode()))
	{
		// End:0xDD3
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), HeadsBattedOff, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.BaseballHeads)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0xE9D
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), BaliStabs, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.BaliStabs)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
		// End:0xF67
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), ChainsawKills, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(newgs.ChainsawKills)), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x1031
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), MoneySpent, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.MoneySpent)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x10FB
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), PeeTotal, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(__NFUN_171__(0.1000000, float(gamest.PeeTotal)))), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x11CE
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DoorsKicked, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DoorsKicked)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1298
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), TimesArrested, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.TimesArrested)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1362
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DressedAsCop, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DressedAsCop)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x142C
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), DogsTrained, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.DogsTrained)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x14F6
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), CopsLuredByDonuts, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, string(gamest.CopsLuredByDonuts)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x15C0
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), GameMode, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(ustr, GetGameSingle().GameName), classicmode), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1690
	if(__NFUN_154__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), Difficulty, 0, false, 0);
	MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, GetGameSingle().GetDiffName(gamest.GameDifficulty)), 0, false, 0);
	__NFUN_184__(sy, 0.0250000);
	// End:0x1822
	if(__NFUN_123__(DayName, ""))
	{
		// End:0x1774
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), startday, 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_112__(ustr, DayName), 0, false, 0);
		__NFUN_184__(sy, 0.0250000);
	}
	// End:0x1830
	if(__NFUN_122__(URL, ""))
	{
		return;
	}
	// End:0x19E0
	if(__NFUN_129__(gamest.DidPlayerCheat()))
	{
		// End:0x186E
		if(__NFUN_123__(gamest.GetPlayerRankingSpeedRun(), ""))
		{
			MyFont.TextColor = YellowC;
		}
		// End:0x18AC
		if(P2GameInfoSingle(GetPlayer().Level.Game).bStrictTime)
		{
			MyFont.TextColor = GreenC;
		}
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxl, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(TimeElapsed, newgs.GetPlayerRankingSpeedRun()), 0, false, 0);
		MyFont.DrawTextEx(Canvas, NearestFourByThree, __NFUN_174__(offsetX, __NFUN_171__(sxr, NearestFourByThree)), __NFUN_171__(sy, Canvas.ClipY), __NFUN_168__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ustr, newgs.HoursPlayed()), ":"), newgs.MinutesPlayed()), ":"), newgs.SecondsPlayed()), newgs.GetSingleSegmentString()), 0, false, 0);
		MyFont.TextColor = MyFont.default.TextColor;
		__NFUN_184__(sy, 0.0250000);
		// End:0x19D9
		if(__NFUN_154__(StatNum, CheckStatNum))
		{
			return;
		}
		__NFUN_165__(CheckStatNum);
	}
	// End:0x19F1
	if(__NFUN_150__(StatNum, CheckStatNum))
	{
		return;
	}
	__NFUN_165__(CheckStatNum);
	Mods = newgs.GetModList();
	// End:0x1A75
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
	// End:0x1BCB
	if(useinfo.FinallyOver())
	{
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), CheatsNow, 1, false, 2);
	}
	// End:0x1BDC
	if(__NFUN_150__(StatNum, CheckStatNum))
	{
		return;
	}
	// End:0x1C94
	if(__NFUN_130__(useinfo.VerifyGH(), useinfo.SeqTimeVerified()))
	{
		__NFUN_184__(sy, 0.0250000);
		MyFont.TextColor = YellowC;
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.5000000, Canvas.ClipX), __NFUN_171__(sy, Canvas.ClipY), NewItemNow, 1, false, 2);
		MyFont.TextColor = MyFont.default.TextColor;
	}
	return;
}
