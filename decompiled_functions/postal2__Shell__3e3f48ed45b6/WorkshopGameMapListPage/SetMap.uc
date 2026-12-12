Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListPage.SetMap'
function SetMap()
{
	local string MapName;

	i = __NFUN_126__(__NFUN_235__(MapName), ".FUK");
	// End:0x36
	if(__NFUN_155__(i, -1))
	{
		MapName = __NFUN_128__(MapName, i);
	}
	L = LevelSummary(DynamicLoadObject(__NFUN_112__(MapName, ".LevelSummary"), Class'Engine.LevelSummary'));
	// End:0x81
	if(__NFUN_119__(L, none))
	{
		ScreenshotWindow.SetMap(L);
	}
	return;
}
