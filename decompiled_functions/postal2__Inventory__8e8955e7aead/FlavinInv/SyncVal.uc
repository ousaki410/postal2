Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FlavinInv.SyncVal'
function SyncVal()
{
	local int val;

	mpn = MpPawn(Instigator);
	// End:0x176
	if(__NFUN_119__(mpn, none))
	{
		oldval = int(mpn.FlavinNum);
		mpn.FlavinNum = float(val);
		change = int(__NFUN_175__(mpn.FlavinNum, float(oldval)));
		// End:0xD1
		if(__NFUN_151__(change, 0))
		{
			GrabBagGame(Level.Game).ScoreBag(Instigator.Controller, change);
			i = 0;
			J0xA8:

			// End:0xCE [Loop If]
			if(__NFUN_150__(i, change))
			{
				__NFUN_278__(Class'Inventory.FlavinClientInc', Instigator);
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xA8;
			}			
		}
		else
		{
			// End:0x13B
			if(__NFUN_150__(change, 0))
			{
				GrabBagGame(Level.Game).ScoreBag(Instigator.Controller, change);
				i = 0;
				J0x113:

				// End:0x13B [Loop If]
				if(__NFUN_150__(i, __NFUN_143__(change)))
				{
					__NFUN_278__(Class'Inventory.FlavinClientDec', Instigator);
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x113;
				}
			}
		}
		// End:0x165
		if(__NFUN_177__(mpn.FlavinNum, float(0)))
		{
			mpn.bAlwaysRelevant = true;			
		}
		else
		{
			mpn.bAlwaysRelevant = false;
		}
	}
	return;
}
