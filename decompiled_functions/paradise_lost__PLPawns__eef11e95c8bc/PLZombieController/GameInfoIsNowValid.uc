Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.GameInfoIsNowValid'
simulated function GameInfoIsNowValid()
{
	// End:0xAB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_132__(__NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 2), __NFUN_154__(P2GameInfoSingle(Level.Game).GetCurrentDay(), 9))))
	{
		ZPawn.bPlayerIsFriend = true;
		ZPawn.bPlayerIsEnemy = false;
	}
	return;
}
