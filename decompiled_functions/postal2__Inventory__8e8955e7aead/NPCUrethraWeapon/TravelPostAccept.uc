Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.TravelPostAccept'
event TravelPostAccept()
{
	local @NULL powner;

	PickupFunction(Pawn(Owner));
	powner = Pawn(Owner);
	// End:0x2D
	if(__NFUN_114__(powner, none))
	{
		return;
	}
	// End:0x12B
	if(__NFUN_119__(AmmoName, none))
	{
		AmmoType = Ammunition(powner.FindInventoryType(Class'Inventory.GonorrheaAmmoInv'));
		// End:0x81
		if(__NFUN_114__(AmmoType, none))
		{
			AmmoType = Ammunition(powner.FindInventoryType(AmmoName));
		}
		// End:0x12B
		if(__NFUN_114__(AmmoType, none))
		{
			AmmoType = __NFUN_278__(AmmoName);
			powner.AddInventory(AmmoType);
			// End:0x107
			if(__NFUN_119__(PickupClass, none))
			{
				// End:0xEE
				if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
				{
					AmmoGive = Class<P2WeaponPickup>(PickupClass).default.AmmoGiveCount;					
				}
				else
				{
					AmmoGive = Class<P2WeaponPickup>(PickupClass).default.MPAmmoGiveCount;
				}
			}
			AmmoType.AmmoAmount = AmmoGive;
			AmmoType.__NFUN_113__('None');
		}
	}
	// End:0x148
	if(__NFUN_114__(self, powner.Weapon))
	{
		BringUp();		
	}
	else
	{
		__NFUN_113__('None');
	}
	return;
}
