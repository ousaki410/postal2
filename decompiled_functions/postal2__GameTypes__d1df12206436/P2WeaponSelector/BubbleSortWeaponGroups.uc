Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.BubbleSortWeaponGroups'
final function BubbleSortWeaponGroups()
{
	local int A;

	A = 0;
	J0x07:

	// End:0xA4 [Loop If]
	if(__NFUN_150__(A, WeaponGroups.Length))
	{
		B = A;
		J0x22:

		// End:0x9A [Loop If]
		if(__NFUN_150__(B, WeaponGroups.Length))
		{
			// End:0x90
			if(__NFUN_151__(WeaponGroups[A].InvGroup, WeaponGroups[B].InvGroup))
			{
				tmp = WeaponGroups[A];
				WeaponGroups[A] = WeaponGroups[B];
				WeaponGroups[B] = tmp;
			}
			__NFUN_165__(B);
			// [Loop Continue]
			goto J0x22;
		}
		__NFUN_165__(A);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
