Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.Paint'
function Paint()
{
	local @NULL C;

	DrawMenuBackground(C);
	Count = 0;
	i = UWindowPulldownMenuItem(Items.Next);
	J0x2B:

	// End:0x9E [Loop If]
	if(__NFUN_119__(i, none))
	{
		DrawItem(C, i, float(HBorder), float(__NFUN_146__(VBorder, __NFUN_144__(ItemHeight, Count))), __NFUN_175__(WinWidth, float(__NFUN_144__(2, HBorder))), float(ItemHeight));
		__NFUN_165__(Count);
		i = UWindowPulldownMenuItem(i.Next);
		// [Loop Continue]
		goto J0x2B;
	}
	return;
}
