Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.EndOfFirstWeek'
function EndOfFirstWeek()
{
	local @NULL Player;

	// End:0x271
	if(__NFUN_154__(TheGameState.startday, 0))
	{
		// End:0x65
		if(__NFUN_153__(TheGameState.CurrentDay, 6))
		{
			// End:0x65
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'GameComplete');
			}
		}
		// End:0xCD
		if(__NFUN_130__(__NFUN_129__(TheGameState.bShovelEndingDQ), __NFUN_153__(TheGameState.PeopleKilled, 30)))
		{
			// End:0xCD
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'ShovelEnding', true);
			}
		}
		TWPGameState(TheGameState).FirstWeekTime = TheGameState.TimeElapsed;
		// End:0x164
		if(__NFUN_130__(__NFUN_178__(TWPGameState(TheGameState).FirstWeekTime, TWPGameState(TheGameState).5400.0000000), __NFUN_129__(VerifySeqTime())))
		{
			// End:0x164
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'SpeedrunEnding', true);
			}
		}
		// End:0x1AA
		if(InHestonmode())
		{
			// End:0x1AA
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'HestonworldEnding', true);
			}
		}
		// End:0x22B
		if(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(TheGameState.PeopleKilled, TheGameState.CatsKilled), TheGameState.ElephantsKilled), TheGameState.DogsKilled), 0))
		{
			// End:0x22B
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'JesusEnding', true);
			}
		}
		// End:0x271
		if(InNightmareMode())
		{
			// End:0x271
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				Player.GetEntryLevel().EvaluateAchievement(Player, 'NightmareEnding', true);
			}
		}
	}
	return;
}
