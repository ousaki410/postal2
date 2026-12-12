Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.GasPourFeeder.HittingOwner'
function HittingOwner()
{
	local @NULL Dir;

	p2p = P2Pawn(MyOwner);
	// End:0xBC
	if(__NFUN_119__(p2p, none))
	{
		// End:0xBC
		if(__NFUN_177__(Dir.Z, UpwardsZMin))
		{
			toppos = p2p.Location;
			__NFUN_184__(toppos.Z, p2p.CollisionRadius);
			// End:0x89
			if(__NFUN_119__(LambController(p2p.Controller), none))
			{
				HittingPawn(p2p, toppos);				
			}
			else
			{
				pplayer = P2Player(p2p.Controller);
				// End:0xBC
				if(__NFUN_119__(pplayer, none))
				{
					pplayer.DousedHimselfInGas();
				}
			}
		}
	}
	return;
}
