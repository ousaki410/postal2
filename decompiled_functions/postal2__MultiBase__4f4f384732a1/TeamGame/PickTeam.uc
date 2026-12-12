Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.PickTeam'
function PickTeam()
{
	local byte Num;

	SmallTeam = Teams[0];
	BigTeam = Teams[1];
	// End:0x55
	if(__NFUN_151__(SmallTeam.Size, BigTeam.Size))
	{
		SmallTeam = Teams[1];
		BigTeam = Teams[0];
	}
	// End:0x76
	if(__NFUN_150__(int(Num), 2))
	{
		NewTeam = Teams[int(Num)];
	}
	// End:0x183
	if(__NFUN_130__(__NFUN_130__(bPlayersBalanceTeams, __NFUN_150__(SmallTeam.Size, BigTeam.Size)), __NFUN_132__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_114__(PlayerController(C), none))))
	{
		bForceSmall = true;
		B = Level.ControllerList;
		J0xEB:

		// End:0x16C [Loop If]
		if(__NFUN_119__(B, none))
		{
			// End:0x155
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(B.PlayerReplicationInfo, none), B.PlayerReplicationInfo.bBot), __NFUN_114__(B.PlayerReplicationInfo.Team, BigTeam)))
			{
				bForceSmall = false;
				// [Explicit Break]
				goto J0x16C;
			}
			B = B.nextController;
			// [Loop Continue]
			goto J0xEB;
		}
		J0x16C:

		// End:0x180
		if(bForceSmall)
		{
			NewTeam = SmallTeam;
		}		
	}
	else
	{
		// End:0x210
		if(__NFUN_130__(__NFUN_130__(bPlayersBalanceTeams, __NFUN_154__(SmallTeam.Size, BigTeam.Size)), __NFUN_132__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_114__(PlayerController(C), none))))
		{
			// End:0x1F6
			if(__NFUN_154__(int(Num), 0))
			{
				NewTeam = Teams[1];
			}
			// End:0x210
			if(__NFUN_154__(int(Num), 1))
			{
				NewTeam = Teams[0];
			}
		}
	}
	// End:0x240
	if(__NFUN_132__(__NFUN_114__(NewTeam, none), __NFUN_153__(NewTeam.Size, MaxTeamSize)))
	{
		NewTeam = SmallTeam;
	}
	return byte(NewTeam.TeamIndex);
	return;
}
