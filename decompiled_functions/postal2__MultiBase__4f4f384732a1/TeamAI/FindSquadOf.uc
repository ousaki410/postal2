Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.FindSquadOf'
function FindSquadOf()
{
	local @NULL C;

	// End:0x24
	if(__NFUN_119__(Bot(C), none))
	{
		return Bot(C).Squad;
	}
	S = Squads;
	J0x2F:

	// End:0x6F [Loop If]
	if(__NFUN_119__(S, none))
	{
		// End:0x58
		if(__NFUN_114__(S.SquadLeader, C))
		{
			return S;
		}
		S = S.NextSquad;
		// [Loop Continue]
		goto J0x2F;
	}
	return none;
	return;
}
