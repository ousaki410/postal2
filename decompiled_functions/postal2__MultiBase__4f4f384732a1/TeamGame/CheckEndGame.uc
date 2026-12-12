Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.CheckEndGame'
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
	// End:0x128
	if(bTeamScoreRounds)
	{
		// End:0x125
		if(__NFUN_119__(Winner, none))
		{
			__NFUN_184__(Winner.Team.Score, float(1));
		}		
	}
	else
	{
		// End:0x17D
		if(__NFUN_130__(__NFUN_129__(bLastMan), __NFUN_180__(Teams[1].Score, Teams[0].Score)))
		{
			// End:0x17B
			if(__NFUN_129__(bOverTimeBroadcast))
			{
				StartupStage = 7;
				PlayStartupMessage();
				bOverTimeBroadcast = true;
			}
			return false;
		}
	}
	// End:0x1A6
	if(bLastMan)
	{
		GameReplicationInfo.Winner = Winner.Team;		
	}
	else
	{
		// End:0x1E4
		if(__NFUN_177__(Teams[1].Score, Teams[0].Score))
		{
			GameReplicationInfo.Winner = Teams[1];			
		}
		else
		{
			GameReplicationInfo.Winner = Teams[0];
		}
	}
	// End:0x2C8
	if(__NFUN_114__(Winner, none))
	{
		P = Level.ControllerList;
		J0x219:

		// End:0x2C8 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x2B1
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P.PlayerReplicationInfo, none), __NFUN_114__(P.PlayerReplicationInfo.Team, GameReplicationInfo.Winner)), __NFUN_132__(__NFUN_114__(Winner, none), __NFUN_177__(P.PlayerReplicationInfo.Score, Winner.Score))))
			{
				Winner = P.PlayerReplicationInfo;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0x219;
		}
	}
	EndTime = __NFUN_174__(Level.TimeSeconds, EndTimeDelay);
	// End:0x37E
	if(__NFUN_119__(Winner, none))
	{
		EndGameFocus = Controller(Winner.Owner).Pawn;
		// End:0x37E
		if(__NFUN_154__(MpTeamInfo(GameReplicationInfo.Winner).TeamIndex, 0))
		{
			// End:0x368
			if(__NFUN_154__(Winner.Team.TeamIndex, 0))
			{
				CheerleaderClass1 = Class'MultiBase.CheerleadersRed';
				CheerleaderClass2 = Class'MultiBase.CheerleadersRed2';				
			}
			else
			{
				CheerleaderClass1 = Class'MultiBase.CheerleadersBlue';
				CheerleaderClass2 = Class'MultiBase.CheerleadersBlue2';
			}
		}
	}
	// End:0x39A
	if(__NFUN_119__(EndGameFocus, none))
	{
		EndGameFocus.bAlwaysRelevant = true;
	}
	P = Level.ControllerList;
	J0x3AE:

	// End:0x47E [Loop If]
	if(__NFUN_119__(P, none))
	{
		Player = PlayerController(P);
		// End:0x458
		if(__NFUN_119__(Player, none))
		{
			PlayWinMessage(Player, __NFUN_114__(Player.PlayerReplicationInfo.Team, GameReplicationInfo.Winner));
			Player.ClientSetBehindView(true);
			// End:0x449
			if(__NFUN_119__(EndGameFocus, none))
			{
				Player.ClientSetViewTarget(EndGameFocus);
				Player.SetViewTarget(EndGameFocus);
			}
			Player.ClientGameEnded();
		}
		P.GameHasEnded();
		P = P.nextController;
		// [Loop Continue]
		goto J0x3AE;
	}
	return true;
	return;
}
