Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.DisallowPurchase'
function DisallowPurchase()
{
	local bool ReturnValue;

	powerpick = Class<P2PowerupPickup>(VMT.ItemList[SelectedItemButton].ItemPickup);
	// End:0xB7
	if(__NFUN_130__(__NFUN_119__(powerpick, none), __NFUN_119__(MenuUser, none)))
	{
		// End:0x7B
		if(__NFUN_130__(__NFUN_119__(Class<KevlarPickup>(powerpick), none), __NFUN_179__(P2Pawn(MenuUser).Armor, Class<KevlarPickup>(powerpick).default.ArmorAmount)))
		{
			return true;
		}
		// End:0xB7
		if(__NFUN_130__(__NFUN_119__(Class<MedKitPickup>(powerpick), none), __NFUN_179__(float(MenuUser.Health), FPSPawn(MenuUser).HealthMax)))
		{
			return true;
		}
	}
	AmmoPick = Class<Ammo>(VMT.ItemList[SelectedItemButton].ItemPickup);
	// End:0x194
	if(__NFUN_130__(__NFUN_119__(AmmoPick, none), __NFUN_119__(MenuUser, none)))
	{
		Inv = MenuUser.Inventory;
		J0x107:

		// End:0x194 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x17D
			if(__NFUN_130__(__NFUN_119__(Ammunition(Inv), none), __NFUN_114__(AmmoPick.default.InventoryType, Inv.Class)))
			{
				ammoinv = Ammunition(Inv);
				// End:0x17B
				if(__NFUN_153__(ammoinv.AmmoAmount, ammoinv.MaxAmmo))
				{
					return true;					
				}
				else
				{
					return false;
				}
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x107;
		}
	}
	return false;
	return;
}
