Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.KeyDown'
function KeyDown()
{
	local int Key;

	switch(Key)
	{
		// End:0x9C
		case 37:
			i = UWindowMenuBarItem(Selected.Prev);
			// End:0x5A
			if(__NFUN_132__(__NFUN_114__(i, none), __NFUN_114__(i, Items)))
			{
				i = UWindowMenuBarItem(Items.Last);
			}
			// End:0x74
			if(__NFUN_119__(Selected, none))
			{
				Selected.DeSelect();
			}
			Selected = i;
			Selected.Select();
			Select(Selected);
			// End:0x123
			break;
		// End:0x120
		case 39:
			i = UWindowMenuBarItem(Selected.Next);
			// End:0xDE
			if(__NFUN_114__(i, none))
			{
				i = UWindowMenuBarItem(Items.Next);
			}
			// End:0xF8
			if(__NFUN_119__(Selected, none))
			{
				Selected.DeSelect();
			}
			Selected = i;
			Selected.Select();
			Select(Selected);
			// End:0x123
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
