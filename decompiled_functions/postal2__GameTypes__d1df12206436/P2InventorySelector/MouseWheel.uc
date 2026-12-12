Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.MouseWheel'
function MouseWheel()
{
	local int offset;

	Row = -1;
	// End:0x28
	if(__NFUN_151__(SelectedLeftArrow, -1))
	{
		Row = SelectedLeftArrow;		
	}
	else
	{
		// End:0x45
		if(__NFUN_151__(SelectedRightArrow, -1))
		{
			Row = SelectedRightArrow;			
		}
		else
		{
			// End:0x6A
			if(__NFUN_151__(SelectedItem, -1))
			{
				Row = DisplayItems[SelectedItem].RowIndex;
			}
		}
	}
	// End:0x89
	if(__NFUN_155__(Row, -1))
	{
		ScrollRow(Row, offset);
	}
	return;
}
