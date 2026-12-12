Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.RemoveWeapon'
final function RemoveWeapon()
{
	local @NULL W;

	// End:0x12
	if(__NFUN_129__(IsValidWeapon(W)))
	{
		return false;
	}
	// End:0x95
	if(__NFUN_130__(bHasErrandWeapon, __NFUN_130__(__NFUN_154__(int(W.InventoryGroup), int(PlayerOwner.MyPawn.HandsClass.default.InventoryGroup)), __NFUN_151__(int(W.GroupOffset), int(PlayerOwner.MyPawn.HandsClass.default.GroupOffset)))))
	{
		bHasErrandWeapon = false;
	}
	idx = GetWeaponGroupSlot(int(W.InventoryGroup));
	// End:0xC2
	if(__NFUN_154__(idx, -1))
	{
		return false;
	}
	Idx2 = FindWeaponInWList(W, idx);
	// End:0xE9
	if(__NFUN_154__(Idx2, -1))
	{
		return false;
	}
	WeaponGroups[idx].WList.Remove(Idx2, 1);
	// End:0x129
	if(__NFUN_154__(WeaponGroups[idx].WList.Length, 0))
	{
		WeaponGroups.Remove(idx, 1);
		RefreshCarouselArray();
	}
	// End:0x138
	if(ValidIndexesSelected())
	{
		CorrectIndexes();
	}
	return true;
	return;
}
