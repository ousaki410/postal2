Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.FindWeaponInWList'
final function FindWeaponInWList()
{
	local @NULL W;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_150__(idx, 0), __NFUN_153__(idx, WeaponGroups.Length)), __NFUN_129__(IsValidWeapon(W))))
	{
		return -1;
	}
	i = 0;
	J0x3C:

	// End:0x87 [Loop If]
	if(__NFUN_150__(i, WeaponGroups[idx].WList.Length))
	{
		// End:0x7D
		if(__NFUN_114__(WeaponGroups[idx].WList[i], W))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3C;
	}
	return -1;
	return;
}
