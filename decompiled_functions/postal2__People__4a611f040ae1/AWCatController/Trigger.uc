Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.Trigger'
function Trigger()
{
	local @NULL Other;

	keepp = FPSPawn(FindNearestActorByTag(CatPawn(MyPawn).InitAttackTag));
	// End:0xA8
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(keepp, none), keepp.bDeleteMe), __NFUN_150__(keepp.Health, 0)))
	{
		keepp = none;
		// End:0xA2
		if(__NFUN_130__(__NFUN_129__(MyPawn.bPlayerIsFriend), __NFUN_129__(MyPawn.bNoTriggerAttackPlayer)))
		{
			keepp = GetRandomPlayer().MyPawn;			
		}
		else
		{
			TurnOnDervish();
		}
	}
	// End:0xC9
	if(__NFUN_119__(keepp, none))
	{
		OldAttachPawn = keepp;
		DervishThisPawn(keepp);
	}
	return;
}
