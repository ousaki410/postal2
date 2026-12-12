Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.MatchInProgress.Timer'
function Timer()
{
	local @NULL P;

	global.Timer();
	// End:0x1F
	if(__NFUN_129__(bFinalStartup))
	{
		bFinalStartup = true;
		PlayStartupMessage();
	}
	// End:0xE4
	if(bForceRespawn)
	{
		P = Level.ControllerList;
		J0x3C:

		// End:0xE4 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0xCD
			if(__NFUN_130__(__NFUN_130__(__NFUN_114__(P.Pawn, none), P.__NFUN_303__('PlayerController')), __NFUN_129__(P.PlayerReplicationInfo.bOnlySpectator)))
			{
				// End:0xCD
				if(__NFUN_130__(__NFUN_119__(MpPlayer(P), none), MpPlayer(P).CanRestartPlayer()))
				{
					PlayerController(P).ServerReStartPlayer();
				}
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x3C;
		}
	}
	// End:0x10C
	if(__NFUN_130__(__NFUN_130__(NeedPlayers(), AddBot()), __NFUN_151__(RemainingBots, 0)))
	{
		__NFUN_166__(RemainingBots);
	}
	// End:0x12A
	if(bOverTime)
	{
		EndGame(none, "TimeLimit");		
	}
	else
	{
		// End:0x1AA
		if(__NFUN_151__(TimeLimit, 0))
		{
			GameReplicationInfo.bStopCountDown = false;
			__NFUN_166__(RemainingTime);
			GameReplicationInfo.RemainingTime = RemainingTime;
			// End:0x18A
			if(__NFUN_180__(__NFUN_173__(float(RemainingTime), float(60)), float(0)))
			{
				GameReplicationInfo.RemainingMinute = RemainingTime;
			}
			// End:0x1A7
			if(__NFUN_152__(RemainingTime, 0))
			{
				EndGame(none, "TimeLimit");
			}			
		}
		else
		{
			// End:0x1D0
			if(__NFUN_130__(__NFUN_151__(MaxLives, 0), __NFUN_155__(__NFUN_146__(NumPlayers, NumBots), 1)))
			{
				CheckMaxLives(none);
			}
		}
	}
	__NFUN_165__(ElapsedTime);
	GameReplicationInfo.ElapsedTime = ElapsedTime;
	return;
}
