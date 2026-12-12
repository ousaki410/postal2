Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	MaxWidth = 100.0000000;
	Count = 0;
	C.Font = Root.Fonts[0];
	C.SetPos(0.0000000, 0.0000000);
	i = UWindowPulldownMenuItem(Items.Next);
	J0x63:

	// End:0xD4 [Loop If]
	if(__NFUN_119__(i, none))
	{
		__NFUN_165__(Count);
		TextSize(C, RemoveAmpersand(i.Caption), W, H);
		// End:0xB8
		if(__NFUN_177__(W, MaxWidth))
		{
			MaxWidth = W;
		}
		i = UWindowPulldownMenuItem(i.Next);
		// [Loop Continue]
		goto J0x63;
	}
	WinWidth = __NFUN_174__(MaxWidth, float(__NFUN_144__(__NFUN_146__(HBorder, TextBorder), 2)));
	WinHeight = __NFUN_174__(float(__NFUN_144__(ItemHeight, Count)), float(__NFUN_144__(VBorder, 2)));
	// End:0x179
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(UWindowMenuBarItem(Owner), none), UWindowMenuBarItem(Owner).bHelp), __NFUN_177__(__NFUN_174__(WinLeft, WinWidth), ParentWindow.WinWidth)))
	{
		WinLeft = __NFUN_175__(ParentWindow.WinWidth, WinWidth);
	}
	// End:0x1F7
	if(__NFUN_119__(UWindowPulldownMenuItem(Owner), none))
	{
		i = UWindowPulldownMenuItem(Owner);
		// End:0x1F7
		if(__NFUN_177__(__NFUN_174__(WinWidth, WinLeft), ParentWindow.WinWidth))
		{
			WinLeft = __NFUN_175__(__NFUN_174__(i.Owner.WinLeft, float(i.Owner.HBorder)), WinWidth);
		}
	}
	return;
}
