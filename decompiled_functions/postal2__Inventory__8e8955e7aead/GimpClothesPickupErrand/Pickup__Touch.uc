Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GimpClothesPickupErrand.Pickup.Touch'
function Touch()
{
	local @NULL Other;

	// End:0xE9
	if(ValidTouch(Other))
	{
		p2p = P2Player(Pawn(Other).Controller);
		// End:0xE9
		if(__NFUN_119__(p2p, none))
		{
			p2p.SetClothes(InventoryType);
			AnnouncePickup(Pawn(Other));
			__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsGimp);
			// End:0xE9
			if(__NFUN_153__(P2GameInfoSingle(Level.Game).TheGameState.DressedAsCop, 1))
			{
				// End:0xE9
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					p2p.GetEntryLevel().EvaluateAchievement(p2p, 'Fabulous');
				}
			}
		}
	}
	return;
}
