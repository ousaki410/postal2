Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.EndState'
function EndState()
{
	bAdjustFromWalls = true;
	// End:0x15
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	Pawn.MaxDesiredSpeed = 1.0000000;
	Pawn.bAvoidLedges = false;
	Pawn.bStopAtLedges = false;
	__NFUN_185__(MinHitWall, 0.1500000);
	// End:0x7E
	if(__NFUN_177__(Pawn.JumpZ, float(0)))
	{
		Pawn.bCanJump = true;
	}
	return;
}
