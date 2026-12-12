Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.FindNextWeapon'
simulated function FindNextWeapon()
{
	local @NULL CurrentWeapon;

	// End:0x1B9
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(CurrentWeapon, none), CurrentWeapon.AllowNextWeapon()), bForce))
	{
		// End:0x4D
		if(__NFUN_119__(CurrentWeapon, none))
		{
			currank = CurrentWeapon.GetRank();			
		}
		else
		{
			__NFUN_232__(__NFUN_112__(string(self), " NO CurrentWeapon"));
		}
		pickrank = 100000;
		lowestrank = 100000;
		Inv = Pawn.Inventory;
		J0x91:

		// End:0x195 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			checkweap = P2Weapon(Inv);
			// End:0x14C
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(checkweap, none), __NFUN_119__(checkweap, pickweap)), checkweap.HasAmmo()))
			{
				checkrank = checkweap.GetRank();
				// End:0x127
				if(__NFUN_130__(__NFUN_151__(checkrank, currank), __NFUN_150__(checkrank, pickrank)))
				{
					pickrank = checkrank;
					pickweap = checkweap;
				}
				// End:0x14C
				if(__NFUN_150__(checkrank, lowestrank))
				{
					lowestrank = checkrank;
					lowestweap = checkweap;
				}
			}
			// End:0x17E
			if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
			{
				__NFUN_165__(Count);
				// End:0x17E
				if(__NFUN_151__(Count, 5000))
				{
					// [Explicit Break]
					goto J0x195;
				}
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x91;
		}
		J0x195:

		// End:0x1AB
		if(__NFUN_114__(pickweap, none))
		{
			pickweap = lowestweap;
		}
		NewWeap = pickweap;		
	}
	else
	{
		Abort = 1;
	}
	return;
}
