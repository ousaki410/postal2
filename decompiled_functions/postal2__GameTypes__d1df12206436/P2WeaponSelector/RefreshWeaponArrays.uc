Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.RefreshWeaponArrays'
protected final function RefreshWeaponArrays()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x115 [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		j = 0;
		J0x1E:

		// End:0x10B [Loop If]
		if(__NFUN_150__(j, WeaponGroups[i].WList.Length))
		{
			// End:0x101
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(WeaponGroups[i].WList[j], none), WeaponGroups[i].WList[j].bDeleteMe), __NFUN_114__(PlayerOwner.Pawn.FindInventoryType(WeaponGroups[i].WList[j].Class), none)))
			{
				WeaponGroups[i].WList.Remove(j, 1);
				__NFUN_166__(j);
				// End:0x101
				if(__NFUN_154__(WeaponGroups[i].WList.Length, 0))
				{
					WeaponGroups.Remove(i, 1);
					__NFUN_166__(i);
				}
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
