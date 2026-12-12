Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.PaintColumn'
function PaintColumn()
{
	local @NULL C;

	C.Font = Root.Fonts[8];
	List = UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).PingedList;
	// End:0x54
	if(__NFUN_114__(List, none))
	{
		Count = 0;		
	}
	else
	{
		Count = List.Count();
	}
	// End:0x8B
	if(bShowHorizSB)
	{
		BottomMargin = int(LookAndFeel.Size_ScrollbarWidth);		
	}
	else
	{
		BottomMargin = 0;
	}
	TopMargin = LookAndFeel.ColumnHeadingHeight;
	Visible = int(__NFUN_172__(__NFUN_175__(WinHeight, float(__NFUN_146__(TopMargin, BottomMargin))), RowHeight));
	VertSB.SetRange(0.0000000, float(__NFUN_146__(Count, 1)), float(Visible));
	TopRow = int(VertSB.pos);
	Skipped = 0;
	List = UBrowserServerList(List.Next);
	// End:0x244
	if(__NFUN_119__(List, none))
	{
		Y = 1.0000000;
		J0x13B:

		// End:0x244 [Loop If]
		if(__NFUN_130__(__NFUN_176__(Y, __NFUN_175__(__NFUN_175__(__NFUN_174__(RowHeight, WinHeight), RowHeight), float(__NFUN_146__(TopMargin, BottomMargin)))), __NFUN_119__(List, none)))
		{
			// End:0x221
			if(__NFUN_179__(float(Skipped), VertSB.pos))
			{
				// End:0x1E7
				if(__NFUN_114__(List, SelectedServer))
				{
					Column.DrawStretchedTexture(C, 0.0000000, __NFUN_174__(__NFUN_175__(Y, float(1)), float(TopMargin)), Column.WinWidth, __NFUN_174__(RowHeight, float(1)), Texture'UBrowser.Icons.Highlight');
				}
				DrawCell(C, 2.0000000, __NFUN_174__(Y, float(TopMargin)), Column, List);
				Y = __NFUN_174__(Y, RowHeight);
			}
			__NFUN_165__(Skipped);
			List = UBrowserServerList(List.Next);
			// [Loop Continue]
			goto J0x13B;
		}
	}
	return;
}
