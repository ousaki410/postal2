Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.DesiredLeaderOffset'
function DesiredLeaderOffset()
{
	local float ReturnValue;

	Dir = __NFUN_216__(Pawn.Location, Squad.SquadLeader.Pawn.Location);
	Dir.Z = 0.0000000;
	Result = __NFUN_175__(__NFUN_225__(Dir), Pawn.CollisionRadius);
	// End:0x97
	if(__NFUN_178__(Result, __NFUN_171__(float(2), Pawn.CollisionRadius)))
	{
		return __NFUN_171__(2.0000000, Pawn.CollisionRadius);
	}
	Result = __NFUN_244__(Result, __NFUN_171__(6.0000000, __NFUN_245__(Pawn.CollisionRadius, Squad.SquadLeader.Pawn.CollisionRadius)));
	return __NFUN_244__(__NFUN_171__(Squad.GetRestingFormation().FormationSize, 0.5000000), Result);
	return;
}
