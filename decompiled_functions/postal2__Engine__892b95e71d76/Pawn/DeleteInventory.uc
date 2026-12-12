Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.DeleteInventory'
function DeleteInventory()
{
	local @NULL item;

	// End:0x16
	if(__NFUN_114__(item, Weapon))
	{
		Weapon = none;
	}
	// End:0x2C
	if(__NFUN_114__(item, SelectedItem))
	{
		SelectedItem = none;
	}
	Link = self;
	J0x33:

	// End:0xEE [Loop If]
	if(__NFUN_119__(Link, none))
	{
		// End:0xA5
		if(__NFUN_114__(Link.Inventory, item))
		{
			// End:0x75
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyDeleteInventory(item);
			}
			Link.Inventory = item.Inventory;
			item.Inventory = none;
			// [Explicit Break]
			goto J0xEE;
		}
		// End:0xD7
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0xD7
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0xEE;
			}
		}
		Link = Link.Inventory;
		// [Loop Continue]
		goto J0x33;
	}
	J0xEE:

	item.__NFUN_272__(none);
	return;
}
