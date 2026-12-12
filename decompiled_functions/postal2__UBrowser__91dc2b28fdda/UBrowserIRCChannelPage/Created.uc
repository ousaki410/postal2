Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCChannelPage.Created'
function Created()
{
	super.Created();
	Splitter = UWindowHSplitter(CreateWindow(Class'UWindow.UWindowHSplitter', 0.0000000, 0.0000000, WinWidth, WinHeight));
	UserList = UBrowserIRCUserListBox(Splitter.CreateWindow(Class'UBrowser.UBrowserIRCUserListBox', 0.0000000, 0.0000000, 100.0000000, WinHeight, self));
	TextArea.SetParent(Splitter);
	Splitter.LeftClientWindow = TextArea;
	Splitter.RightClientWindow = UserList;
	Splitter.SplitPos = __NFUN_175__(Splitter.WinWidth, float(100));
	Splitter.MinWinWidth = 100.0000000;
	return;
}
