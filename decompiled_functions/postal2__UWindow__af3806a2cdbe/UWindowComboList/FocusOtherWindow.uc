Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboList.FocusOtherWindow'
function FocusOtherWindow()
{
	local @NULL W;

	super(UWindowWindow).FocusOtherWindow(W);
	// End:0x9E
	if(__NFUN_130__(bWindowVisible, __NFUN_132__(__NFUN_114__(W.ParentWindow, none), __NFUN_130__(__NFUN_130__(__NFUN_119__(W.ParentWindow, self), __NFUN_119__(W.ParentWindow, Owner)), __NFUN_132__(__NFUN_114__(W.ParentWindow.ParentWindow, none), __NFUN_119__(W.ParentWindow.ParentWindow, self))))))
	{
		CloseUp();
	}
	return;
}
