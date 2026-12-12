Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.LMouseDown'
function LMouseDown()
{
	local float X;

	i = UWindowMenuBarItem(Items.Next);
	J0x19:

	// End:0xE7 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0xCB
		if(__NFUN_130__(__NFUN_179__(X, i.ItemLeft), __NFUN_178__(X, __NFUN_174__(i.ItemLeft, i.ItemWidth))))
		{
			// End:0x80
			if(__NFUN_119__(Selected, none))
			{
				Selected.DeSelect();
			}
			// End:0xA4
			if(__NFUN_114__(Selected, i))
			{
				Selected = none;
				Over = i;				
			}
			else
			{
				Selected = i;
				Selected.Select();
			}
			Select(Selected);
			return;
		}
		i = UWindowMenuBarItem(i.Next);
		// [Loop Continue]
		goto J0x19;
	}
	// End:0x101
	if(__NFUN_119__(Selected, none))
	{
		Selected.DeSelect();
	}
	Selected = none;
	Select(Selected);
	return;
}
