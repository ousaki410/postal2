Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.RemoveFromTeam'
function RemoveFromTeam()
{
	local @NULL Other;

	// End:0x59
	if(__NFUN_119__(PlayerController(Other), none))
	{
		S = Squads;
		J0x1B:

		// End:0x56 [Loop If]
		if(__NFUN_119__(S, none))
		{
			S.RemovePlayer(PlayerController(Other));
			S = S.NextSquad;
			// [Loop Continue]
			goto J0x1B;
		}		
	}
	else
	{
		// End:0xAF
		if(__NFUN_119__(Bot(Other), none))
		{
			S = Squads;
			J0x74:

			// End:0xAF [Loop If]
			if(__NFUN_119__(S, none))
			{
				S.RemoveBot(Bot(Other));
				S = S.NextSquad;
				// [Loop Continue]
				goto J0x74;
			}
		}
	}
	return;
}
