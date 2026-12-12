Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Destroyed'
simulated event Destroyed()
{
	local @NULL Inv;

	// End:0x1E
	if(__NFUN_119__(Shadow, none))
	{
		Shadow.__NFUN_279__();
		Shadow = none;
	}
	// End:0x39
	if(__NFUN_119__(Controller, none))
	{
		Controller.PawnDied(self);
	}
	// End:0x4B
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		return;
	}
	Inv = Inventory;
	J0x56:

	// End:0xA8 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		Next = Inv.Inventory;
		Inv.__NFUN_279__();
		Inv = Next;
		__NFUN_165__(Count);
		// End:0xA5
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0xA8;
		}
		// [Loop Continue]
		goto J0x56;
	}
	J0xA8:

	Weapon = none;
	Inventory = none;
	super.Destroyed();
	return;
}
