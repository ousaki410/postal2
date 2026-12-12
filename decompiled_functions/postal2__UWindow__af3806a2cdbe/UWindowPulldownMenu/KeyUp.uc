Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.KeyUp'
function KeyUp()
{
	local int Key;

	// End:0xCE
	if(__NFUN_130__(__NFUN_153__(Key, 65), __NFUN_152__(Key, 96)))
	{
		i = UWindowPulldownMenuItem(Items.Next);
		J0x33:

		// End:0xCE [Loop If]
		if(__NFUN_119__(i, none))
		{
			// End:0xB2
			if(__NFUN_154__(Key, int(i.HotKey)))
			{
				PerformSelect(i);
				// End:0xB2
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(i, none), __NFUN_123__(i.Caption, "-")), __NFUN_129__(i.bDisabled)))
				{
					BeforeExecuteItem(i);
					ExecuteItem(i);
				}
			}
			i = UWindowPulldownMenuItem(i.Next);
			// [Loop Continue]
			goto J0x33;
		}
	}
	return;
}
