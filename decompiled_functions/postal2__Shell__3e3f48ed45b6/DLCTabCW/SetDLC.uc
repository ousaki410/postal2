Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCTabCW.SetDLC'
function SetDLC()
{
	local @NULL L;

	SummaryWindow.Clear();
	MapTitle = "";
	// End:0xB6
	if(__NFUN_119__(L, none))
	{
		ScreenshotWindow.SetMap(L);
		// End:0x6B
		if(__NFUN_123__(L.Description, ""))
		{
			SummaryWindow.AddText(L.Description);			
		}
		else
		{
			SummaryWindow.AddText(MapDescriptionMissingText);
		}
		// End:0xAB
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
