Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapListCW.Resized'
function Resized()
{
	MapList.WinWidth = WinWidth;
	MapList.WinHeight = __NFUN_175__(WinHeight, float(46));
	MapList.VertSB.WinLeft = __NFUN_175__(MapList.WinWidth, MapList.VertSB.WinWidth);
	MapList.VertSB.WinHeight = MapList.WinHeight;
	CloseButton.WinLeft = __NFUN_175__(WinWidth, float(52));
	CloseButton.WinTop = __NFUN_175__(WinHeight, float(40));
	OKButton.WinLeft = __NFUN_175__(WinWidth, float(120));
	OKButton.WinTop = __NFUN_175__(WinHeight, float(40));
	// End:0x15D
	if(__NFUN_119__(GameCombo, none))
	{
		GameCombo.WinTop = __NFUN_175__(WinHeight, float(40));
		GameCombo.WinWidth = __NFUN_175__(WinWidth, float(130));
		GameCombo.EditBoxWidth = __NFUN_175__(GameCombo.WinWidth, float(75));
	}
	// End:0x1BF
	if(__NFUN_119__(NetworkCombo, none))
	{
		NetworkCombo.WinTop = __NFUN_175__(WinHeight, float(21));
		NetworkCombo.WinWidth = __NFUN_175__(WinWidth, float(130));
		NetworkCombo.EditBoxWidth = __NFUN_175__(GameCombo.WinWidth, float(75));
	}
	return;
}
