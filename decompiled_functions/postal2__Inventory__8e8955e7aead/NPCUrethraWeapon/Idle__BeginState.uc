Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.Idle.BeginState'
simulated function BeginState()
{
	local @NULL p2p;

	// End:0x69
	if(NotDedOnServer())
	{
		p2p = P2Pawn(Instigator);
		// End:0x69
		if(__NFUN_119__(p2p, none))
		{
			// End:0x58
			if(p2p.PressingFire())
			{
				// End:0x55
				if(__NFUN_151__(p2p.Health, 0))
				{
					Fire(0.0000000);
				}				
			}
			else
			{
				// End:0x69
				if(__NFUN_119__(Owner, none))
				{
					ForceEndFire();
				}
			}
		}
	}
	return;
}
