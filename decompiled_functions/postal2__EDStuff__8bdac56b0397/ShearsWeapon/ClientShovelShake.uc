Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.ShearsWeapon.ClientShovelShake'
simulated function ClientShovelShake()
{
	local bool bHitSolid;

	p2p = P2Player(Instigator.Controller);
	// End:0xA2
	if(__NFUN_119__(p2p, none))
	{
		// End:0x5D
		if(bHitSolid)
		{
			p2p.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);			
		}
		else
		{
			p2p.ShakeView(__NFUN_214__(ShakeRotMag, float(2)), ShakeRotRate, __NFUN_172__(ShakeRotTime, float(2)), __NFUN_214__(ShakeOffsetMag, float(2)), ShakeOffsetRate, __NFUN_172__(ShakeOffsetTime, float(2)));
		}
	}
	return;
}
