Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.ReloadExcludeMaps'
function ReloadExcludeMaps()
{
	local @NULL ExcludeMaps;

	GameClass = Class<MPGameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	GameCode = GameClass.default.MapNameGameCode;
	ExcludeMaps = none;
	FirstMap = Class'FPSGame.FPSGameInfo'.static.GetGameMap(GameCode, "", 0);
	NextMap = FirstMap;
	J0x5E:

	// End:0x123 [Loop If]
	if(__NFUN_130__(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)), __NFUN_123__(FirstMap, "")))
	{
		TempItem = new (none) Class'UTServerAdmin.ListItem';
		TempItem.Data = NextMap;
		TempItem.Tag = Class'MultiBase.MPGameInfo'.static.CleanMapName(NextMap);
		// End:0xDC
		if(__NFUN_114__(ExcludeMaps, none))
		{
			ExcludeMaps = TempItem;			
		}
		else
		{
			ExcludeMaps.AddSortedElement(ExcludeMaps, TempItem);
		}
		NextMap = Class'FPSGame.FPSGameInfo'.static.GetGameMap(GameCode, NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x5E;
	}
	return;
}
