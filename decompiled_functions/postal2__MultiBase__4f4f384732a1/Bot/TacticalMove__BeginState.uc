Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.BeginState'
function BeginState()
{
	// End:0x30
	if(__NFUN_178__(Skill, float(4)))
	{
		Pawn.MaxDesiredSpeed = __NFUN_174__(0.4000000, __NFUN_171__(0.0800000, Skill));
	}
	__NFUN_184__(MinHitWall, 0.1500000);
	Pawn.bAvoidLedges = true;
	Pawn.bStopAtLedges = true;
	Pawn.bCanJump = false;
	bAdjustFromWalls = false;
	Pawn.bWantsToCrouch = Squad.CautiousAdvance(self);
	return;
}
