Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	VertSB.SetRange(0.0000000, float(Items.CountShown()), float(int(__NFUN_172__(WinHeight, ItemHeight))));
	NewHelpText = DefaultHelpText;
	// End:0x9B
	if(__NFUN_119__(SelectedItem, none))
	{
		OverItem = GetItemAt(MouseX, MouseY);
		// End:0x9B
		if(__NFUN_130__(__NFUN_114__(OverItem, SelectedItem), __NFUN_123__(OverItem.HelpText, "")))
		{
			NewHelpText = OverItem.HelpText;
		}
	}
	// End:0xBD
	if(__NFUN_123__(NewHelpText, HelpText))
	{
		HelpText = NewHelpText;
		Notify(13);
	}
	return;
}
