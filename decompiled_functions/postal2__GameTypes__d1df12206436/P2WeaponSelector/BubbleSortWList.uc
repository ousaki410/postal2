Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.BubbleSortWList'
final function BubbleSortWList()
{
	local int GroupIdx;

	// End:0x22
	if(__NFUN_132__(__NFUN_150__(GroupIdx, 0), __NFUN_151__(GroupIdx, __NFUN_147__(WeaponGroups.Length, 1))))
	{
		return;
	}
	A = 0;
	J0x29:

	// End:0x12A [Loop If]
	if(__NFUN_150__(A, WeaponGroups[GroupIdx].WList.Length))
	{
		B = A;
		J0x4F:

		// End:0x120 [Loop If]
		if(__NFUN_150__(B, WeaponGroups[GroupIdx].WList.Length))
		{
			// End:0x116
			if(__NFUN_151__(int(WeaponGroups[GroupIdx].WList[A].default.GroupOffset), int(WeaponGroups[GroupIdx].WList[B].default.GroupOffset)))
			{
				tmp = WeaponGroups[GroupIdx].WList[A];
				WeaponGroups[GroupIdx].WList[A] = WeaponGroups[GroupIdx].WList[B];
				WeaponGroups[GroupIdx].WList[B] = tmp;
			}
			__NFUN_165__(B);
			// [Loop Continue]
			goto J0x4F;
		}
		__NFUN_165__(A);
		// [Loop Continue]
		goto J0x29;
	}
	return;
}
