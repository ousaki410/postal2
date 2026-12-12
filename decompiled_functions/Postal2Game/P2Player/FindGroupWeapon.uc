Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.FindGroupWeapon'
simulated function FindGroupWeapon()
{
	local byte FindGroup;

	curweap = P2Weapon(Pawn.Weapon);
	// End:0x39
	if(__NFUN_119__(curweap, none))
	{
		currank = curweap.GetRank();
	}
	pickrank = 100000;
	lowestrank = 100000;
	Inv = Pawn.Inventory;
	J0x63:

	// End:0x244 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		checkweap = P2Weapon(Inv);
		// End:0x1FB
		if(__NFUN_119__(checkweap, none))
		{
			// End:0x1FB
			if(__NFUN_130__(__NFUN_154__(int(FindGroup), int(checkweap.InventoryGroup)), checkweap.HasAmmo()))
			{
				checkrank = checkweap.GetRank();
				// End:0x155
				if(__NFUN_130__(__NFUN_119__(curweap, none), __NFUN_154__(int(curweap.InventoryGroup), int(FindGroup))))
				{
					// End:0x12D
					if(__NFUN_130__(__NFUN_151__(checkrank, currank), __NFUN_150__(checkrank, pickrank)))
					{
						pickrank = checkrank;
						pickweap = checkweap;
					}
					// End:0x152
					if(__NFUN_150__(checkrank, lowestrank))
					{
						lowestrank = checkrank;
						lowestweap = checkweap;
					}					
				}
				else
				{
					// End:0x17D
					if(checkweap.bLastSelected)
					{
						pickweap = checkweap;
						pickrank = checkrank;
					}
					// End:0x1D6
					if(__NFUN_130__(__NFUN_130__(__NFUN_151__(checkrank, currank), __NFUN_150__(checkrank, pickrank)), __NFUN_132__(__NFUN_114__(pickweap, none), __NFUN_129__(pickweap.bLastSelected))))
					{
						pickrank = checkrank;
						pickweap = checkweap;
					}
					// End:0x1FB
					if(__NFUN_150__(checkrank, lowestrank))
					{
						lowestrank = checkrank;
						lowestweap = checkweap;
					}
				}
			}
		}
		// End:0x22D
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0x22D
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x244;
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x63;
	}
	J0x244:

	// End:0x25A
	if(__NFUN_114__(pickweap, none))
	{
		pickweap = lowestweap;
	}
	NewWeap = pickweap;
	return;
}
