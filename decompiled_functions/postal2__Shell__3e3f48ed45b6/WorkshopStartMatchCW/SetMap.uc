Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.SetMap'
function SetMap()
{
	local string MapName;

	i = __NFUN_126__(__NFUN_235__(MapName), ".FUK");
	// End:0x36
	if(__NFUN_155__(i, -1))
	{
		MapName = __NFUN_128__(MapName, i);
	}
	WorkshopStartGameCW(BotmatchParent).SelectedMap = MapName;
	L = LevelSummary(DynamicLoadObject(__NFUN_112__(MapName, ".LevelSummary"), Class'Engine.LevelSummary'));
	SummaryWindow.Clear();
	MapTitle = "";
	// End:0x15C
	if(__NFUN_119__(L, none))
	{
		// End:0xC5
		if(__NFUN_114__(L.Screenshot, none))
		{
			L.Screenshot = DefaultMapPreview;
		}
		ScreenshotWindow.SetMap(L);
		// End:0x10E
		if(__NFUN_123__(L.Description, ""))
		{
			SummaryWindow.AddText(L.Description);			
		}
		else
		{
			SummaryWindow.AddText(MapDescriptionMissingText);
		}
		// End:0x14E
		if(__NFUN_123__(L.Title, ""))
		{
			MapTitle = L.Title;			
		}
		else
		{
			MapTitle = MapTitleMissingText;
		}		
	}
	else
	{
		// End:0x193
		if(__NFUN_122__(MapName, Class'Shell.WorkshopMapListCW'.default.DefaultText))
		{
			SummaryWindow.AddText(DefaultMapDescriptionText);
			MapTitle = DefaultMapTitleText;
		}
	}
	return;
}
