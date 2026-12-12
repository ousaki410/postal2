Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.GetWeaponGroupSlot'
final function GetWeaponGroupSlot()
{
	local int t;

	i = 0;
	J0x07:

	// End:0x41 [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		// End:0x37
		if(__NFUN_154__(WeaponGroups[i].InvGroup, t))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
