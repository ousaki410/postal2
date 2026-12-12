Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.StartGame'
function StartGame()
{
	local bool bEnhancedMode;

	P2RootWindow(GetPlayer().Player.InteractionMaster.BaseMenu).StartingGame();
	StopSceneManagers();
	TheGameState.bNiceDude = false;
	PrepIniStartVals();
	TheGameState.bEGameStart = bEnhancedMode;
	TheGameState.TimeElapsed = 0.0000000;
	TheGameState.TimeStart = Level.GetMillisecondsNow();
	SetupDifficultyOnce();
	p2p = GetPlayer();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	// End:0xEC
	if(__NFUN_129__(Level.IsDemoBuild()))
	{
		SendPlayerTo(GetPlayer(), IntroURL);		
	}
	else
	{
		TheGameState.bChangeDayPostTravel = true;
		TheGameState.NextDay = 0;
		SendPlayerTo(GetPlayer(), StartFirstDayURL);
	}
	return;
}
