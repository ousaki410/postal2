Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.AttemptSell'
function AttemptSell()
{
	local bool bSaleSuccessful;

	// End:0x252
	if(__NFUN_130__(__NFUN_155__(SelectedItemButton, -1), __NFUN_119__(MenuUser, none)))
	{
		ItemClass = VMT.ItemList[SelectedItemButton].ItemPickup;
		ItemAmount = VMT.ItemList[SelectedItemButton].ItemSellRate.ItemAmount;
		ItemValue = VMT.ItemList[SelectedItemButton].ItemSellRate.ItemPrice;
		InvItem = MenuUser.FindInventoryType(ItemClass.default.InventoryType);
		// End:0xB3
		if(__NFUN_114__(InvItem, none))
		{
			return;
		}
		// End:0x116
		if(__NFUN_130__(__NFUN_130__(VMT.ItemList[SelectedItemButton].bWeaponIsAlsoAmmo, __NFUN_119__(Weapon(InvItem), none)), __NFUN_119__(Weapon(InvItem).AmmoType, none)))
		{
			InvItem = Weapon(InvItem).AmmoType;
		}
		// End:0x167
		if(__NFUN_130__(__NFUN_119__(Ammunition(InvItem), none), __NFUN_153__(Ammunition(InvItem).AmmoAmount, ItemAmount)))
		{
			__NFUN_162__(Ammunition(InvItem).AmmoAmount, ItemAmount);
			bSaleSuccessful = true;
		}
		// End:0x1BC
		if(__NFUN_130__(__NFUN_119__(P2PowerupInv(InvItem), none), __NFUN_179__(P2PowerupInv(InvItem).Amount, float(ItemAmount))))
		{
			__NFUN_185__(P2PowerupInv(InvItem).Amount, float(ItemAmount));
			bSaleSuccessful = true;
		}
		// End:0x252
		if(bSaleSuccessful)
		{
			MenuUserMoney = MoneyInv(MenuUser.FindInventoryType(Class'Inventory.MoneyInv'));
			// End:0x22C
			if(__NFUN_114__(MenuUserMoney, none))
			{
				MenuUserMoney = MoneyInv(P2Pawn(MenuUser).CreateInventoryByClass(Class'Inventory.MoneyInv'));
				MenuUserMoney.Amount = float(ItemValue);				
			}
			else
			{
				MenuUserMoney.AddAmount(ItemValue);
			}
			GetSoundActor().__NFUN_264__(SellSuccessfulSound);
		}
	}
	return;
}
