Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.RenderOverlays'
event RenderOverlays()
{
	local @NULL Canvas;

	// End:0xAAF
	if(__NFUN_130__(__NFUN_119__(TheGameState, none), TheGameState.bShowGameInfo))
	{
		super.RenderOverlays(Canvas);
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("P2GameInfoSingle (class = ", string(Class)), ")"));
		DrawTextDebug(Canvas, __NFUN_112__("StartFirstDayURL = ", StartFirstDayURL), 1);
		DrawTextDebug(Canvas, __NFUN_112__("StartNextDayURL = ", StartNextDayURL), 1);
		DrawTextDebug(Canvas, __NFUN_112__("FinishedDayURL = ", FinishedDayURL), 1);
		DrawTextDebug(Canvas, __NFUN_112__("JailURL = ", JailURL), 1);
		DrawTextDebug(Canvas, __NFUN_112__("MainMenuURL = ", MainMenuURL), 1);
		DrawTextDebug(Canvas, "");
		DrawTextDebug(Canvas, __NFUN_112__("bNiceDude = ", string(TheGameState.bNiceDude)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("StartDay = ", string(TheGameState.startday)), 1);
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("CurrentDay = ", string(TheGameState.CurrentDay)), " ("), Days[TheGameState.CurrentDay].UniqueName), ")"), 1);
		DrawTextDebug(Canvas, __NFUN_112__("Current level = ", ParseLevelName(Level.GetLocalURL())), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bFirstLevelOfGame = ", string(TheGameState.bFirstLevelOfGame)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bFirstLevelOfDay = ", string(TheGameState.bFirstLevelOfDay)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bPreGameMode = ", string(TheGameState.bPreGameMode)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("ErrandsCompletedToday = ", string(TheGameState.ErrandsCompletedToday)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("JailCellNumber = ", string(TheGameState.JailCellNumber)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("MostRecentGameSlot = ", string(MostRecentGameSlot)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("ClassicGame = ", string(bNoEDWeapons)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("ClassicGame (GameState) = ", string(TheGameState.bNoEDWeapons)), 1);
		DrawTextDebug(Canvas, "");
		DrawTextDebug(Canvas, __NFUN_112__("bCheated = ", string(TheGameState.DidPlayerCheat())), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bActuallyCheated = ", string(TheGameState.DidPlayerCheatCode())), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bWorkshopGame = ", string(GetWorkshopGame())), 1);
		DrawTextDebug(Canvas, "");
		Str = "";
		DrawTextDebug(Canvas, "Errands Still To Do Today:", 1);
		j = 0;
		J0x46F:

		// End:0x51E [Loop If]
		if(__NFUN_150__(j, Days[TheGameState.CurrentDay].Errands.Length))
		{
			// End:0x514
			if(__NFUN_129__(Days[TheGameState.CurrentDay].IsErrandComplete(j)))
			{
				// End:0x4DB
				if(__NFUN_151__(j, 0))
				{
					Str = __NFUN_112__(Str, ", ");
				}
				Str = __NFUN_112__(Str, Days[TheGameState.CurrentDay].Errands[j].UniqueName);
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x46F;
		}
		// End:0x538
		if(__NFUN_122__(Str, ""))
		{
			Str = "(none)";
		}
		DrawTextDebug(Canvas, Str, 2);
		DrawTextDebug(Canvas, "Completed Errands (all days)", 1);
		Count = 0;
		Str = "";
		i = 0;
		J0x58A:

		// End:0x65B [Loop If]
		if(__NFUN_150__(i, Days.Length))
		{
			j = 0;
			J0x5A1:

			// End:0x651 [Loop If]
			if(__NFUN_150__(j, Days[i].Errands.Length))
			{
				// End:0x61A
				if(Days[i].IsErrandComplete(j))
				{
					Str = __NFUN_112__(__NFUN_112__(Str, Days[i].Errands[j].UniqueName), ", ");
					__NFUN_165__(Count);
				}
				// End:0x647
				if(__NFUN_154__(Count, 10))
				{
					DrawTextDebug(Canvas, Str, 2);
					Str = "";
					Count = 0;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x5A1;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x58A;
		}
		// End:0x67B
		if(__NFUN_151__(Count, 0))
		{
			DrawTextDebug(Canvas, Str, 2);			
		}
		else
		{
			DrawTextDebug(Canvas, "(none)", 2);
		}
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("Persistent PawnsArr (", string(TheGameState.PawnsArr.Length)), ")"), 1);
		i = 0;
		J0x6D2:

		// End:0x740 [Loop If]
		if(__NFUN_150__(i, TheGameState.PawnsArr.Length))
		{
			DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(string(TheGameState.PawnsArr[i].Tag), " in "), TheGameState.PawnsArr[i].LevelName), 2);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x6D2;
		}
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("Persistent WeaponsArr (", string(TheGameState.WeaponsArr.Length)), ")"), 1);
		i = 0;
		J0x784:

		// End:0x817 [Loop If]
		if(__NFUN_150__(i, TheGameState.WeaponsArr.Length))
		{
			DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(TheGameState.WeaponsArr[i].ClassName, "(tag="), string(TheGameState.WeaponsArr[i].Tag)), ") in "), TheGameState.WeaponsArr[i].LevelName), 2);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x784;
		}
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("Persistent PowerupsArr (", string(TheGameState.PowerupsArr.Length)), ")"), 1);
		i = 0;
		J0x85C:

		// End:0x8EF [Loop If]
		if(__NFUN_150__(i, TheGameState.PowerupsArr.Length))
		{
			DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(TheGameState.PowerupsArr[i].ClassName, "(tag="), string(TheGameState.PowerupsArr[i].Tag)), ") in "), TheGameState.PowerupsArr[i].LevelName), 2);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x85C;
		}
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__("CurrentHaters (", string(TheGameState.CurrentHaters.Length)), ")"), 1);
		Str = "";
		i = 0;
		J0x933:

		// End:0x9A0 [Loop If]
		if(__NFUN_150__(i, TheGameState.CurrentHaters.Length))
		{
			// End:0x968
			if(__NFUN_151__(i, 0))
			{
				Str = __NFUN_112__(Str, ", ");
			}
			Str = __NFUN_112__(Str, GetItemName(string(TheGameState.CurrentHaters[i].ClassName)));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x933;
		}
		// End:0x9BA
		if(__NFUN_122__(Str, ""))
		{
			Str = "(none)";
		}
		DrawTextDebug(Canvas, Str, 2);
		DrawTextDebug(Canvas, __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("CopRadioTime (", string(TheGameState.CopRadioTime)), "/"), string(TheGameState.CopRadioMax)), ")"), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bArrestPlayerInJail = ", string(TheGameState.bArrestPlayerInJail)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bPlayerInCell = ", string(TheGameState.bPlayerInCell)), 1);
		DrawTextDebug(Canvas, __NFUN_112__("bIsApocalypse = ", string(TheGameState.bIsApocalypse)), 1);
	}
	return;
}
