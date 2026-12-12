Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.ResolutionChanged'
function ResolutionChanged()
{
	local float W;

	// End:0x81
	if(__NFUN_119__(Items, none))
	{
		i = UWindowMenuBarItem(Items.Next);
		J0x24:

		// End:0x81 [Loop If]
		if(__NFUN_119__(i, none))
		{
			// End:0x65
			if(__NFUN_119__(i.Menu, none))
			{
				i.Menu.ResolutionChanged(W, H);
			}
			i = UWindowMenuBarItem(i.Next);
			// [Loop Continue]
			goto J0x24;
		}
	}
	super(UWindowWindow).ResolutionChanged(W, H);
	return;
}
