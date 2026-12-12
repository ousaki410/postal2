Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Ammunition.HandlePickupQuery'
function HandlePickupQuery()
{
	local @NULL item;

	// End:0x5D
	if(__NFUN_114__(Class, item.InventoryType))
	{
		// End:0x29
		if(__NFUN_154__(AmmoAmount, MaxAmmo))
		{
			return true;
		}
		item.AnnouncePickup(Pawn(Owner));
		AddAmmo(Ammo(item).AmmoAmount);
		return true;
	}
	// End:0x6A
	if(__NFUN_114__(Inventory, none))
	{
		return false;
	}
	return Inventory.HandlePickupQuery(item);
	return;
}
