Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.MadCowController.Trigger'
function Trigger()
{
	local @NULL Other;

	keepp = FPSPawn(FindNearestActorByTag(AWCowPawn(MyPawn).InitAttackTag));
	// End:0x9F
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(keepp, none), keepp.bDeleteMe), __NFUN_150__(keepp.Health, 0)))
	{
		keepp = none;
		// End:0x9F
		if(__NFUN_130__(__NFUN_129__(MyPawn.bPlayerIsFriend), __NFUN_129__(MyPawn.bNoTriggerAttackPlayer)))
		{
			keepp = GetRandomPlayer().MyPawn;
		}
	}
	HateTillDeath = keepp;
	HandleAttack(keepp, 1.0000000);
	return;
}
