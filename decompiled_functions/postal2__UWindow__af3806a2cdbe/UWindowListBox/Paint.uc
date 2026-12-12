Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.Paint'
function Paint()
{
	local @NULL C;

	CurItem = Items.Next;
	i = 0;
	J0x1B:

	// End:0x72 [Loop If]
	if(__NFUN_130__(__NFUN_119__(CurItem, none), __NFUN_176__(float(i), VertSB.pos)))
	{
		// End:0x5B
		if(CurItem.ShowThisItem())
		{
			__NFUN_165__(i);
		}
		CurItem = CurItem.Next;
		// [Loop Continue]
		goto J0x1B;
	}
	Y = 3.0000000;
	J0x7D:

	// End:0x1EC [Loop If]
	if(__NFUN_130__(__NFUN_176__(Y, WinHeight), __NFUN_119__(CurItem, none)))
	{
		// End:0x1D5
		if(CurItem.ShowThisItem())
		{
			OldColor = TextColor;
			// End:0x155
			if(bHotTrack)
			{
				// End:0x155
				if(__NFUN_130__(__NFUN_114__(GetItemAt(MouseX, MouseY), CurItem), __NFUN_119__(CurItem, SelectedItem)))
				{
					TextColor = SelectionColor;
					TextColor.R = byte(__NFUN_250__(0, __NFUN_147__(int(TextColor.R), 96)));
					TextColor.G = byte(__NFUN_250__(0, __NFUN_147__(int(TextColor.G), 96)));
					TextColor.B = byte(__NFUN_250__(0, __NFUN_147__(int(TextColor.B), 96)));
				}
			}
			// End:0x194
			if(VertSB.bWindowVisible)
			{
				DrawItem(C, CurItem, 5.0000000, Y, __NFUN_175__(WinWidth, float(12)), ItemHeight);				
			}
			else
			{
				DrawItem(C, CurItem, 5.0000000, Y, WinWidth, ItemHeight);
			}
			Y = __NFUN_174__(Y, ItemHeight);
			TextColor = OldColor;
		}
		CurItem = CurItem.Next;
		// [Loop Continue]
		goto J0x7D;
	}
	return;
}
