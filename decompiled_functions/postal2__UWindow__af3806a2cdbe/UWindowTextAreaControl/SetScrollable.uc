Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTextAreaControl.SetScrollable'
function SetScrollable()
{
	local bool newScrollable;

	bScrollable = newScrollable;
	// End:0x5A
	if(newScrollable)
	{
		VertSB = UWindowVScrollbar(CreateWindow(Class'UWindow.UWindowVScrollbar', __NFUN_175__(WinWidth, float(12)), 0.0000000, 12.0000000, WinHeight));
		VertSB.bAlwaysOnTop = true;		
	}
	else
	{
		// End:0x7B
		if(__NFUN_119__(VertSB, none))
		{
			VertSB.Close();
			VertSB = none;
		}
	}
	return;
}
