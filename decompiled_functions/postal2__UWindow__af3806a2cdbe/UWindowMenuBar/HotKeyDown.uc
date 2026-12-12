Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.HotKeyDown'
function HotKeyDown()
{
	local int Key;

	// End:0x14
	if(__NFUN_154__(Key, 18))
	{
		bAltDown = true;
	}
	// End:0xC0
	if(bAltDown)
	{
		i = UWindowMenuBarItem(Items.Next);
		J0x36:

		// End:0xC0 [Loop If]
		if(__NFUN_119__(i, none))
		{
			// End:0xA4
			if(__NFUN_154__(Key, int(i.HotKey)))
			{
				// End:0x75
				if(__NFUN_119__(Selected, none))
				{
					Selected.DeSelect();
				}
				Selected = i;
				Selected.Select();
				Select(Selected);
				bAltDown = false;
				return true;
			}
			i = UWindowMenuBarItem(i.Next);
			// [Loop Continue]
			goto J0x36;
		}
	}
	return false;
	return;
}
