Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboListItem.Compare'
function Compare()
{
	local @NULL t;

	TI = UWindowComboListItem(t);
	BI = UWindowComboListItem(B);
	// End:0x98
	if(__NFUN_154__(TI.SortWeight, BI.SortWeight))
	{
		TS = __NFUN_235__(TI.Value);
		BS = __NFUN_235__(BI.Value);
		// End:0x7E
		if(__NFUN_122__(TS, BS))
		{
			return 0;
		}
		// End:0x93
		if(__NFUN_115__(TS, BS))
		{
			return -1;
		}
		return 1;		
	}
	else
	{
		return __NFUN_147__(TI.SortWeight, BI.SortWeight);
	}
	return;
}
