Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ClothesInv.Activated.StartChangeClothes'
function StartChangeClothes()
{
	local @NULL p2p;

	// End:0x92
	if(__NFUN_119__(Owner, none))
	{
		p2p = P2Player(Pawn(Owner).Controller);
		// End:0x92
		if(__NFUN_119__(p2p, none))
		{
			// End:0x92
			if(p2p.CheckForChangeClothes(Class))
			{
				TurnOffHints();
				p2p.SayTime = 0.0000000;
				ChangeWorked(p2p);
				WaitTime = p2p.SayTime;
				__NFUN_113__('Activated', 'DoChange');
				return;
			}
		}
	}
	__NFUN_113__('Activated', 'Failed');
	return;
}
