Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.PutBotOnSquadLedBy'
function PutBotOnSquadLedBy()
{
	local @NULL C;

	S = Squads;
	J0x0B:

	// End:0x48 [Loop If]
	if(__NFUN_119__(S, none))
	{
		// End:0x31
		if(__NFUN_114__(S.SquadLeader, C))
		{
			// [Explicit Break]
			goto J0x48;
		}
		S = S.NextSquad;
		// [Loop Continue]
		goto J0x0B;
	}
	J0x48:

	// End:0x67
	if(__NFUN_119__(S, none))
	{
		S.AddBot(B);
	}
	return;
}
