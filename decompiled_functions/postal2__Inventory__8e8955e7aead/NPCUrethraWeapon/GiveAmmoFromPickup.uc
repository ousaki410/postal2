Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.GiveAmmoFromPickup'
function GiveAmmoFromPickup()
{
	local @NULL Other;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(AmmoName, none), __NFUN_114__(Other, none)))
	{
		return;
	}
	AmmoType = Ammunition(Other.FindInventoryType(Class'Inventory.GonorrheaAmmoInv'));
	// End:0x63
	if(__NFUN_114__(AmmoType, none))
	{
		AmmoType = Ammunition(Other.FindInventoryType(AmmoName));
	}
	// End:0x85
	if(__NFUN_119__(AmmoType, none))
	{
		AmmoType.AddAmmo(AddInAmount);		
	}
	else
	{
		AmmoType = __NFUN_278__(AmmoName);
		Other.AddInventory(AmmoType);
		AmmoType.AddAmmo(AddInAmount);
	}
	// End:0xF3
	if(__NFUN_114__(P2Player(Other.Controller), none))
	{
		// End:0xF3
		if(bMakeInfiniteForNPCs)
		{
			P2AmmoInv(AmmoType).bInfinite = true;
		}
	}
	// End:0x10D
	if(IsInfected())
	{
		__NFUN_280__(__NFUN_174__(float(__NFUN_167__(40)), 40.0000000), false);
	}
	return;
}
