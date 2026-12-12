Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.StartMatch'
function StartMatch()
{
	local @NULL P;

	// End:0x1A
	if(__NFUN_119__(GameStats, none))
	{
		GameStats.StartGame();
	}
	// End:0x3A
	foreach __NFUN_304__(Class'Engine.Actor', A)
	{
		A.MatchStarting();		
	}	
	P = Level.ControllerList;
	J0x4F:

	// End:0xDB [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0xC4
		if(__NFUN_130__(P.__NFUN_303__('PlayerController'), __NFUN_114__(P.Pawn, none)))
		{
			// End:0x92
			if(bGameEnded)
			{
				return;				
			}
			else
			{
				// End:0xC4
				if(PlayerController(P).CanRestartPlayer())
				{
					RestartPlayer(P);
					SendStartMessage(PlayerController(P));
				}
			}
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x4F;
	}
	P = Level.ControllerList;
	J0xEF:

	// End:0x177 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x160
		if(__NFUN_130__(P.bIsPlayer, __NFUN_129__(P.__NFUN_303__('PlayerController'))))
		{
			// End:0x14B
			if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
			{
				RestartPlayer(P);				
			}
			else
			{
				P.__NFUN_113__('Dead', 'MPStart');
			}
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0xEF;
	}
	bWaitingToStartMatch = false;
	GameReplicationInfo.bMatchHasBegun = true;
	return;
}
