Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMenuBar.NotifyBeforeLevelChange'
function NotifyBeforeLevelChange()
{
	local @NULL i;

	i = UWindowMenuBarItem(Items.Next);
	J0x19:

	// End:0x6C [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x50
		if(__NFUN_119__(i.Menu, none))
		{
			i.Menu.NotifyBeforeLevelChange();
		}
		i = UWindowMenuBarItem(i.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return;
}
