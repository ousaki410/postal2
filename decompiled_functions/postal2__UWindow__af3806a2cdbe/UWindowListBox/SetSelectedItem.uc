Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.SetSelectedItem'
function SetSelectedItem()
{
	local @NULL NewSelected;

	// End:0x67
	if(__NFUN_130__(__NFUN_119__(NewSelected, none), __NFUN_119__(SelectedItem, NewSelected)))
	{
		// End:0x38
		if(__NFUN_119__(SelectedItem, none))
		{
			SelectedItem.bSelected = false;
		}
		SelectedItem = NewSelected;
		// End:0x5F
		if(__NFUN_119__(SelectedItem, none))
		{
			SelectedItem.bSelected = true;
		}
		Notify(2);
	}
	return;
}
