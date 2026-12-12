Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.PickNewLeader'
function PickNewLeader()
{
	local @NULL B;

	B = SquadMembers;
	J0x0B:

	// End:0x4D [Loop If]
	if(__NFUN_119__(B, none))
	{
		// End:0x36
		if(__NFUN_129__(B.PlayerReplicationInfo.bOutOfLives))
		{
			// [Explicit Break]
			goto J0x4D;
		}
		B = B.NextSquadMember;
		// [Loop Continue]
		goto J0x0B;
	}
	J0x4D:

	SquadLeader = B;
	// End:0x6D
	if(__NFUN_114__(SquadLeader, none))
	{
		LeaderPRI = none;		
	}
	else
	{
		LeaderPRI = MpPlayerReplicationInfo(SquadLeader.PlayerReplicationInfo);
	}
	return;
}
