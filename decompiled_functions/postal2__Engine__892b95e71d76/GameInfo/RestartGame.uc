Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.RestartGame'
function RestartGame()
{
	local string NextMap;

	// End:0x21
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), GameRulesModifiers.HandleRestartGame()))
	{
		return;
	}
	// End:0x2C
	if(bGameRestarted)
	{
		return;
	}
	bGameRestarted = true;
	// End:0xE0
	if(__NFUN_130__(__NFUN_130__(bChangeLevels, __NFUN_129__(bAlreadyChanged)), __NFUN_123__(MapListType, "")))
	{
		bAlreadyChanged = true;
		MyList = GetMapList(MapListType);
		// End:0x9D
		if(__NFUN_119__(MyList, none))
		{
			NextMap = MyList.GetNextMap();
			MyList.__NFUN_279__();
		}
		// End:0xBD
		if(__NFUN_122__(NextMap, ""))
		{
			NextMap = __NFUN_539__(MapPrefix, NextMap, 1);
		}
		// End:0xE0
		if(__NFUN_123__(NextMap, ""))
		{
			Level.ServerTravel(NextMap, false);
			return;
		}
	}
	Level.ServerTravel("?Restart", false);
	return;
}
