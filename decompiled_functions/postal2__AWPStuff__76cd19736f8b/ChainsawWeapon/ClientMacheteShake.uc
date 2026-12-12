Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.ClientMacheteShake'
simulated function ClientMacheteShake()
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
