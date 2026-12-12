Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGridColumn.DoubleClick'
function DoubleClick()
{
	local float X;

	// End:0x21
	if(__NFUN_176__(Y, float(12)))
	{
		Click(X, Y);		
	}
	else
	{
		Row = __NFUN_146__(int(__NFUN_172__(float(int(__NFUN_175__(Y, float(12)))), UWindowGrid(ParentWindow.ParentWindow).RowHeight)), UWindowGrid(ParentWindow.ParentWindow).TopRow);
		UWindowGrid(ParentWindow.ParentWindow).DoubleClickRow(Row);
	}
	return;
}
