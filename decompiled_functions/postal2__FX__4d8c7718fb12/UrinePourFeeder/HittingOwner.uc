Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePourFeeder.HittingOwner'
function HittingOwner()
{
	local @NULL Dir;

	p2p = P2Pawn(Owner);
	// End:0x17A
	if(__NFUN_119__(p2p, none))
	{
		// End:0x17A
		if(__NFUN_177__(Dir.Z, UpwardsZMin))
		{
			toppos = p2p.Location;
			__NFUN_184__(toppos.Z, p2p.CollisionRadius);
			lambc = LambController(p2p.Controller);
			// End:0xA2
			if(__NFUN_119__(LambController(p2p.Controller), none))
			{
				HittingPawn(p2p, toppos);				
			}
			else
			{
				pplayer = P2Player(p2p.Controller);
				// End:0x17A
				if(__NFUN_119__(pplayer, none))
				{
					// End:0xF4
					if(__NFUN_132__(bFullyActive, __NFUN_119__(p2p.MyBodyFire, none)))
					{
						pplayer.PissedOnHimself();
					}
					// End:0x17A
					if(__NFUN_119__(p2p.MyBodyFire, none))
					{
						MakeSteam();
						CurrentSteamAttach = p2p;
						MySteam.__NFUN_298__(CurrentSteamAttach);
						p2p.MyBodyFire.TakeDamage(int(__NFUN_171__(0.0500000, Quantity)), Pawn(MyOwner), p2p.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
					}
				}
			}
		}
	}
	return;
}
