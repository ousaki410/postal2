Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.Created'
function Created()
{
	super.Created();
	Splitter = UWindowVSplitter(CreateWindow(Class'UWindow.UWindowVSplitter', 0.0000000, 0.0000000, WinWidth, WinHeight));
	SetupClient = UBrowserIRCSetupClient(Splitter.CreateWindow(Class'UBrowser.UBrowserIRCSetupClient', 0.0000000, 0.0000000, WinWidth, WinHeight, self));
	TextArea.SetParent(Splitter);
	Splitter.TopClientWindow = SetupClient;
	Splitter.BottomClientWindow = TextArea;
	Splitter.SplitPos = 55.0000000;
	Splitter.MaxSplitPos = 75.0000000;
	Splitter.MinWinHeight = 0.0000000;
	Splitter.bSizable = true;
	Splitter.bBottomGrow = true;
	Setup();
	return;
}
