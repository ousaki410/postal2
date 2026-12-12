Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.GetFacingRotation'
function GetFacingRotation()
{
	local @NULL ReturnValue;

	// End:0x22
	if(__NFUN_114__(SquadObjective, none))
	{
		Rot = SquadLeader.Rotation;		
	}
	else
	{
		// End:0x5A
		if(__NFUN_154__(int(SquadObjective.DefenderTeamIndex), Team.TeamIndex))
		{
			Rot.Yaw = __NFUN_167__(65536);			
		}
		else
		{
			// End:0xA0
			if(__NFUN_119__(SquadLeader.Pawn, none))
			{
				Rot = Rotator(__NFUN_216__(SquadObjective.Location, SquadLeader.Pawn.Location));				
			}
			else
			{
				Rot.Yaw = __NFUN_167__(65536);
			}
		}
	}
	Rot.Pitch = 0;
	Rot.Roll = 0;
	return Rot;
	return;
}
