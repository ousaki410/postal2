Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGrid.Paint'
function Paint()
{
	local @NULL C;

	X = __NFUN_174__(LastColumn.WinWidth, LastColumn.WinLeft);
	t = GetLookAndFeelTexture();
	DrawUpBevel(C, X, 0.0000000, __NFUN_175__(WinWidth, X), float(LookAndFeel.ColumnHeadingHeight), t);
	// End:0xF5
	if(bShowHorizSB)
	{
		DrawStretchedTextureSegment(C, __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth), __NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth), LookAndFeel.Size_ScrollbarWidth, LookAndFeel.Size_ScrollbarWidth, float(R.X), float(R.Y), float(R.W), float(R.H), t);
	}
	return;
}
