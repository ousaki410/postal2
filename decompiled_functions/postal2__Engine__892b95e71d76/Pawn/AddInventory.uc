Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.AddInventory'
function AddInventory()
{
	local @NULL NewItem;

	Last = self;
	// End:0x3A
	if(__NFUN_114__(NewItem, none))
	{
		__NFUN_231__(__NFUN_112__("tried to add none inventory to ", string(self)));
	}
	Inv = Inventory;
	J0x45:

	// End:0x9C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x61
		if(__NFUN_114__(Inv, NewItem))
		{
			return false;
		}
		Last = Inv;
		__NFUN_165__(Count);
		// End:0x85
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x9C;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x45;
	}
	J0x9C:

	NewItem.__NFUN_272__(self);
	NewItem.Inventory = none;
	Last.Inventory = NewItem;
	// End:0xEC
	if(__NFUN_119__(Controller, none))
	{
		Controller.NotifyAddInventory(NewItem);
	}
	return true;
	return;
}
