Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameInfo.RestartGame'
function RestartGame()
{
	local @NULL A;

	// End:0x1A
	if(__NFUN_177__(EndTime, Level.TimeSeconds))
	{
		return;
	}
	// End:0x3B
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), GameRulesModifiers.HandleRestartGame()))
	{
		return;
	}
	// End:0x46
	if(bGameRestarted)
	{
		return;
	}
	bGameRestarted = true;
	// End:0x106
	if(__NFUN_130__(__NFUN_130__(bChangeLevels, __NFUN_129__(bAlreadyChanged)), __NFUN_123__(MapListType, "")))
	{
		bAlreadyChanged = true;
		MyList = GetMapList(MapListType);
		// End:0xB7
		if(__NFUN_119__(MyList, none))
		{
			NextMap = MyList.GetNextMap();
			MyList.__NFUN_279__();
		}
		// End:0xE3
		if(__NFUN_122__(NextMap, ""))
		{
			NextMap = Class'FPSGame.FPSGameInfo'.static.GetGameMap(MapNameGameCode, NextMap, 1);
		}
		// End:0x106
		if(__NFUN_123__(NextMap, ""))
		{
			Level.ServerTravel(NextMap, false);
			return;
		}
	}
	Level.ServerTravel("?Restart", false);
	return;
}
