Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleAttack.Tick'
event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x65
	if(bGrappleInterp)
	{
		GrappleElapsedTime = __NFUN_244__(__NFUN_174__(GrappleElapsedTime, DeltaTime), GrappleFinishTime);
		InterpPct = __NFUN_172__(GrappleElapsedTime, GrappleFinishTime);
		PostalDude.__NFUN_267__(__NFUN_215__(GrappleLiftStart, __NFUN_212__(__NFUN_216__(GrappleLiftEnd, GrappleLiftStart), InterpPct)));
	}
	return;
}
