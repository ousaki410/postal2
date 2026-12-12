Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.CheckEndGame'
function CheckEndGame()
{
	local @NULL Winner;

	// End:0xA4
	if(bOverTime)
	{
		// End:0x1D
		if(__NFUN_154__(__NFUN_146__(NumBots, NumPlayers), 0))
		{
			return true;
		}
		bLastMan = true;
		P = Level.ControllerList;
		J0x39:

		// End:0x99 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x82
			if(__NFUN_130__(__NFUN_119__(P.PlayerReplicationInfo, none), __NFUN_129__(P.PlayerReplicationInfo.bOutOfLives)))
			{
				bLastMan = false;
				// [Explicit Break]
				goto J0x99;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x39;
		}
		J0x99:

		// End:0xA4
		if(bLastMan)
		{
			return true;
		}
	}
	bLastMan = __NFUN_124__(Reason, "LastMan");
	// End:0xF5
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bLastMan), __NFUN_119__(GameRulesModifiers, none)), __NFUN_129__(GameRulesModifiers.CheckEndGame(Winner, Reason))))
	{
		return false;
	}
	// End:0x1B4
	if(__NFUN_114__(Winner, none))
	{
		P = Level.ControllerList;
		J0x114:

		// End:0x1B4 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x19D
			if(__NFUN_130__(__NFUN_130__(P.bIsPlayer, __NFUN_129__(P.PlayerReplicationInfo.bOutOfLives)), __NFUN_132__(__NFUN_114__(Winner, none), __NFUN_179__(P.PlayerReplicationInfo.Score, Winner.Score))))
			{
				Winner = P.PlayerReplicationInfo;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x114;
		}
	}
	// End:0x28F
	if(__NFUN_129__(bLastMan))
	{
		P = Level.ControllerList;
		J0x1D3:

		// End:0x28F [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x278
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(P.bIsPlayer, __NFUN_119__(Winner, P.PlayerReplicationInfo)), __NFUN_180__(P.PlayerReplicationInfo.Score, Winner.Score)), __NFUN_129__(P.PlayerReplicationInfo.bOutOfLives)))
			{
				// End:0x276
				if(__NFUN_129__(bOverTimeBroadcast))
				{
					StartupStage = 7;
					PlayStartupMessage();
					bOverTimeBroadcast = true;
				}
				return false;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x1D3;
		}
	}
	EndTime = __NFUN_174__(Level.TimeSeconds, EndTimeDelay);
	GameReplicationInfo.Winner = Winner;
	EndGameFocus = Controller(Winner.Owner).Pawn;
	// End:0x2FC
	if(__NFUN_119__(EndGameFocus, none))
	{
		EndGameFocus.bAlwaysRelevant = true;
	}
	P = Level.ControllerList;
	J0x310:

	// End:0x3D9 [Loop If]
	if(__NFUN_119__(P, none))
	{
		Player = PlayerController(P);
		// End:0x3A8
		if(__NFUN_119__(Player, none))
		{
			PlayWinMessage(Player, __NFUN_114__(Player.PlayerReplicationInfo, Winner));
			Player.ClientSetBehindView(true);
			// End:0x399
			if(__NFUN_119__(EndGameFocus, none))
			{
				Player.ClientSetViewTarget(EndGameFocus);
				Player.SetViewTarget(EndGameFocus);
			}
			Player.ClientGameEnded();
		}
		nextController = P.nextController;
		P.GameHasEnded();
		P = nextController;
		// [Loop Continue]
		goto J0x310;
	}
	return true;
	return;
}
