Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.MenuCmd'
function MenuCmd()
{
	local int item;

	i = UWindowPulldownMenuItem(Items.Next);
	J0x19:

	// End:0xA5 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x82
		if(__NFUN_154__(j, item))
		{
			PerformSelect(i);
			// End:0x80
			if(__NFUN_130__(__NFUN_123__(i.Caption, "-"), __NFUN_129__(i.bDisabled)))
			{
				BeforeExecuteItem(i);
				ExecuteItem(i);
			}
			return;
		}
		__NFUN_165__(j);
		i = UWindowPulldownMenuItem(i.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return;
}
