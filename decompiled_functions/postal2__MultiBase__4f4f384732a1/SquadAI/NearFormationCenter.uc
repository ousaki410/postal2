Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.NearFormationCenter'
function NearFormationCenter()
{
	local @NULL P;

	center = FormationCenter();
	// End:0x19
	if(__NFUN_114__(center, none))
	{
		return true;
	}
	// End:0x52
	if(__NFUN_114__(center, SquadLeader.Pawn))
	{
		// End:0x50
		if(__NFUN_119__(PlayerController(SquadLeader), none))
		{
			return CloseToLeader(P);			
		}
		else
		{
			return false;
		}
	}
	// End:0x88
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(center.Location, P.Location)), GetRestingFormation().FormationSize))
	{
		return false;
	}
	return P.Controller.__NFUN_514__(center);
	return;
}
