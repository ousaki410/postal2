Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAdminGameType.LoadMaps'
function LoadMaps()
{
	local string GameType;

	MapCombo.Clear();
	CurrentLevel = ShellRootWindow(Root).ParseLevelName(Root.GetLevel().GetLocalURL());
	CurrentLevel = Class'MultiBase.MPGameInfo'.static.CleanMapName(CurrentLevel);
	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	// End:0x17A
	if(__NFUN_130__(__NFUN_119__(GameClass, none), __NFUN_123__(GameClass.default.MapListType, "")))
	{
		MapListClass = Class<MapList>(DynamicLoadObject(GameClass.default.MapListType, Class'Core.Class'));
		// End:0x17A
		if(__NFUN_119__(MapListClass, none))
		{
			i = 0;
			J0xCF:

			// End:0x17A [Loop If]
			if(__NFUN_130__(__NFUN_150__(i, 32), __NFUN_123__(MapListClass.default.Maps[i], "")))
			{
				LevelName = MapListClass.default.Maps[i];
				CleanLevelName = Class'MultiBase.MPGameInfo'.static.CleanMapName(LevelName);
				MapCombo.AddItem(CleanLevelName, LevelName);
				// End:0x170
				if(__NFUN_124__(CurrentLevel, CleanLevelName))
				{
					MapCombo.SetSelectedIndex(i);
					bHasCurrentMap = true;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xCF;
			}
		}
	}
	// End:0x195
	if(__NFUN_129__(bHasCurrentMap))
	{
		MapCombo.SetSelectedIndex(0);
	}
	return;
}
