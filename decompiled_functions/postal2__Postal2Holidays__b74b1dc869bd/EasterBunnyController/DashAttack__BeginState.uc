Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttack.BeginState'
function BeginState()
{
	LogDebug("Entered DashAttack state...");
	bDashAttack = true;
	bAttackConnected = false;
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(DashDest, Pawn.Location)), float(8192)));
	Pawn.GroundSpeed = DashSpeed;
	// End:0xAD
	if(__NFUN_119__(DashStartSound, none))
	{
		Pawn.__NFUN_264__(DashStartSound, 2, 1.0000000, false, 300.0000000);
	}
	// End:0xCC
	if(__NFUN_119__(DashAmbientSound, none))
	{
		Pawn.AmbientSound = DashAmbientSound;
	}
	AddTimer(DashAttackUpdateInterval, 'DashAttackUpdate', true);
	AddTimer(__NFUN_172__(DashFireEmitterPerDistance, DashSpeed), 'SpawnDashTrailEmitter', true);
	return;
}
