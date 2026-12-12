Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.DestroyAllInventory'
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
	return;
}
