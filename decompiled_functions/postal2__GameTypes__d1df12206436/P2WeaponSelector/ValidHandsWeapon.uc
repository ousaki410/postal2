Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.ValidHandsWeapon'
function ValidHandsWeapon()
{
	local Class WeaponClass;

	// End:0x2C
	if(__NFUN_132__(__NFUN_114__(PlayerOwner.Pawn.Inventory, none), __NFUN_114__(WeaponClass, none)))
	{
		return false;
	}
	// End:0x65
	if(__NFUN_155__(int(WeaponClass.default.InventoryGroup), int(PlayerOwner.MyPawn.HandsClass.default.InventoryGroup)))
	{
		return true;
	}
	Inv = PlayerOwner.Pawn.Inventory;
	J0x82:

	// End:0x123 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0xF4
		if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Inv.default.InventoryGroup), int(WeaponClass.default.InventoryGroup)), __NFUN_151__(int(Inv.default.GroupOffset), int(WeaponClass.default.GroupOffset))), Weapon(Inv).HasAmmo()))
		{
			return false;
		}
		__NFUN_165__(Count);
		// End:0x10C
		if(__NFUN_151__(Count, 5000))
		{
			return true;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x82;
	}
	return true;
	return;
}
