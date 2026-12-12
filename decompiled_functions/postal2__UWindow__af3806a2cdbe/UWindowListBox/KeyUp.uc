Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.KeyUp'
function KeyUp()
{
	local int Key;

	// End:0x53
	if(__NFUN_132__(__NFUN_154__(Key, 200), __NFUN_154__(Key, 78)))
	{
		// End:0x50
		if(__NFUN_119__(SelectedItem.Prev.Prev, none))
		{
			SetSelectedItem(UWindowListBoxItem(SelectedItem.Prev));
		}		
	}
	else
	{
		// End:0x9D
		if(__NFUN_132__(__NFUN_154__(Key, 201), __NFUN_154__(Key, 80)))
		{
			// End:0x9A
			if(__NFUN_119__(SelectedItem.Next, none))
			{
				SetSelectedItem(UWindowListBoxItem(SelectedItem.Next));
			}			
		}
		else
		{
			// End:0xEF
			if(__NFUN_132__(__NFUN_154__(Key, 205), __NFUN_154__(Key, 13)))
			{
				// End:0xEF
				if(__NFUN_130__(__NFUN_119__(OwnerWindow, none), OwnerWindow.__NFUN_303__('UWindowDialogClientWindow')))
				{
					UWindowDialogClientWindow(OwnerWindow).Notify(self, 1);
				}
			}
		}
	}
	super(UWindowWindow).KeyUp(Key, X, Y);
	return;
}
