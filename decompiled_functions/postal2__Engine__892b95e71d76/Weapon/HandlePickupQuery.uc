Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.HandlePickupQuery'
function HandlePickupQuery()
{
	local @NULL item;

	// End:0x160
	if(__NFUN_114__(item.InventoryType, Class))
	{
		// End:0x64
		if(__NFUN_130__(WeaponPickup(item).bWeaponStay, __NFUN_132__(__NFUN_114__(item.Inventory, none), item.Inventory.bTossedOut)))
		{
			return true;
		}
		P = Pawn(Owner);
		// End:0x145
		if(__NFUN_119__(AmmoType, none))
		{
			OldAmmo = AmmoType.AmmoAmount;
			// End:0xCC
			if(__NFUN_119__(item.Inventory, none))
			{
				NewAmmo = Weapon(item.Inventory).PickupAmmoCount;				
			}
			else
			{
				NewAmmo = Class<Weapon>(item.InventoryType).default.PickupAmmoCount;
			}
			// End:0x145
			if(__NFUN_130__(__NFUN_130__(AmmoType.AddAmmo(NewAmmo), __NFUN_154__(OldAmmo, 0)), __NFUN_119__(P.Weapon.Class, item.InventoryType)))
			{
				ClientWeaponSet(true);
			}
		}
		item.AnnouncePickup(Pawn(Owner));
		return true;
	}
	// End:0x16D
	if(__NFUN_114__(Inventory, none))
	{
		return false;
	}
	return Inventory.HandlePickupQuery(item);
	return;
}
