Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKick.BeginState'
function BeginState()
{
	LogDebug("Entered DiveKick state...");
	bDiveKickAttack = true;
	bDiveKickWallHit = false;
	bAttackConnected = false;
	Pawn.__NFUN_3970__(2);
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(DiveKickDir, float(8192)));
	// End:0x9B
	if(__NFUN_119__(DiveKickStartSound, none))
	{
		Pawn.__NFUN_264__(DiveKickStartSound, 2, 1.0000000, false, 300.0000000);
	}
	// End:0xBA
	if(__NFUN_119__(DiveKickAmbientSound, none))
	{
		Pawn.AmbientSound = DiveKickAmbientSound;
	}
	AddTimer(DashAttackUpdateInterval, 'DiveKickUpdate', true);
	return;
}
