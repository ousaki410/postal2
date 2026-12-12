Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.DeleteInventory'
function DeleteInventory()
{
	local @NULL item;

	// End:0x16
	if(__NFUN_114__(item, Weapon))
	{
		Weapon = none;
	}
	Link = self;
	J0x1D:

	// End:0x10A [Loop If]
	if(__NFUN_119__(Link, none))
	{
		// End:0xC1
		if(__NFUN_114__(Link.Inventory, item))
		{
			// End:0x5F
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyDeleteInventory(item);
			}
			// End:0x91
			if(__NFUN_119__(P2Weapon(item), none))
			{
				P2Weapon(item).ClientInventoryDeleted(item.Owner);
			}
			Link.Inventory = item.Inventory;
			item.Inventory = none;
			// [Explicit Break]
			goto J0x10A;
		}
		// End:0xF3
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0xF3
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x10A;
			}
		}
		Link = Link.Inventory;
		// [Loop Continue]
		goto J0x1D;
	}
	J0x10A:

	// End:0x11F
	if(__NFUN_114__(item, SelectedItem))
	{
		NextItem();
	}
	item.__NFUN_272__(none);
	return;
}
