Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.RefreshArrows'
function RefreshArrows()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x8E [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x35
		if(__NFUN_152__(SelectOffset[i], 0))
		{
			bLockLeftArrow[i] = 1;			
		}
		else
		{
			bLockLeftArrow[i] = 0;
		}
		// End:0x76
		if(__NFUN_153__(SelectOffset[i], __NFUN_147__(ItemCount[i], IconsPerRow)))
		{
			bLockRightArrow[i] = 1;
			// [Explicit Continue]
			goto J0x84;
		}
		bLockRightArrow[i] = 0;
		J0x84:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
