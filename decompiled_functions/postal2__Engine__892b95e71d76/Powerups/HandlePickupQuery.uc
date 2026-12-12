Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Powerups.HandlePickupQuery'
function HandlePickupQuery()
{
	local @NULL item;

	// End:0xB3
	if(__NFUN_114__(item.InventoryType, Class))
	{
		// End:0x2B
		if(bCanHaveMultipleCopies)
		{
			__NFUN_165__(NumCopies);			
		}
		else
		{
			// End:0x96
			if(bDisplayableInv)
			{
				// End:0x6F
				if(__NFUN_119__(item.Inventory, none))
				{
					Charge = __NFUN_250__(Charge, item.Inventory.Charge);					
				}
				else
				{
					Charge = __NFUN_250__(Charge, item.InventoryType.default.Charge);
				}				
			}
			else
			{
				return false;
			}
		}
		item.AnnouncePickup(Pawn(Owner));
		return true;
	}
	// End:0xC0
	if(__NFUN_114__(Inventory, none))
	{
		return false;
	}
	return Inventory.HandlePickupQuery(item);
	return;
}
