Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuStart.StartGame'
function StartGame()
{
	local @NULL p2p;

	SetDiff();
	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	P2RootWindow(Root).StartingGame();
	UseGame.StopSceneManagers();
	UseGame.PrepIniStartVals();
	UseGame.TheGameState.bEGameStart = false;
	UseGame.SetupDifficultyOnce();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	UseGame.SendPlayerTo(p2p, StartGameURL);
	return;
}
