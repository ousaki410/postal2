Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBar.Paint'
function Paint()
{
	local @NULL C;

	DrawMenuBar(C);
	i = UWindowMenuBarItem(Items.Next);
	J0x24:

	// End:0x12D [Loop If]
	if(__NFUN_119__(i, none))
	{
		C.Font = Root.Fonts[0];
		TextSize(C, RemoveAmpersand(i.Caption), W, H);
		// End:0xC9
		if(i.bHelp)
		{
			DrawItem(C, i, __NFUN_175__(WinWidth, __NFUN_174__(W, float(Spacing))), 1.0000000, __NFUN_174__(W, float(Spacing)), 14.0000000);			
		}
		else
		{
			DrawItem(C, i, X, 1.0000000, __NFUN_174__(W, float(Spacing)), 14.0000000);
			X = __NFUN_174__(__NFUN_174__(X, W), float(Spacing));
		}
		i = UWindowMenuBarItem(i.Next);
		// [Loop Continue]
		goto J0x24;
	}
	return;
}
