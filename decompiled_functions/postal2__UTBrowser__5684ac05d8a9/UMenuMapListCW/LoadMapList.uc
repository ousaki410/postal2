Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.LoadMapList'
function LoadMapList()
{
	local string FirstMap;

	GameCode = Class<MPGameInfo>(BotmatchParent.GameClass).default.MapNameGameCode;
	Exclude.Items.Clear();
	FirstMap = Class'FPSGame.FPSGameInfo'.static.GetGameMap(GameCode, "", 0);
	NextMap = FirstMap;
	J0x62:

	// End:0x100 [Loop If]
	if(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)))
	{
		L = UMenuMapList(Exclude.Items.Append(Class'UTBrowser.UMenuMapList'));
		L.MapName = NextMap;
		L.DisplayName = Class'MultiBase.MPGameInfo'.static.CleanMapName(NextMap);
		NextMap = Class'FPSGame.FPSGameInfo'.static.GetGameMap(GameCode, NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x62;
	}
	Include.Items.Clear();
	IncludeCount = 32;
	MapListClass = Class<MapList>(DynamicLoadObject(BotmatchParent.GameClass.default.MapListType, Class'Core.Class'));
	i = 0;
	J0x154:

	// End:0x21C [Loop If]
	if(__NFUN_150__(i, IncludeCount))
	{
		MapName = MapListClass.default.Maps[i];
		// End:0x18C
		if(__NFUN_122__(MapName, ""))
		{
			// [Explicit Break]
			goto J0x21C;
		}
		L = UMenuMapList(Exclude.Items).FindMap(MapName);
		// End:0x1EE
		if(__NFUN_119__(L, none))
		{
			L.Remove();
			Include.Items.AppendItem(L);
			// [Explicit Continue]
			goto J0x212;
		}
		__NFUN_231__(__NFUN_112__("Unknown map in Map List: ", MapName));
		J0x212:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x154;
	}
	J0x21C:

	Exclude.Sort();
	// End:0x276
	if(__NFUN_119__(Include.Items.Next, none))
	{
		Include.SetSelectedItem(UMenuMapList(Include.Items.Next));		
	}
	else
	{
		// End:0x2BE
		if(__NFUN_119__(Exclude.Items.Next, none))
		{
			Exclude.SetSelectedItem(UMenuMapList(Exclude.Items.Next));
		}
	}
	return;
}
