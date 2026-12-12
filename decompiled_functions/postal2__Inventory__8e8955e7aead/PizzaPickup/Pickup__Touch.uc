Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PizzaPickup.Pickup.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x80
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		// End:0x7D
		if(ValidTouch(Other))
		{
			checkpawn = P2Pawn(Other);
			// End:0x7D
			if(checkpawn.AddHealthPct(HealingPctMP,,,,, true))
			{
				AnnouncePickup(checkpawn);
			}
		}		
	}
	else
	{
		super.Touch(Other);
	}
	return;
}
