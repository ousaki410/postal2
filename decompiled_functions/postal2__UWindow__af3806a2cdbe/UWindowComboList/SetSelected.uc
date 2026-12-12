Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboList.SetSelected'
function SetSelected()
{
	local float X;

	Count = 0;
	item = UWindowComboListItem(Items.Next);
	J0x20:

	// End:0x4E [Loop If]
	if(__NFUN_119__(item, none))
	{
		__NFUN_165__(Count);
		item = UWindowComboListItem(item.Next);
		// [Loop Continue]
		goto J0x20;
	}
	i = int(__NFUN_174__(float(__NFUN_145__(int(__NFUN_175__(Y, float(VBorder))), ItemHeight)), VertSB.pos));
	// End:0x91
	if(__NFUN_150__(i, 0))
	{
		i = 0;
	}
	// End:0xE6
	if(__NFUN_179__(float(i), __NFUN_174__(VertSB.pos, float(__NFUN_249__(Count, MaxVisible)))))
	{
		i = int(__NFUN_175__(__NFUN_174__(VertSB.pos, float(__NFUN_249__(Count, MaxVisible))), float(1)));
	}
	NewSelected = UWindowComboListItem(Items.FindEntry(i));
	// End:0x134
	if(__NFUN_119__(NewSelected, Selected))
	{
		// End:0x129
		if(__NFUN_114__(NewSelected, none))
		{
			Selected = none;			
		}
		else
		{
			Selected = NewSelected;
		}
	}
	return;
}
