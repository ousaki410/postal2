Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ServerPrevItem'
function ServerPrevItem()
{
	local @NULL Inv;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x53
	if(__NFUN_114__(Pawn.SelectedItem, none))
	{
		Pawn.SelectedItem = Pawn.Inventory.SelectNext();
		return;
	}
	// End:0xFA
	if(__NFUN_119__(Pawn.SelectedItem.Inventory, none))
	{
		Inv = Pawn.SelectedItem.Inventory;
		J0x8D:

		// End:0xFA [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0xA6
			if(__NFUN_114__(Inv, none))
			{
				// [Explicit Break]
				goto J0xFA;
			}
			// End:0xE3
			if(__NFUN_130__(Inv.__NFUN_303__('Powerups'), Powerups(Inv).bActivatable))
			{
				LastItem = Powerups(Inv);
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x8D;
		}
	}
	J0xFA:

	Inv = Pawn.Inventory;
	J0x10E:

	// End:0x188 [Loop If]
	if(__NFUN_119__(Inv, Pawn.SelectedItem))
	{
		// End:0x134
		if(__NFUN_114__(Inv, none))
		{
			// [Explicit Break]
			goto J0x188;
		}
		// End:0x171
		if(__NFUN_130__(Inv.__NFUN_303__('Powerups'), Powerups(Inv).bActivatable))
		{
			LastItem = Powerups(Inv);
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x10E;
	}
	J0x188:

	// End:0x1A7
	if(__NFUN_119__(LastItem, none))
	{
		Pawn.SelectedItem = LastItem;
	}
	return;
}
