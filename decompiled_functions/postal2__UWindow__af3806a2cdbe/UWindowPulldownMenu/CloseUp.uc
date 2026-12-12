Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.CloseUp'
function CloseUp()
{
	local bool bByOwner;

	// End:0x53
	if(__NFUN_129__(bByOwner))
	{
		// End:0x2F
		if(__NFUN_119__(UWindowPulldownMenuItem(Owner), none))
		{
			UWindowPulldownMenuItem(Owner).CloseUp();
		}
		// End:0x53
		if(__NFUN_119__(UWindowMenuBarItem(Owner), none))
		{
			UWindowMenuBarItem(Owner).CloseUp();
		}
	}
	i = UWindowPulldownMenuItem(Items.Next);
	J0x6C:

	// End:0xC0 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0xA4
		if(__NFUN_119__(i.SubMenu, none))
		{
			i.SubMenu.CloseUp(true);
		}
		i = UWindowPulldownMenuItem(i.Next);
		// [Loop Continue]
		goto J0x6C;
	}
	return;
}
