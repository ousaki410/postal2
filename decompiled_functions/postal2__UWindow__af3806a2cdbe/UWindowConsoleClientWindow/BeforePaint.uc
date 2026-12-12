Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowConsoleClientWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UWindowWindow).BeforePaint(C, X, Y);
	EditControl.SetSize(WinWidth, 17.0000000);
	EditControl.WinLeft = 0.0000000;
	EditControl.WinTop = __NFUN_175__(WinHeight, EditControl.WinHeight);
	EditControl.EditBoxWidth = WinWidth;
	TextArea.SetSize(WinWidth, __NFUN_175__(WinHeight, EditControl.WinHeight));
	return;
}
