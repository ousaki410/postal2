Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.DestroyAllInventory'
function DestroyAllInventory()
{
	local @NULL Inv;

	Inv = Inventory;
	J0x0B:

	// End:0x76 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		Next = Inv.Inventory;
		Inv.__NFUN_279__();
		Inv = Next;
		// End:0x73
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0x73
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x76;
			}
		}
		// [Loop Continue]
		goto J0x0B;
	}
	J0x76:

	Inventory = none;
	SelectedItem = none;
	Weapon = none;
	Armor = 0.0000000;
	return;
}
