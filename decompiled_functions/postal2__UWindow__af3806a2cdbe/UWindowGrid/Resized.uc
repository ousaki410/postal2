Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGrid.Resized'
function Resized()
{
	local float offset;

	TotalWidth = 0.0000000;
	colColumn = FirstColumn;
	J0x16:

	// End:0x53 [Loop If]
	if(__NFUN_119__(colColumn, none))
	{
		TotalWidth = __NFUN_174__(TotalWidth, colColumn.WinWidth);
		colColumn = colColumn.NextColumn;
		// [Loop Continue]
		goto J0x16;
	}
	// End:0x91
	if(__NFUN_129__(bSizingColumn))
	{
		HorizSB.SetRange(0.0000000, TotalWidth, __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth), 10.0000000);
	}
	// End:0xBF
	if(__NFUN_129__(HorizSB.bDisabled))
	{
		HorizSB.ShowWindow();
		bShowHorizSB = true;		
	}
	else
	{
		HorizSB.HideWindow();
		bShowHorizSB = false;
		HorizSB.pos = 0.0000000;
	}
	ClientArea.WinTop = 0.0000000;
	ClientArea.WinLeft = 0.0000000;
	ClientArea.WinWidth = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);
	// End:0x166
	if(bShowHorizSB)
	{
		ClientArea.WinHeight = __NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth);		
	}
	else
	{
		ClientArea.WinHeight = WinHeight;
	}
	// End:0x1FC
	if(bShowHorizSB)
	{
		HorizSB.WinTop = __NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth);
		HorizSB.WinLeft = 0.0000000;
		HorizSB.WinWidth = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);
		HorizSB.WinHeight = LookAndFeel.Size_ScrollbarWidth;
	}
	VertSB.WinTop = 0.0000000;
	VertSB.WinLeft = __NFUN_175__(WinWidth, LookAndFeel.Size_ScrollbarWidth);
	VertSB.WinWidth = LookAndFeel.Size_ScrollbarWidth;
	// End:0x281
	if(bShowHorizSB)
	{
		VertSB.WinHeight = __NFUN_175__(WinHeight, LookAndFeel.Size_ScrollbarWidth);		
	}
	else
	{
		VertSB.WinHeight = WinHeight;
	}
	// End:0x2BC
	if(bShowHorizSB)
	{
		offset = __NFUN_175__(1.0000000, HorizSB.pos);		
	}
	else
	{
		offset = 1.0000000;
	}
	colColumn = FirstColumn;
	J0x2D2:

	// End:0x34B [Loop If]
	if(__NFUN_119__(colColumn, none))
	{
		colColumn.WinLeft = offset;
		colColumn.WinTop = 0.0000000;
		colColumn.WinHeight = WinHeight;
		offset = __NFUN_174__(offset, colColumn.WinWidth);
		colColumn = colColumn.NextColumn;
		// [Loop Continue]
		goto J0x2D2;
	}
	return;
}
