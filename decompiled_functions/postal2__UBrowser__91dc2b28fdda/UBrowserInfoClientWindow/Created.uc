Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserInfoClientWindow.Created'
function Created()
{
	Initialized = false;
	super(UWindowWindow).Created();
	HSplitter = UWindowHSplitter(CreateWindow(Class'UWindow.UWindowHSplitter', 0.0000000, 0.0000000, WinWidth, WinHeight));
	VSplitter = UWindowVSplitter(HSplitter.CreateWindow(Class'UWindow.UWindowVSplitter', 0.0000000, 0.0000000, WinWidth, WinHeight));
	HSplitter.LeftClientWindow = VSplitter;
	HSplitter.RightClientWindow = UBrowserScreenshotCW(HSplitter.CreateWindow(Class'UBrowser.UBrowserScreenshotCW', 0.0000000, 0.0000000, WinWidth, WinHeight));
	HSplitter.bSizable = false;
	VSplitter.TopClientWindow = UBrowserPlayerGrid(VSplitter.CreateWindow(Class'UBrowser.UBrowserPlayerGrid', 0.0000000, 0.0000000, WinWidth, WinHeight));
	VSplitter.BottomClientWindow = UBrowserRulesGrid(HSplitter.CreateWindow(Class'UBrowser.UBrowserRulesGrid', 0.0000000, 0.0000000, WinWidth, WinHeight));
	return;
}
