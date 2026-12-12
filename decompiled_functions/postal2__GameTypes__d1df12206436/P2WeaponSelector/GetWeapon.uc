Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.GetWeapon'
function GetWeapon()
{
	local Class NewWeaponClass;

	// End:0x77
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(PlayerOwner.Pawn.Inventory, none), __NFUN_114__(NewWeaponClass, none)), __NFUN_130__(__NFUN_119__(PlayerOwner.Pawn.Weapon, none), __NFUN_114__(PlayerOwner.Pawn.Weapon.Class, NewWeaponClass))))
	{
		return;
	}
	Inv = PlayerOwner.Pawn.Inventory;
	J0x94:

	// End:0x25A [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x22B
		if(__NFUN_114__(Inv.Class, NewWeaponClass))
		{
			// End:0x20E
			if(__NFUN_130__(Weapon(Inv).HasAmmo(), ValidHandsWeapon(NewWeaponClass)))
			{
				// End:0x18C
				if(__NFUN_130__(bHasErrandWeapon, __NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), int(PlayerOwner.MyPawn.HandsClass.default.InventoryGroup)), __NFUN_154__(int(Inv.GroupOffset), int(PlayerOwner.MyPawn.HandsClass.default.GroupOffset)))))
				{
					// End:0x18A
					if(__NFUN_129__(bSilent))
					{
						PlayerOwner.ClientMessage(CannotEmptyHandsNowMsg);
						GetSoundActor().__NFUN_264__(BadWeaponSound);
					}
					return;
				}
				PlayerOwner.Pawn.PendingWeapon = Weapon(Inv);
				// End:0x1EC
				if(__NFUN_119__(PlayerOwner.Pawn.PendingWeapon, none))
				{
					PlayerOwner.Pawn.Weapon.PutDown();
				}
				// End:0x209
				if(__NFUN_129__(bSilent))
				{
					GetSoundActor().__NFUN_264__(SelectedWeaponSound);
				}
				return;				
			}
			else
			{
				// End:0x22B
				if(__NFUN_129__(bSilent))
				{
					GetSoundActor().__NFUN_264__(BadWeaponSound);
				}
			}
		}
		__NFUN_165__(Count);
		// End:0x243
		if(__NFUN_151__(Count, 5000))
		{
			return;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x94;
	}
	return;
}
