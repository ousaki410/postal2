Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.JumpIntoPotOfGold.Tick'
event Tick()
{
	local float DeltaTime;

	PotOfGoldJumpElapsedTime = __NFUN_244__(__NFUN_174__(PotOfGoldJumpElapsedTime, DeltaTime), PotOfGoldJumpTime);
	InterpPct = __NFUN_172__(PotOfGoldJumpElapsedTime, PotOfGoldJumpTime);
	InterpVector = __NFUN_216__(PotOfGold.Location, PotOfGoldJumpStart);
	InterpLocation = __NFUN_215__(PotOfGoldJumpStart, __NFUN_212__(InterpVector, InterpPct));
	__NFUN_184__(InterpLocation.Z, __NFUN_171__(__NFUN_187__(__NFUN_171__(InterpPct, 3.1415927)), PotOfGoldJumpHeight));
	Pawn.__NFUN_267__(InterpLocation);
	// End:0xB2
	if(__NFUN_180__(PotOfGoldJumpElapsedTime, PotOfGoldJumpTime))
	{
		PotOfGold.__NFUN_279__();
		PoofOutOfExistance();
	}
	return;
}
