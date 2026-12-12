Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.PendingMatch.Timer'
function Timer()
{
	local @NULL P;

	global.Timer();
	// End:0x19
	if(__NFUN_154__(NumPlayers, 0))
	{
		bWaitForNetPlayers = true;
	}
	// End:0x9D
	if(__NFUN_130__(bWaitForNetPlayers, __NFUN_155__(int(Level.NetMode), int(NM_Standalone))))
	{
		// End:0x52
		if(__NFUN_151__(NumPlayers, 0))
		{
			__NFUN_165__(ElapsedTime);			
		}
		else
		{
			ElapsedTime = 0;
		}
		// End:0x9D
		if(__NFUN_132__(__NFUN_154__(NumPlayers, MaxPlayers), __NFUN_130__(__NFUN_151__(ElapsedTime, NetWait), __NFUN_153__(NumPlayers, MinNetPlayers))))
		{
			bWaitForNetPlayers = false;
			CountDown = default.CountDown;
		}
	}
	// End:0xE5
	if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)), __NFUN_132__(bWaitForNetPlayers, __NFUN_130__(bTournament, __NFUN_150__(NumPlayers, MaxPlayers)))))
	{
		PlayStartupMessage();
		return;
	}
	bReady = true;
	StartupStage = 1;
	// End:0x20E
	if(__NFUN_130__(__NFUN_129__(bStartedCountDown), __NFUN_132__(__NFUN_132__(bTournament, bPlayersMustBeReady), __NFUN_154__(int(Level.NetMode), int(NM_Standalone)))))
	{
		P = Level.ControllerList;
		J0x145:

		// End:0x20E [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x1F7
			if(__NFUN_130__(__NFUN_130__(P.__NFUN_303__('PlayerController'), __NFUN_119__(P.PlayerReplicationInfo, none)), P.bIsPlayer))
			{
				PlayersTotal = __NFUN_174__(PlayersTotal, 1.0000000);
				// End:0x1E5
				if(__NFUN_130__(P.PlayerReplicationInfo.bWaitingPlayer, __NFUN_129__(P.PlayerReplicationInfo.bReadyToPlay)))
				{
					bReady = false;					
				}
				else
				{
					PlayersReady = __NFUN_174__(PlayersReady, 1.0000000);
				}
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x145;
		}
	}
	// End:0x250
	if(bReady)
	{
		bStartedCountDown = true;
		__NFUN_166__(CountDown);
		// End:0x23A
		if(__NFUN_152__(CountDown, 0))
		{
			StartMatch();			
		}
		else
		{
			StartupStage = byte(__NFUN_147__(int(5), CountDown));
		}		
	}
	else
	{
		// End:0x28A
		if(__NFUN_129__(bCountdownWaitForPlayers))
		{
			// End:0x287
			if(__NFUN_130__(__NFUN_177__(PlayersTotal, float(1)), __NFUN_177__(PlayersReady, __NFUN_172__(PlayersTotal, float(2)))))
			{
				bCountdownWaitForPlayers = true;
			}			
		}
		else
		{
			__NFUN_166__(CountdownWaitForPlayers);
			// End:0x2A4
			if(__NFUN_154__(CountdownWaitForPlayers, 0))
			{
				bStartedCountDown = true;
			}
		}
	}
	PlayStartupMessage();
	return;
}
