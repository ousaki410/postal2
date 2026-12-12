Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControlTabArea.RMouseDown'
function RMouseDown()
{
	local float X;

	LMouseDown(X, Y);
	Count = 0;
	i = UWindowTabControlItem(UWindowTabControl(ParentWindow).Items.Next);
	J0x3E:

	// End:0xCF [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x62
		if(__NFUN_150__(Count, TabOffset))
		{
			__NFUN_165__(Count);			
		}
		else
		{
			// End:0xB3
			if(__NFUN_130__(__NFUN_179__(X, i.TabLeft), __NFUN_178__(X, __NFUN_174__(i.TabLeft, i.TabWidth))))
			{
				i.RightClickTab();
			}
		}
		i = UWindowTabControlItem(i.Next);
		// [Loop Continue]
		goto J0x3E;
	}
	return;
}
