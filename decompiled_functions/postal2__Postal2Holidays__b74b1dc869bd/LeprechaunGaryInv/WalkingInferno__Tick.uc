Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.WalkingInferno.Tick'
event Tick()
{
	local float DeltaTime;

	InfernoElapsedTime = __NFUN_244__(__NFUN_174__(InfernoElapsedTime, DeltaTime), InfernoDuration);
	// End:0x89
	if(__NFUN_180__(InfernoElapsedTime, InfernoDuration))
	{
		// End:0x83
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Owner), none), __NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime())))
		{
			P2Pawn(Owner).TakesOnFireDamage = P2Pawn(Owner).default.TakesOnFireDamage;
		}
		UsedUp();
	}
	return;
}
