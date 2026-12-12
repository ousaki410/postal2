Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.FocusOtherWindow'
function FocusOtherWindow()
{
	local @NULL W;

	// End:0x19
	if(bChangePending)
	{
		bChangePending = false;
		Notify(1);
	}
	// End:0x3B
	if(__NFUN_119__(NotifyOwner, none))
	{
		NotifyOwner.FocusOtherWindow(W);		
	}
	else
	{
		super(UWindowWindow).FocusOtherWindow(W);
	}
	return;
}
