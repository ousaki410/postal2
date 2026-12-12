Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.catinv.Activated.UseWithCurrentWeapon'
function UseWithCurrentWeapon()
{
	local bool bAddedCatToOneOfTwo;

	checkpawn = P2Pawn(Owner);
	p2p = P2Player(checkpawn.Controller);
	// End:0x36
	if(__NFUN_114__(p2p, none))
	{
		return;
	}
	oldweap = CatableWeapon(checkpawn.Weapon);
	dualoldweap = DualCatableWeapon(checkpawn.Weapon);
	// End:0x1CB
	if(__NFUN_130__(__NFUN_119__(oldweap, none), oldweap.ReadyForCat()))
	{
		// End:0x1B7
		if(Class'Postal2Game.P2Player'.static.BloodMode())
		{
			TurnOffHints();
			oldweap.bPutCatOnGun = true;
			oldweap.CatOnGun = 1;
			ReduceAmount(1, oldweap.CatSkin);
			// End:0x1A5
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), checkpawn.bPlayer))
			{
				__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.CatsUsed);
				// End:0x1A5
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					PlayerController(checkpawn.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(checkpawn.Controller), 'CatSilencer');
				}
			}
			p2p.SwitchToHands();			
		}
		else
		{
			p2p.ClientMessage(RemoveGoreHint);
		}
	}
	// End:0x3F8
	if(__NFUN_119__(dualoldweap, none))
	{
		// End:0x3E4
		if(Class'Postal2Game.P2Player'.static.BloodMode())
		{
			// End:0x30E
			if(dualoldweap.ReadyForCat())
			{
				TurnOffHints();
				dualoldweap.bPutCatOnGun = true;
				dualoldweap.CatOnGun = 1;
				ReduceAmount(1, dualoldweap.CatSkin);
				bAddedCatToOneOfTwo = true;
				// End:0x30E
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), checkpawn.bPlayer))
				{
					__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.CatsUsed);
					// End:0x30E
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(checkpawn.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(checkpawn.Controller), 'CatSilencer');
					}
				}
			}
			// End:0x3C9
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(Amount, float(0)), dualoldweap.bDualWielding), __NFUN_119__(DualCatableWeapon(dualoldweap.LeftWeapon), none)), DualCatableWeapon(dualoldweap.LeftWeapon).ReadyForCat()))
			{
				TurnOffHints();
				leftweap = DualCatableWeapon(dualoldweap.LeftWeapon);
				leftweap.bPutCatOnGun = true;
				leftweap.CatOnGun = 1;
				ReduceAmount(1, dualoldweap.CatSkin);
				bAddedCatToOneOfTwo = true;
			}
			// End:0x3E1
			if(bAddedCatToOneOfTwo)
			{
				p2p.SwitchToHands();
			}			
		}
		else
		{
			p2p.ClientMessage(RemoveGoreHint);
		}
	}
	return;
}
