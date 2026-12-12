Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboList.MouseMove'
function MouseMove()
{
	local float X;

	super(UWindowDialogControl).MouseMove(X, Y);
	// End:0x33
	if(__NFUN_177__(Y, WinHeight))
	{
		VertSB.Scroll(1.0000000);
	}
	// End:0x54
	if(__NFUN_176__(Y, float(0)))
	{
		VertSB.Scroll(-1.0000000);
	}
	SetSelected(X, Y);
	FocusWindow();
	return;
}
