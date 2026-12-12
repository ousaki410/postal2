Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.CloseToLeader'
function CloseToLeader()
{
	local @NULL P;

	// End:0x23
	if(__NFUN_132__(__NFUN_114__(P, none), __NFUN_114__(SquadLeader.Pawn, none)))
	{
		return true;
	}
	// End:0x84
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P.Base, none), __NFUN_119__(SquadLeader.Pawn.Base, none)), __NFUN_119__(SquadLeader.Pawn.Base, P.Base)))
	{
		return false;
	}
	Dist = __NFUN_225__(__NFUN_216__(P.Location, SquadLeader.Pawn.Location));
	// End:0xCE
	if(__NFUN_177__(Dist, GetRestingFormation().FormationSize))
	{
		return false;
	}
	// End:0x106
	if(PhysicsVolume.bWaterVolume)
	{
		// End:0x103
		if(__NFUN_177__(__NFUN_225__(SquadLeader.Pawn.Velocity), float(0)))
		{
			return false;
		}		
	}
	else
	{
		// End:0x156
		if(__NFUN_177__(__NFUN_225__(SquadLeader.Pawn.Velocity), __NFUN_171__(SquadLeader.Pawn.WalkingPct, SquadLeader.Pawn.GroundSpeed)))
		{
			return false;
		}
	}
	return P.Controller.__NFUN_514__(SquadLeader.Pawn);
	return;
}
