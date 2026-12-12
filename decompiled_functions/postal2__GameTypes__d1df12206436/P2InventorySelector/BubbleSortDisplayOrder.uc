Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.BubbleSortDisplayOrder'
function BubbleSortDisplayOrder()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x102 [Loop If]
	if(__NFUN_150__(i, DisplayItems.Length))
	{
		j = 0;
		J0x1E:

		// End:0xF8 [Loop If]
		if(__NFUN_150__(j, DisplayItems.Length))
		{
			// End:0xEE
			if(__NFUN_130__(__NFUN_130__(__NFUN_154__(DisplayItems[i].RowIndex, DisplayItems[j].RowIndex), __NFUN_150__(DisplayItems[i].SortOrder, DisplayItems[j].SortOrder)), __NFUN_151__(DisplayItems[i].ColIndex, DisplayItems[j].ColIndex)))
			{
				k = DisplayItems[i].ColIndex;
				DisplayItems[i].ColIndex = DisplayItems[j].ColIndex;
				DisplayItems[j].ColIndex = k;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x1E;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
