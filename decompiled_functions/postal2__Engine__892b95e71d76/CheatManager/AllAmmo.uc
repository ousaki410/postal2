Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.AllAmmo'
exec function AllAmmo()
{
	local @NULL Inv;

	Inv = Outer.Pawn.Inventory;
	J0x1D:

	// End:0x9A [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x6A
		if(__NFUN_119__(Ammunition(Inv), none))
		{
			Ammunition(Inv).AmmoAmount = 999;
			Ammunition(Inv).MaxAmmo = 999;
		}
		__NFUN_165__(Count);
		// End:0x83
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x9A;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x1D;
	}
	J0x9A:

	return;
}
