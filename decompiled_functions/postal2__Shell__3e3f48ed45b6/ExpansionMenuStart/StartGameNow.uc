Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ExpansionMenuStart.StartGameNow'
function StartGameNow()
{
	local string StartGameURL;

	UseGame = GetGameSingle();
	p2p = UseGame.GetPlayer();
	StartGameURL = UseGame.GetStartURL(true);
	P2RootWindow(Root).StartingGame();
	UseGame.StopSceneManagers();
	P2Pawn(p2p.Pawn).DestroyAllInventory();
	UseGame.TheGameState.HudArmorClass = none;
	p2p.MyPawn.Armor = 0.0000000;
	UseGame.TheGameState.bChangeDayPostTravel = true;
	UseGame.TheGameState.NextDay = 0;
	LoadTex = UseGame.Days[0].GetLoadTexture();
	// End:0x116
	if(__NFUN_114__(LoadTex, none))
	{
		LoadTex = DefaultLoadingTexture;
	}
	UseGame.bShowDayDuringLoad = true;
	UseGame.ForcedLoadTex = LoadTex;
	UseGame.bQuitting = true;
	UseGame.SendPlayerTo(p2p, StartGameURL);
	return;
}
