Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCTabCW.Created'
function Created()
{
	super(UBrowserPageWindow).Created();
	BotmatchParent = UMenuBotmatchClientWindow(GetParent(Class'UTBrowser.UMenuBotmatchClientWindow'));
	// End:0x60
	if(__NFUN_114__(BotmatchParent, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "Error: Missing UMenuBotmatchClientWindow parent."));
	}
	SummaryWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	SummaryWindow.bAutoScrollbar = true;
	SummaryWindow.bScrollOnResize = false;
	SummaryWindow.bTopCentric = true;
	ScreenshotWindow = UMenuScreenshotCW(CreateWindow(Class'Shell.DLCScreenshotCW', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	NewsWindow = UWindowDynamicTextArea(CreateWindow(Class'UWindow.UWindowDynamicTextArea', 0.0000000, 0.0000000, 100.0000000, 100.0000000));
	NewsWindow.bAutoScrollbar = true;
	NewsWindow.bScrollOnResize = false;
	NewsWindow.AddText(NewsText);
	NewsWindow.SetFont(9);
	return;
}
