Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowConsoleWindow.SetDimensions'
function SetDimensions()
{
	// End:0x2D
	if(__NFUN_176__(ParentWindow.WinWidth, float(500)))
	{
		SetSize(200.0000000, 150.0000000);		
	}
	else
	{
		SetSize(410.0000000, 310.0000000);
	}
	WinLeft = __NFUN_175__(__NFUN_172__(ParentWindow.WinWidth, float(2)), __NFUN_172__(WinWidth, float(2)));
	WinTop = __NFUN_175__(__NFUN_172__(ParentWindow.WinHeight, float(2)), __NFUN_172__(WinHeight, float(2)));
	return;
}
