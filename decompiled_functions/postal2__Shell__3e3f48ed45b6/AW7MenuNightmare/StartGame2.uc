Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.AW7MenuNightmare.StartGame2'
function StartGame2()
{
	local bool bEnhanced;

	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	P2RootWindow(Root).StartingGame();
	UseGame.StopSceneManagers();
	UseGame.PrepIniStartVals();
	UseGame.TheGameState.bEGameStart = bEnhanced;
	UseGame.SetupDifficultyOnce();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	UseGame.SendPlayerTo(p2p, ShellRootWindow(Root).StartGameURL);
	return;
}
