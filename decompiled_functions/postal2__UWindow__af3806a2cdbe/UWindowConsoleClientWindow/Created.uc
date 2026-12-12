Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowConsoleClientWindow.Created'
function Created()
{
	TextArea = UWindowConsoleTextAreaControl(CreateWindow(Class'UWindow.UWindowConsoleTextAreaControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
	EditControl = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 0.0000000, __NFUN_175__(WinHeight, float(16)), WinWidth, 16.0000000));
	EditControl.SetFont(0);
	EditControl.SetValue("Test");
	EditControl.SetNumericOnly(false);
	EditControl.SetMaxLength(400);
	EditControl.SetHistory(true);
	Cursor = Root.NormalCursor;
	return;
}
