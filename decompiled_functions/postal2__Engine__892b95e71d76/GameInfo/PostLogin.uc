Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.PostLogin'
event PostLogin()
{
	local @NULL NewPlayer;

	// End:0x68
	if(__NFUN_119__(GameStats, none))
	{
		GameStats.ConnectEvent(NewPlayer.PlayerReplicationInfo);
		GameStats.GameEvent("NameChange", NewPlayer.PlayerReplicationInfo.PlayerName, NewPlayer.PlayerReplicationInfo);
	}
	// End:0xCF
	if(__NFUN_129__(bDelayedStart))
	{
		bRestartLevel = false;
		// End:0x8D
		if(bWaitingToStartMatch)
		{
			StartMatch();			
		}
		else
		{
			// End:0xC2
			if(__NFUN_130__(NewPlayer.__NFUN_303__('PlayerController'), __NFUN_114__(NewPlayer.Pawn, none)))
			{
				RestartPlayer(NewPlayer);
			}
		}
		bRestartLevel = default.bRestartLevel;
	}
	NewPlayer.ClientSetMusic(Level.Song, 3);
	// End:0x126
	if(__NFUN_122__(HUDType, ""))
	{
		__NFUN_231__(__NFUN_168__(string(self), "No HUDType specified in GameInfo"));		
	}
	else
	{
		HudClass = Class<HUD>(DynamicLoadObject(HUDType, Class'Core.Class'));
		// End:0x171
		if(__NFUN_114__(HudClass, none))
		{
			__NFUN_231__(__NFUN_112__("Can't find HUD class ", HUDType), 'Error');
		}
	}
	// End:0x1B0
	if(__NFUN_122__(ScoreBoardType, ""))
	{
		__NFUN_231__(__NFUN_168__(string(self), "No ScoreBoardType specified in GameInfo"));		
	}
	else
	{
		ScoreboardClass = Class<ScoreBoard>(DynamicLoadObject(ScoreBoardType, Class'Core.Class'));
		// End:0x202
		if(__NFUN_114__(ScoreboardClass, none))
		{
			__NFUN_231__(__NFUN_112__("Can't find ScoreBoard class ", ScoreBoardType), 'Error');
		}
	}
	NewPlayer.ClientSetHUD(HudClass, ScoreboardClass);
	// End:0x25E
	if(__NFUN_119__(NewPlayer.Pawn, none))
	{
		NewPlayer.Pawn.ClientSetRotation(NewPlayer.Pawn.Rotation);
	}
	NewPlayer.ConsoleCommand(__NFUN_168__("adminlogin", ParseOption(Options, "Password")));
	return;
}
