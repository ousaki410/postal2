Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFGame.CheckEndGame'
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
	// End:0xE8
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), __NFUN_129__(GameRulesModifiers.CheckEndGame(Winner, Reason))))
	{
		return false;
	}
	// End:0x111
	if(bLastMan)
	{
		GameReplicationInfo.Winner = Winner.Team;		
	}
	else
	{
		// End:0x159
		if(__NFUN_180__(Teams[1].Score, Teams[0].Score))
		{
			// End:0x157
			if(__NFUN_129__(bOverTimeBroadcast))
			{
				StartupStage = 7;
				PlayStartupMessage();
				bOverTimeBroadcast = true;
			}
			return false;
		}
		// End:0x197
		if(__NFUN_177__(Teams[1].Score, Teams[0].Score))
		{
			GameReplicationInfo.Winner = Teams[1];			
		}
		else
		{
			GameReplicationInfo.Winner = Teams[0];
		}
	}
	BestFlag = CTFTeamAI(MpTeamInfo(GameReplicationInfo.Winner).AI).FriendlyFlag;
	EndGameFocus = BestFlag.HomeBase;
	EndGameFocus.bHidden = false;
	// End:0x23D
	if(__NFUN_154__(MpTeamInfo(GameReplicationInfo.Winner).TeamIndex, 0))
	{
		CheerleaderClass1 = Class'MultiBase.CheerleadersHotRed';
		CheerleaderClass2 = Class'MultiBase.CheerleadersHotBlue2';		
	}
	else
	{
		CheerleaderClass1 = Class'MultiBase.CheerleadersHotBlue2';
		CheerleaderClass2 = Class'MultiBase.CheerleadersHotRed';
	}
	EndTime = __NFUN_174__(Level.TimeSeconds, EndTimeDelay);
	P = Level.ControllerList;
	J0x282:

	// End:0x352 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x2A7
		if(__NFUN_119__(P, none))
		{
			P.GameHasEnded();
		}
		Player = PlayerController(P);
		// End:0x33B
		if(__NFUN_119__(Player, none))
		{
			Player.ClientSetBehindView(true);
			Player.ClientSetViewTarget(EndGameFocus);
			Player.SetViewTarget(EndGameFocus);
			PlayWinMessage(Player, __NFUN_114__(Player.PlayerReplicationInfo.Team, GameReplicationInfo.Winner));
			Player.ClientGameEnded();
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x282;
	}
	BestFlag.HomeBase.bHidden = false;
	BestFlag.bHidden = true;
	return true;
	return;
}
