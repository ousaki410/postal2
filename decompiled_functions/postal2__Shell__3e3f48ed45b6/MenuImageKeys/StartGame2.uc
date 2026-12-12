Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageKeys.StartGame2'
function StartGame2()
{
	local bool bEnhanced;

	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	p2p.UnSissy();
	P2RootWindow(Root).StartingGame();
	UseGame.TheGameState.TimeElapsed = 0.0000000;
	UseGame.TheGameState.TimeStart = UseGame.Level.GetMillisecondsNow();
	UseGame.StopSceneManagers();
	UseGame.bNoEDWeapons = ShellRootWindow(Root).bNoEDWeapons;
	UseGame.TheGameState.bNoEDWeapons = ShellRootWindow(Root).bNoEDWeapons;
	UseGame.TheGameState.bForceMap = ShellRootWindow(Root).bForceMap;
	UseGame.PrepIniStartVals();
	UseGame.TheGameState.bEGameStart = bEnhanced;
	UseGame.bNoHolidays = ShellRootWindow(Root).bNoHolidays;
	UseGame.bShowedControls = true;
	UseGame.__NFUN_536__();
	// End:0x1B9
	if(UseGame.bNoHolidays)
	{
		UseGame.TheGameState.bNightMode = false;
	}
	UseGame.SetupDifficultyOnce();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.HudArmorClass = none;
	p2p.MyPawn.Armor = 0.0000000;
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	// End:0x298
	if(__NFUN_119__(ShellRootWindow(Root).StartGameInfo, none))
	{
		LoadTex = ShellRootWindow(Root).StartGameInfo.default.Days[0].GetLoadTexture();		
	}
	else
	{
		// End:0x2E6
		if(__NFUN_155__(ShellRootWindow(Root).DayToShowDuringLoad, 0))
		{
			LoadTex = Class'GameTypes.AWPGameInfo'.default.Days[ShellRootWindow(Root).DayToShowDuringLoad].GetLoadTexture();			
		}
		else
		{
			LoadTex = Class'GameTypes.AWPGameInfo'.default.Days[0].GetLoadTexture();
		}
	}
	// End:0x336
	if(__NFUN_119__(LoadTex, none))
	{
		UseGame.bShowDayDuringLoad = true;
		UseGame.ForcedLoadTex = LoadTex;
	}
	UseGame.SendPlayerTo(p2p, __NFUN_112__(ShellRootWindow(Root).StartGameURL, "?Mutator=?Workshop=0"));
	return;
}
