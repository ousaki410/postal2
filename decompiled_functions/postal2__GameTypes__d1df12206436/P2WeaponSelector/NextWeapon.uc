Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.NextWeapon'
function NextWeapon()
{
	local @NULL W;

	// End:0x1F
	if(__NFUN_114__(PlayerOwner.Pawn.Weapon, none))
	{
		return;
	}
	// End:0x200
	if(__NFUN_129__(ValidIndexesSelected()))
	{
		xCoopRefreshList();
		SelectedGroupIndex = GetWeaponGroupSlot(int(PlayerOwner.Pawn.Weapon.InventoryGroup));
		SelectedWListIndex = FindWeaponInWList(PlayerOwner.Pawn.Weapon, SelectedGroupIndex);
		// End:0x166
		if(__NFUN_154__(SelectedWListIndex, -1))
		{
			SelectedGroupIndex = GetWeaponGroupSlot(PlayerOwner.LastWeaponGroupPee);
			Inv = PlayerOwner.Pawn.Inventory;
			J0xCC:

			// End:0x166 [Loop If]
			if(__NFUN_119__(Inv, none))
			{
				// End:0x14F
				if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), PlayerOwner.LastWeaponGroupPee), __NFUN_154__(int(Inv.GroupOffset), PlayerOwner.LastWeaponOffsetPee)), __NFUN_119__(Weapon(Inv), none)))
				{
					SelectedWListIndex = FindWeaponInWList(Weapon(Inv), SelectedGroupIndex);
					// [Explicit Break]
					goto J0x166;
				}
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0xCC;
			}
		}
		J0x166:

		DesCarouselAngle = WeaponGroupAngles[SelectedGroupIndex];
		CarouselAngle = WeaponGroupAngles[SelectedGroupIndex];
		DesCarouselWLOffset = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.X);
		CurCarouselWLOffset = DesCarouselWLOffset;
		DesGroupWLPos = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.Y);
		CurGroupWLPos = DesGroupWLPos;
		ViewportOwner.Actor.ConsoleCommand("MENUEXCLUSIVEMODE 1");
		return;
	}
	W = none;
	J0x207:

	// End:0x284 [Loop If]
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(W, none), __NFUN_129__(W.HasAmmo())), __NFUN_129__(ValidHandsWeapon(W.Class))), __NFUN_150__(i, 100)))
	{
		__NFUN_165__(SelectedWListIndex);
		CorrectIndexes();
		W = WeaponGroups[SelectedGroupIndex].WList[SelectedWListIndex];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x207;
	}
	GetSoundActor().__NFUN_264__(ScrollingThruGroupSound);
	return;
}
