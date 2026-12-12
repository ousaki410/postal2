Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartGameCW.StartPressed'
function StartPressed()
{
	local @NULL p2p;

	UseClass = Class<P2GameInfoSingle>(GameClass);
	// End:0xEE
	if(__NFUN_122__(SelectedMap, Class'Shell.WorkshopMapListCW'.default.DefaultText))
	{
		// End:0xCF
		if(__NFUN_130__(UseClass.default.bShowStartupOnNewGame, __NFUN_123__(GetGameSingle().ParseLevelName(UseClass.default.MainMenuURL), GetGameSingle().ParseLevelName(Root.GetLevel().GetLocalURL()))))
		{
			ShellRootWindow(Root).bVirgin = true;
			bGoingToStartup = true;
			StartGameURL = __NFUN_112__(UseClass.default.MainMenuURL, UseClass.static.GetStartURL(false));			
		}
		else
		{
			StartGameURL = UseClass.static.GetStartURL(true, bSkipIntro);
		}		
	}
	else
	{
		StartGameURL = __NFUN_112__(SelectedMap, UseClass.static.GetStartURL(false));
	}
	PossibleConvertToNightMode(StartGameURL);
	StartGameURL = __NFUN_112__(StartGameURL, "?Workshop=1");
	StartGameURL = __NFUN_112__(__NFUN_112__(StartGameURL, "?Class="), UseClass.default.DefaultPlayerClassName);
	StartGameURL = __NFUN_112__(__NFUN_112__(StartGameURL, "?Mutator="), MutatorList);
	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	p2p.UnSissy();
	P2RootWindow(Root).StartingGame();
	UseGame.StopSceneManagers();
	// End:0x206
	if(__NFUN_119__(UseGame.GameStateClass, UseClass.default.GameStateClass))
	{
		UseGame.ChangeGameState(UseClass.default.GameStateClass);
	}
	UseGame.PrepIniStartVals();
	UseGame.TheGameState.bEGameStart = bEnhanced;
	UseGame.bNoEDWeapons = bClassic;
	UseGame.TheGameState.bNoEDWeapons = bClassic;
	UseGame.bNoHolidays = bNoHolidays;
	// End:0x2AB
	if(UseGame.bNoHolidays)
	{
		UseGame.TheGameState.bNightMode = false;
	}
	UseGame.__NFUN_536__();
	UseGame.SetupDifficultyOnce();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.HudArmorClass = none;
	p2p.MyPawn.Armor = 0.0000000;
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	// End:0x3B5
	if(__NFUN_129__(bGoingToStartup))
	{
		LoadTex = UseClass.default.Days[0].GetLoadTexture();
		// End:0x38D
		if(__NFUN_114__(LoadTex, none))
		{
			LoadTex = DefaultLoadingTexture;
		}
		UseGame.bShowDayDuringLoad = true;
		UseGame.ForcedLoadTex = LoadTex;		
	}
	else
	{
		UseGame.ForcedLoadTex = DefaultLoadingTexture;
		UseGame.bForceNoLoadFade = true;
	}
	// End:0x41F
	if(__NFUN_130__(bSkipIntro, __NFUN_132__(__NFUN_114__(UseClass, Class'GameTypes.GameSinglePlayer'), __NFUN_114__(UseClass, Class'GameTypes.AWPGameInfo'))))
	{
		UseGame.TheGameState.bForceMap = true;
	}
	UseGame.SendPlayerTo(p2p, StartGameURL);
	return;
}
