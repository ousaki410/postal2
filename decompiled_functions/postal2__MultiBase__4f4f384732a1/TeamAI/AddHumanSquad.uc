Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.AddHumanSquad'
function AddHumanSquad()
{
	local @NULL ReturnValue;

	S = FindHumanSquad();
	// End:0x1D
	if(__NFUN_119__(S, none))
	{
		return S;
	}
	P = Level.ControllerList;
	J0x31:

	// End:0xB6 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x9F
		if(__NFUN_130__(__NFUN_130__(P.__NFUN_303__('PlayerController'), __NFUN_114__(P.PlayerReplicationInfo.Team, Team)), __NFUN_129__(P.PlayerReplicationInfo.bOnlySpectator)))
		{
			return AddSquadWithLeader(P, none);
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x31;
	}
	return;
}
