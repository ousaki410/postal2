Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.CheckFutureSight'
function CheckFutureSight()
{
	local float DeltaTime;

	// End:0x16
	if(__NFUN_114__(Target, none))
	{
		Target = Enemy;
	}
	// End:0x23
	if(__NFUN_114__(Target, none))
	{
		return false;
	}
	// End:0x5A
	if(__NFUN_217__(Pawn.Acceleration, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		FutureLoc = Pawn.Location;		
	}
	else
	{
		FutureLoc = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_213__(Pawn.GroundSpeed, __NFUN_226__(Pawn.Acceleration)), DeltaTime));
	}
	// End:0xD0
	if(__NFUN_119__(Pawn.Base, none))
	{
		__NFUN_223__(FutureLoc, __NFUN_212__(Pawn.Base.Velocity, DeltaTime));
	}
	// End:0x108
	if(__NFUN_130__(__NFUN_129__(__NFUN_548__(FutureLoc, Pawn.Location)), __NFUN_155__(int(Pawn.Physics), int(2))))
	{
		return false;
	}
	// End:0x13A
	if(__NFUN_548__(__NFUN_215__(Target.Location, __NFUN_212__(Target.Velocity, DeltaTime)), FutureLoc))
	{
		return true;
	}
	return false;
	return;
}
