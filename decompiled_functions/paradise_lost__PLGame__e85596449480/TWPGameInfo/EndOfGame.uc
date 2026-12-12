Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.EndOfGame'
function EndOfGame()
{
	local @NULL Player;

	P2RootWindow(Player.Player.InteractionMaster.BaseMenu).EndingGame();
	TheGameState.TimeStop = Level.GetMillisecondsNow();
	bShowStatsDuringLoad = true;
	// End:0x83
	if(__NFUN_132__(__NFUN_179__(GetDifficultyOffset(), float(0)), TheGameState.bEGameStart))
	{
		InfoSeqTime = GetSeqTime();
	}
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle InfoSeqTime"), string(InfoSeqTime)));
	RecordEnding();
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " GameRefVal new InfoSeqTime "), string(InfoSeqTime)), " GameRefVal "), string(GameRefVal)), " fover "), string(FOver)));
	// End:0x2DE
	if(__NFUN_154__(TheGameState.startday, 0))
	{
		// End:0x1AD
		if(__NFUN_130__(FinallyOver(), GinallyOver()))
		{
			// End:0x1AD
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'GameComplete');
				Player.GetEntryLevel().EvaluateAchievement(Player, 'PLFridayComplete');
			}
		}
		// End:0x232
		if(__NFUN_130__(__NFUN_178__(__NFUN_175__(TheGameState.TimeElapsed, TWPGameState(TheGameState).FirstWeekTime), TWPGameState(TheGameState).6300.0000000), __NFUN_129__(VerifySeqTime())))
		{
			// End:0x232
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'PLSpeedRun', true);
			}
		}
		// End:0x298
		if(__NFUN_154__(__NFUN_146__(TheGameState.PeopleKilled, TWPGameState(TheGameState).AnimalKills), 0))
		{
			// End:0x298
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'PLJesusRun', true);
			}
		}
		// End:0x2DE
		if(InNightmareMode())
		{
			// End:0x2DE
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'PLPOSTALRun', true);
			}
		}
	}
	bQuitting = true;
	SendPlayerTo(GetPlayer(), MainMenuURL, true);
	return;
}
