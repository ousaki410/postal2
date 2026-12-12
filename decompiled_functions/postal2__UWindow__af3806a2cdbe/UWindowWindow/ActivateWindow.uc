Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.ActivateWindow'
final function ActivateWindow()
{
	local int depth;

	// End:0x1E
	if(__NFUN_114__(self, Root))
	{
		// End:0x1C
		if(__NFUN_154__(depth, 0))
		{
			FocusWindow();
		}
		return;
	}
	// End:0x29
	if(WaitModal())
	{
		return;
	}
	// End:0x54
	if(__NFUN_129__(bAlwaysBehind))
	{
		ParentWindow.HideChildWindow(self);
		ParentWindow.ShowChildWindow(self);
	}
	// End:0xDD
	if(__NFUN_129__(__NFUN_132__(bTransient, bTransientNoDeactivate)))
	{
		// End:0xAC
		if(__NFUN_130__(__NFUN_119__(ParentWindow.ActiveWindow, none), __NFUN_119__(ParentWindow.ActiveWindow, self)))
		{
			ParentWindow.ActiveWindow.Deactivated();
		}
		ParentWindow.ActiveWindow = self;
		ParentWindow.super(UWindowWindow).ActivateWindow(__NFUN_146__(depth, 1), false);
		Activated();		
	}
	else
	{
		ParentWindow.super(UWindowWindow).ActivateWindow(__NFUN_146__(depth, 1), true);
	}
	// End:0x106
	if(__NFUN_154__(depth, 0))
	{
		FocusWindow();
	}
	return;
}
