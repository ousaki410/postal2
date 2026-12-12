Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.AddInventory'
function AddInventory()
{
	local @NULL NewItem;

	Last = self;
	// End:0x53
	if(__NFUN_114__(NewItem, none))
	{
		__NFUN_232__(__NFUN_112__("P2Pawn.AddInventory(): tried to add none inventory to ", string(self)));
		return false;
	}
	Inv = Inventory;
	J0x5E:

	// End:0x9C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x7A
		if(__NFUN_114__(Inv, NewItem))
		{
			return false;
		}
		Last = Inv;
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x5E;
	}
	currinv = FindInventoryType(NewItem.Class);
	// End:0xD7
	if(__NFUN_119__(Ammunition(currinv), none))
	{
		currinv.__NFUN_279__();
		return false;		
	}
	else
	{
		NewItem.__NFUN_272__(self);
		NewItem.Inventory = none;
		Last.Inventory = NewItem;
		// End:0x127
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyAddInventory(NewItem);
		}
		// End:0x14B
		if(__NFUN_119__(P2Weapon(NewItem), none))
		{
			P2Weapon(NewItem).ClientInventoryAdded();
		}
	}
	// End:0x178
	if(__NFUN_119__(P2AmmoInv(NewItem), none))
	{
		P2AmmoInv(NewItem).AddedToPawnInv(self, Controller);		
	}
	else
	{
		// End:0x1A5
		if(__NFUN_119__(P2Weapon(NewItem), none))
		{
			P2Weapon(NewItem).AddedToPawnInv(self, Controller);			
		}
		else
		{
			// End:0x1CF
			if(__NFUN_119__(P2PowerupInv(NewItem), none))
			{
				P2PowerupInv(NewItem).AddedToPawnInv(self, Controller);
			}
		}
	}
	return true;
	return;
}
