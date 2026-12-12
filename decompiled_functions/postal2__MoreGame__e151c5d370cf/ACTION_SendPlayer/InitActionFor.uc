Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_SendPlayer.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x36
	if(__NFUN_119__(LoadScreen, none))
	{
		P2GameInfoSingle(C.Level.Game).ForcedLoadTex = LoadScreen;
	}
	switch(Where)
	{
		// End:0x76
		case 0:
			P2GameInfoSingle(C.Level.Game).SendPlayerToFirstDay(GetPlayer(C));
			// End:0x1CA
			break;
		// End:0xAF
		case 1:
			P2GameInfoSingle(C.Level.Game).SendPlayerToNextDay(GetPlayer(C));
			// End:0x1CA
			break;
		// End:0xE9
		case 2:
			P2GameInfoSingle(C.Level.Game).AtPlayerHouse(GetPlayer(C), true);
			// End:0x1CA
			break;
		// End:0x122
		case 3:
			P2GameInfoSingle(C.Level.Game).SendPlayerToJail(GetPlayer(C));
			// End:0x1CA
			break;
		// End:0x196
		case 4:
			P2GameInfoSingle(C.Level.Game).TheGameState.bTakePlayerInventory = bTakeHisInventory;
			P2GameInfoSingle(C.Level.Game).SendPlayerTo(GetPlayer(C), URL);
			// End:0x1CA
			break;
		// End:0x1C4
		case 5:
			P2GameInfoSingle(C.Level.Game).QuitGame();
			// End:0x1CA
			break;
		// End:0xFFFF
		default:
			// End:0x1CA
			break;
			break;
	}
	return false;
	return;
}
