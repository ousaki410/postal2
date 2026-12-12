Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.EndOfGame'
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
	// End:0x16B
	if(FinallyOver())
	{
		// End:0x16B
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Player.GetEntryLevel().EvaluateAchievement(Player, 'PLFridayComplete');
		}
	}
	// End:0x1DB
	if(__NFUN_130__(__NFUN_178__(TheGameState.TimeElapsed, PLGameState(TheGameState).6300.0000000), __NFUN_129__(VerifySeqTime())))
	{
		// End:0x1DB
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Player.GetEntryLevel().EvaluateAchievement(Player, 'PLSpeedRun', true);
		}
	}
	// End:0x241
	if(__NFUN_154__(__NFUN_146__(TheGameState.PeopleKilled, PLGameState(TheGameState).AnimalKills), 0))
	{
		// End:0x241
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Player.GetEntryLevel().EvaluateAchievement(Player, 'PLJesusRun', true);
		}
	}
	// End:0x287
	if(InNightmareMode())
	{
		// End:0x287
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Player.GetEntryLevel().EvaluateAchievement(Player, 'PLPOSTALRun', true);
		}
	}
	bQuitting = true;
	SendPlayerTo(GetPlayer(), MainMenuURL, true);
	return;
}
