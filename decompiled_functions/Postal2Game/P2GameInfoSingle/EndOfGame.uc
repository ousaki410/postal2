Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.EndOfGame'
function EndOfGame()
{
	local @NULL Player;

	P2RootWindow(Player.Player.InteractionMaster.BaseMenu).EndingGame();
	TheGameState.TimeStop = Level.GetMillisecondsNow();
	bGameIsOver = true;
	bShowStatsDuringLoad = true;
	// End:0x8B
	if(__NFUN_132__(__NFUN_179__(GetDifficultyOffset(), float(0)), TheGameState.bEGameStart))
	{
		InfoSeqTime = GetSeqTime();
	}
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle InfoSeqTime"), string(InfoSeqTime)));
	RecordEnding();
	// End:0x35D
	if(__NFUN_154__(TheGameState.startday, 0))
	{
		// End:0x137
		if(__NFUN_130__(FinallyOver(), GinallyOver()))
		{
			// End:0x137
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'GameComplete');
			}
		}
		// End:0x1AC
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(TheGameState.bShovelEndingDQ), __NFUN_153__(TheGameState.PeopleKilled, 30)), __NFUN_129__(WeekendOnlyGame())))
		{
			// End:0x1AC
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'ShovelEnding', true);
			}
		}
		// End:0x224
		if(__NFUN_130__(__NFUN_130__(__NFUN_178__(TheGameState.TimeElapsed, TheGameState.5400.0000000), __NFUN_129__(WeekendOnlyGame())), __NFUN_129__(VerifySeqTime())))
		{
			// End:0x224
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'SpeedrunEnding', true);
			}
		}
		// End:0x26A
		if(InHestonmode())
		{
			// End:0x26A
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'HestonworldEnding', true);
			}
		}
		// End:0x2EB
		if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(TheGameState.PeopleKilled, TheGameState.CatsKilled), TheGameState.ElephantsKilled), TheGameState.DogsKilled), 0))
		{
			// End:0x2EB
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'JesusEnding', true);
			}
		}
		// End:0x349
		if(__NFUN_130__(__NFUN_130__(InNightmareMode(), __NFUN_129__(WeekendOnlyGame())), WeekendGame()))
		{
			// End:0x349
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'NightmareEnding', true);
			}
		}
		// End:0x35D
		if(InLudicrousDifficulty())
		{
			bSeekritKodeEntered = true;
			__NFUN_536__();
		}
	}
	SendPlayerTo(Player, MainMenuURL);
	return;
}
