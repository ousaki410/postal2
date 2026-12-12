Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.RemoveSquad'
function RemoveSquad()
{
	local @NULL Squad;

	// End:0x25
	if(__NFUN_114__(Squad, Squads))
	{
		Squads = Squads.NextSquad;
		return;
	}
	S = Squads;
	J0x30:

	// End:0x92 [Loop If]
	if(__NFUN_119__(S, none))
	{
		// End:0x7B
		if(__NFUN_114__(S.NextSquad, Squad))
		{
			S.NextSquad = S.NextSquad.NextSquad;
			return;
		}
		S = S.NextSquad;
		// [Loop Continue]
		goto J0x30;
	}
	return;
}
