Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.FocusOtherWindow'
function FocusOtherWindow()
{
	local @NULL W;

	super(UWindowWindow).FocusOtherWindow(W);
	// End:0x30
	if(__NFUN_119__(Selected, none))
	{
		// End:0x30
		if(__NFUN_114__(W, Selected.SubMenu))
		{
			return;
		}
	}
	// End:0x5F
	if(__NFUN_119__(UWindowPulldownMenuItem(Owner), none))
	{
		// End:0x5F
		if(__NFUN_114__(UWindowPulldownMenuItem(Owner).Owner, W))
		{
			return;
		}
	}
	// End:0x6E
	if(bWindowVisible)
	{
		CloseUp();
	}
	return;
}
