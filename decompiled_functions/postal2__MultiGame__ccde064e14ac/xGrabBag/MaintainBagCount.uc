Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.xGrabBag.MaintainBagCount'
function MaintainBagCount()
{
	local @NULL fp;

	__NFUN_161__(BagCheckTime, int(Level.TimeDilation));
	// End:0x2D8
	if(__NFUN_177__(float(BagCheckTime), 5.0000000))
	{
		BagCheckTime = 0;
		// End:0xB2
		foreach __NFUN_313__(Class'Inventory.FlavinPickup', fp)
		{
			// End:0x9A
			if(__NFUN_129__(fp.bDropped))
			{
				__NFUN_161__(GoalCount, int(fp.AmountToAdd));
				// End:0x97
				if(__NFUN_129__(fp.__NFUN_281__('Sleeping')))
				{
					__NFUN_161__(ActivePlacedPickups, int(fp.AmountToAdd));
				}
				// End:0xB1
				continue;
			}
			__NFUN_161__(ActiveDropPickups, int(fp.AmountToAdd));			
		}		
		// End:0xDB
		foreach __NFUN_313__(Class'Engine.PlayerReplicationInfo', PRI)
		{
			__NFUN_161__(TotalScore, int(PRI.Score));			
		}		
		// End:0x14D
		if(__NFUN_155__(GoalScore, GoalCount))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(" Number of bags (", string(GoalCount)), ") in the level not equal to Goal Score for level ("), string(GoalScore)), ")"));
		}
		MissingNum = __NFUN_147__(GoalCount, __NFUN_146__(__NFUN_146__(TotalScore, ActivePlacedPickups), ActiveDropPickups));
		// End:0x2D8
		if(__NFUN_151__(MissingNum, 0))
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(" Missing ", string(MissingNum)), " bags in this level"));
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " Total score "), string(TotalScore)), " placed "), string(ActivePlacedPickups)), " dropped "), string(ActiveDropPickups)), " goal "), string(GoalCount)));
			BagCheckTime = int(__NFUN_175__(float(5), 2.0000000));
			__NFUN_165__(ErrorCount);
			// End:0x2D8
			if(__NFUN_154__(ErrorCount, 3))
			{
				__NFUN_232__(" Too few bags in level for goal--correcting with this pickup ");
				ErrorCount = 0;
				BagCheckTime = 0;
				// End:0x2D7
				foreach __NFUN_313__(Class'Inventory.FlavinPickup', fp)
				{
					// End:0x2D6
					if(__NFUN_130__(__NFUN_129__(fp.bDropped), fp.__NFUN_281__('Sleeping')))
					{
						fp.__NFUN_113__('Pickup');
						__NFUN_166__(MissingNum);
						// End:0x2D6
						if(__NFUN_154__(MissingNum, 0))
						{							
							return;
						}
					}					
				}				
			}
		}
	}
	return;
}
