Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControlTabArea.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0x6F
	if(__NFUN_114__(item, UWindowTabControl(ParentWindow).SelectedTab))
	{
		LookAndFeel.Tab_DrawTab(self, C, true, __NFUN_114__(FirstShown, item), X, Y, W, H, UWindowTabControlItem(item).Caption, bShowText);		
	}
	else
	{
		LookAndFeel.Tab_DrawTab(self, C, false, __NFUN_114__(FirstShown, item), X, Y, W, H, UWindowTabControlItem(item).Caption, bShowText);
	}
	return;
}
