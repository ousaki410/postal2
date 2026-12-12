Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.NextItem'
exec function NextItem()
{
	// End:0x2D
	if(__NFUN_114__(SelectedItem, none))
	{
		// End:0x2B
		if(__NFUN_119__(Inventory, none))
		{
			SelectedItem = Inventory.SelectNext();
		}
		return;
	}
	// End:0x62
	if(__NFUN_119__(SelectedItem.Inventory, none))
	{
		SelectedItem = SelectedItem.Inventory.SelectNext();		
	}
	else
	{
		// End:0x82
		if(__NFUN_119__(Inventory, none))
		{
			SelectedItem = Inventory.SelectNext();
		}
	}
	// End:0xAD
	if(__NFUN_114__(SelectedItem, none))
	{
		// End:0xAD
		if(__NFUN_119__(Inventory, none))
		{
			SelectedItem = Inventory.SelectNext();
		}
	}
	// End:0xD1
	if(__NFUN_119__(P2Player(Controller), none))
	{
		P2Player(Controller).InvChanged();
	}
	return;
}
