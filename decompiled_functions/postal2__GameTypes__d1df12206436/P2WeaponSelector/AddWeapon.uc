Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.AddWeapon'
final function AddWeapon()
{
	local @NULL W;

	// End:0x12
	if(__NFUN_129__(IsValidWeapon(W)))
	{
		return false;
	}
	idx = GetWeaponGroupSlot(int(W.InventoryGroup));
	// End:0x81
	if(__NFUN_154__(idx, -1))
	{
		WeaponGroups.Length = __NFUN_146__(WeaponGroups.Length, 1);
		WeaponGroups[__NFUN_147__(WeaponGroups.Length, 1)].InvGroup = int(W.InventoryGroup);
		idx = __NFUN_147__(WeaponGroups.Length, 1);
	}
	// End:0x9D
	if(__NFUN_155__(FindWeaponInWList(W, idx), -1))
	{
		return false;
	}
	WeaponGroups[idx].WList.Length = __NFUN_146__(WeaponGroups[idx].WList.Length, 1);
	WeaponGroups[idx].WList[__NFUN_147__(WeaponGroups[idx].WList.Length, 1)] = W;
	BubbleSortWList(idx);
	BubbleSortWeaponGroups();
	RefreshCarouselArray();
	return true;
	return;
}
