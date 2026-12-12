Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Resized'
function Resized()
{
	super.Resized();
	// End:0xA4
	if(VSplitter.bWindowVisible)
	{
		VSplitter.SetSize(BodyWidth, BodyHeight);
		VSplitter.WinTop = BodyTop;
		VSplitter.OldWinHeight = VSplitter.WinHeight;
		VSplitter.SplitPos = __NFUN_175__(VSplitter.WinHeight, float(__NFUN_249__(int(__NFUN_171__(VSplitter.WinHeight, 0.6000000)), 350)));		
	}
	else
	{
		Grid.WinTop = BodyTop;
		Grid.WinLeft = BodyLeft;
		Grid.SetSize(BodyWidth, BodyHeight);
	}
	UpdateBevel();
	return;
}
