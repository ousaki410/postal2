Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.MakeSelectedVisible'
function MakeSelectedVisible()
{
	local @NULL CurItem;

	VertSB.SetRange(0.0000000, float(Items.CountShown()), float(int(__NFUN_172__(WinHeight, ItemHeight))));
	// End:0x42
	if(__NFUN_114__(SelectedItem, none))
	{
		return;
	}
	i = 0;
	CurItem = Items.Next;
	J0x5D:

	// End:0xAA [Loop If]
	if(__NFUN_119__(CurItem, none))
	{
		// End:0x7A
		if(__NFUN_114__(CurItem, SelectedItem))
		{
			// [Explicit Break]
			goto J0xAA;
		}
		// End:0x93
		if(CurItem.ShowThisItem())
		{
			__NFUN_165__(i);
		}
		CurItem = CurItem.Next;
		// [Loop Continue]
		goto J0x5D;
	}
	J0xAA:

	VertSB.Show(float(i));
	return;
}
