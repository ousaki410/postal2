Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.SetMap'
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
	SummaryWindow.Clear();
	MapTitle = "";
	// End:0x118
	if(__NFUN_119__(L, none))
	{
		ScreenshotWindow.SetMap(L);
		// End:0xCD
		if(__NFUN_123__(L.Description, ""))
		{
			SummaryWindow.AddText(L.Description);			
		}
		else
		{
			SummaryWindow.AddText(MapDescriptionMissingText);
		}
		// End:0x10D
		if(__NFUN_123__(L.Title, ""))
		{
			MapTitle = L.Title;			
		}
		else
		{
			MapTitle = MapTitleMissingText;
		}
	}
	return;
}
