Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGridColumn.Click'
function Click()
{
	local float X;

	// End:0x67
	if(__NFUN_176__(Y, float(12)))
	{
		// End:0x64
		if(__NFUN_178__(X, float(__NFUN_249__(int(__NFUN_175__(WinWidth, float(5))), int(__NFUN_175__(__NFUN_175__(ParentWindow.WinWidth, WinLeft), float(5)))))))
		{
			UWindowGrid(ParentWindow.ParentWindow).SortColumn(self);
		}		
	}
	else
	{
		Row = __NFUN_146__(int(__NFUN_172__(float(int(__NFUN_175__(Y, float(12)))), UWindowGrid(ParentWindow.ParentWindow).RowHeight)), UWindowGrid(ParentWindow.ParentWindow).TopRow);
		UWindowGrid(ParentWindow.ParentWindow).SelectRow(Row);
	}
	return;
}
