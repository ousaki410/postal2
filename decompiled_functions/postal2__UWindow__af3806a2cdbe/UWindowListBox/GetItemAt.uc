Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.GetItemAt'
function GetItemAt()
{
	local float MouseX;

	// End:0x20
	if(__NFUN_132__(__NFUN_176__(MouseX, float(0)), __NFUN_177__(MouseX, WinWidth)))
	{
		return none;
	}
	CurItem = Items.Next;
	i = 0;
	J0x3B:

	// End:0x92 [Loop If]
	if(__NFUN_130__(__NFUN_119__(CurItem, none), __NFUN_176__(float(i), VertSB.pos)))
	{
		// End:0x7B
		if(CurItem.ShowThisItem())
		{
			__NFUN_165__(i);
		}
		CurItem = CurItem.Next;
		// [Loop Continue]
		goto J0x3B;
	}
	Y = 0.0000000;
	J0x9D:

	// End:0x126 [Loop If]
	if(__NFUN_130__(__NFUN_176__(Y, WinHeight), __NFUN_119__(CurItem, none)))
	{
		// End:0x10F
		if(CurItem.ShowThisItem())
		{
			// End:0xFD
			if(__NFUN_130__(__NFUN_179__(MouseY, Y), __NFUN_178__(MouseY, __NFUN_174__(Y, ItemHeight))))
			{
				return UWindowListBoxItem(CurItem);
			}
			Y = __NFUN_174__(Y, ItemHeight);
		}
		CurItem = CurItem.Next;
		// [Loop Continue]
		goto J0x9D;
	}
	return none;
	return;
}
