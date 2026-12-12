Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowPulldownMenu.PerformSelect'
function PerformSelect()
{
	local @NULL NewSelected;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(Selected, none), __NFUN_119__(NewSelected, Selected)))
	{
		Selected.DeSelect();
	}
	// End:0x40
	if(__NFUN_114__(NewSelected, none))
	{
		Selected = none;		
	}
	else
	{
		// End:0x8F
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Selected, NewSelected), __NFUN_123__(NewSelected.Caption, "-")), __NFUN_129__(NewSelected.bDisabled)))
		{
			LookAndFeel.PlayMenuSound(self, 2);
		}
		Selected = NewSelected;
		// End:0xBF
		if(__NFUN_119__(Selected, none))
		{
			Selected.Select();
			Select(Selected);
		}
	}
	return;
}
