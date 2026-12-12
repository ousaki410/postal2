Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.MouseMove'
function MouseMove()
{
	local float X;

	super(UWindowDialogControl).MouseMove(X, Y);
	Over = none;
	i = UWindowMenuBarItem(Items.Next);
	J0x30:

	// End:0xF5 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0xD9
		if(__NFUN_130__(__NFUN_179__(X, i.ItemLeft), __NFUN_178__(X, __NFUN_174__(i.ItemLeft, i.ItemWidth))))
		{
			// End:0xCE
			if(__NFUN_119__(Selected, none))
			{
				// End:0xCB
				if(__NFUN_119__(Selected, i))
				{
					Selected.DeSelect();
					Selected = i;
					Selected.Select();
					Select(Selected);
				}				
			}
			else
			{
				Over = i;
			}
		}
		i = UWindowMenuBarItem(i.Next);
		// [Loop Continue]
		goto J0x30;
	}
	return;
}
