Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.Thinking.BeginState'
function BeginState()
{
	local @NULL keepp;

	super.BeginState();
	// End:0x97
	if(MyPawn.bPlayerIsEnemy)
	{
		keepp = GetRandomPlayer();
		// End:0x97
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(keepp, none), __NFUN_119__(keepp.Pawn, none)), __NFUN_129__(keepp.Pawn.bDeleteMe)), __NFUN_151__(keepp.Pawn.Health, 0)))
		{
			HandleAttack(keepp.MyPawn);
		}
	}
	return;
}
