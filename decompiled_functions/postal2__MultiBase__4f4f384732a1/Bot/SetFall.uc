Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetFall'
function SetFall()
{
	// End:0x22
	if(Pawn.bCanFly)
	{
		Pawn.__NFUN_3970__(4);
		return;
	}
	// End:0x4A
	if(Pawn.bNoJumpAdjust)
	{
		Pawn.bNoJumpAdjust = false;
		return;		
	}
	else
	{
		Pawn.Velocity = __NFUN_523__(Pawn.Velocity.Z, Pawn.GroundSpeed);
		Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	}
	return;
}
