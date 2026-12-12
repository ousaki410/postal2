Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.StartGame2'
function StartGame2()
{
	local bool bEnhanced;

	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	SetDiff();
	p2p.UnSissy();
	P2RootWindow(Root).StartingGame();
	UseGame.StopSceneManagers();
	// End:0x97
	if(__NFUN_130__(__NFUN_119__(UseGame.TheGameState, none), __NFUN_119__(StartGameInfo, none)))
	{
		UseGame.ChangeGameState(StartGameInfo.default.GameStateClass);
	}
	UseGame.PrepIniStartVals();
	UseGame.TheGameState.bEGameStart = bEnhanced;
	// End:0xF2
	if(__NFUN_119__(NoHolidaysCheckbox, none))
	{
		UseGame.bNoHolidays = NoHolidaysCheckbox.GetValue();		
	}
	else
	{
		UseGame.bNoHolidays = false;
	}
	// End:0x155
	if(__NFUN_119__(ClassicGameCheckbox, none))
	{
		UseGame.bNoEDWeapons = ClassicGameCheckbox.GetValue();
		UseGame.TheGameState.bNoEDWeapons = ClassicGameCheckbox.GetValue();
	}
	// End:0x181
	if(UseGame.bNoHolidays)
	{
		UseGame.TheGameState.bNightMode = false;
	}
	UseGame.__NFUN_536__();
	UseGame.SetupDifficultyOnce();
	UseGame.TheGameState.TimeElapsed = 0.0000000;
	UseGame.TheGameState.TimeStart = UseGame.Level.GetMillisecondsNow();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.HudArmorClass = none;
	p2p.MyPawn.Armor = 0.0000000;
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	// End:0x29D
	if(__NFUN_119__(StartGameInfo, none))
	{
		LoadTex = StartGameInfo.default.Days[0].GetLoadTexture();		
	}
	else
	{
		// End:0x2CF
		if(__NFUN_155__(DayToShowDuringLoad, 0))
		{
			LoadTex = Class'GameTypes.AWPGameInfo'.default.Days[DayToShowDuringLoad].GetLoadTexture();			
		}
		else
		{
			LoadTex = Class'GameTypes.AWPGameInfo'.default.Days[0].GetLoadTexture();
		}
	}
	// End:0x465
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DayCombo, none), __NFUN_123__(DayCombo.GetValue(), Days[0])), __NFUN_119__(StartGameInfo, none)))
	{
		Day = GetDayNumber();
		// End:0x465
		if(__NFUN_155__(Day, 0))
		{
			// End:0x397
			if(__NFUN_123__(StartGameInfo.default.Days[Day].StartDayURL, ""))
			{
				StartGameURL = __NFUN_112__(StartGameInfo.default.Days[Day].StartDayURL, StartGameInfo.static.GetStartURL(false));				
			}
			else
			{
				StartGameURL = __NFUN_112__(StartGameInfo.default.StartNextDayURL, StartGameInfo.static.GetStartURL(false));
			}
			PossibleConvertToNightMode(StartGameURL);
			PossibleConvertToSecondWeek(Day);
			LoadTex = StartGameInfo.default.Days[Day].GetLoadTexture();
			UseGame.TheGameState.bChangeDayPostTravel = true;
			UseGame.TheGameState.NextDay = Day;
			UseGame.TheGameState.bStartDayPostTravel = true;
			UseGame.TheGameState.startday = Day;
		}
	}
	// End:0x4A3
	if(__NFUN_130__(__NFUN_119__(SkipCheckbox, none), bShouldForceMap))
	{
		UseGame.TheGameState.bForceMap = SkipCheckbox.GetValue();
	}
	// End:0x4D3
	if(__NFUN_119__(LoadTex, none))
	{
		UseGame.bShowDayDuringLoad = true;
		UseGame.ForcedLoadTex = LoadTex;
	}
	UseGame.SendPlayerTo(p2p, __NFUN_112__(StartGameURL, "?Mutator=?Workshop=0"));
	return;
}
