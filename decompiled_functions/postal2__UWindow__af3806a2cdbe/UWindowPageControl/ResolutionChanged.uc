Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPageControl.ResolutionChanged'
function ResolutionChanged()
{
	local float W;

	i = UWindowPageControlPage(Items.Next);
	J0x19:

	// End:0x87 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x6B
		if(__NFUN_130__(__NFUN_119__(i.Page, none), __NFUN_119__(i, SelectedTab)))
		{
			i.Page.ResolutionChanged(W, H);
		}
		i = UWindowPageControlPage(i.Next);
		// [Loop Continue]
		goto J0x19;
	}
	// End:0xB9
	if(__NFUN_119__(SelectedTab, none))
	{
		UWindowPageControlPage(SelectedTab).Page.ResolutionChanged(W, H);
	}
	return;
}
