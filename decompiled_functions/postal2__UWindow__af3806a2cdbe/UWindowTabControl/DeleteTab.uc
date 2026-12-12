Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControl.DeleteTab'
function DeleteTab()
{
	local @NULL tab;

	NextTab = UWindowTabControlItem(tab.Next);
	PrevTab = UWindowTabControlItem(tab.Prev);
	tab.Remove();
	// End:0xA1
	if(__NFUN_114__(SelectedTab, tab))
	{
		// End:0x88
		if(bSelectNearestTabOnRemove)
		{
			tab = NextTab;
			// End:0x7A
			if(__NFUN_114__(tab, none))
			{
				tab = PrevTab;
			}
			GotoTab(tab);			
		}
		else
		{
			GotoTab(UWindowTabControlItem(Items.Next));
		}
	}
	return;
}
